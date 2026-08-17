#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "Execute como root." >&2
  exit 1
fi

DATA_DISK="/dev/sdb"
DATA_PART="/dev/sdb1"
DATA_ROOT="/srv/graylog-data"

if [[ ! -b "${DATA_DISK}" ]]; then
  echo "Disco ${DATA_DISK} nao encontrado." >&2
  exit 1
fi

disk_size="$(blockdev --getsize64 "${DATA_DISK}")"
if (( disk_size < 900000000000 )); then
  echo "Disco ${DATA_DISK} menor que 900 GB; operacao bloqueada." >&2
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y ca-certificates curl gnupg wget openssl xfsprogs parted rsync ufw

install -d -m 0755 "${DATA_ROOT}"
if [[ ! -b "${DATA_PART}" ]]; then
  parted -s "${DATA_DISK}" mklabel gpt
  parted -s "${DATA_DISK}" mkpart primary xfs 0% 100%
  udevadm settle
  mkfs.xfs -f -L GRAYLOG_DATA "${DATA_PART}"
else
  current_fstype="$(blkid -s TYPE -o value "${DATA_PART}")"
  if [[ "${current_fstype}" != "xfs" ]]; then
    echo "${DATA_PART} existe com filesystem ${current_fstype}; operacao bloqueada." >&2
    exit 1
  fi
fi

data_uuid="$(blkid -s UUID -o value "${DATA_PART}")"
if ! grep -qF "UUID=${data_uuid} ${DATA_ROOT} xfs" /etc/fstab; then
  printf 'UUID=%s %s xfs defaults,noatime 0 2\n' "${data_uuid}" "${DATA_ROOT}" >> /etc/fstab
fi
mountpoint -q "${DATA_ROOT}" || mount "${DATA_ROOT}"

curl -fsSL https://www.mongodb.org/static/pgp/server-8.0.asc |
  gpg --batch --yes -o /usr/share/keyrings/mongodb-server-8.0.gpg --dearmor
printf '%s\n' \
  'deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-8.0.gpg ] https://repo.mongodb.org/apt/ubuntu noble/mongodb-org/8.0 multiverse' \
  > /etc/apt/sources.list.d/mongodb-org-8.0.list

repo_deb="/tmp/graylog-7.1-repository_latest.deb"
curl -fsSL https://packages.graylog2.org/repo/packages/graylog-7.1-repository_latest.deb -o "${repo_deb}"
dpkg -i "${repo_deb}"
apt-get update
apt-get install -y mongodb-org graylog-datanode graylog-server
apt-mark hold mongodb-org graylog-datanode graylog-server

systemctl stop mongod graylog-datanode graylog-server 2>/dev/null || true

install -d -o mongodb -g mongodb -m 0750 "${DATA_ROOT}/mongodb"
install -d -o graylog-datanode -g graylog-datanode -m 0750 "${DATA_ROOT}/datanode"
install -d -o graylog -g graylog -m 0750 "${DATA_ROOT}/journal"

[[ -e /etc/mongod.conf.pre-graylog ]] || cp -a /etc/mongod.conf /etc/mongod.conf.pre-graylog
sed -i "s|^[[:space:]]*dbPath:.*|  dbPath: ${DATA_ROOT}/mongodb|" /etc/mongod.conf
sed -i 's/^[[:space:]]*bindIp:.*/  bindIp: 127.0.0.1/' /etc/mongod.conf

if [[ -s /root/.graylog-password-secret ]]; then
  password_secret="$(< /root/.graylog-password-secret)"
else
  password_secret="$(openssl rand -hex 48)"
fi
if [[ -s /root/.graylog-admin-initial ]]; then
  GRAYLOG_ADMIN_PASSWORD="$(< /root/.graylog-admin-initial)"
else
  GRAYLOG_ADMIN_PASSWORD="$(openssl rand -base64 30 | tr -d '\n')"
fi
root_password_sha2="$(printf '%s' "${GRAYLOG_ADMIN_PASSWORD}" | sha256sum | awk '{print $1}')"
umask 077
printf '%s' "${password_secret}" > /root/.graylog-password-secret
printf '%s' "${GRAYLOG_ADMIN_PASSWORD}" > /root/.graylog-admin-initial

[[ -e /etc/graylog/datanode/datanode.conf.pre-graylog ]] ||
  cp -a /etc/graylog/datanode/datanode.conf /etc/graylog/datanode/datanode.conf.pre-graylog
if ! grep -qF 'node_name = srvlog-datanode' /etc/graylog/datanode/datanode.conf; then
  printf '\n%s\n%s\n%s\n%s\n%s\n' \
    "password_secret = ${password_secret}" \
    'mongodb_uri = mongodb://127.0.0.1:27017/graylog' \
    'opensearch_heap = 8g' \
    "opensearch_data_location = ${DATA_ROOT}/datanode" \
    'node_name = srvlog-datanode' \
    >> /etc/graylog/datanode/datanode.conf
fi

[[ -e /etc/graylog/server/server.conf.pre-graylog ]] ||
  cp -a /etc/graylog/server/server.conf /etc/graylog/server/server.conf.pre-graylog
sed -i "s|^password_secret =.*|password_secret = ${password_secret}|" /etc/graylog/server/server.conf
sed -i "s|^root_password_sha2 =.*|root_password_sha2 = ${root_password_sha2}|" /etc/graylog/server/server.conf
sed -i 's|^#http_bind_address = 127.0.0.1:9000|http_bind_address = 0.0.0.0:9000|' /etc/graylog/server/server.conf
if ! grep -qF "message_journal_dir = ${DATA_ROOT}/journal" /etc/graylog/server/server.conf; then
  printf '\n%s\n%s\n%s\n%s\n%s\n' \
    'http_external_uri = http://191.227.132.84:9000/' \
    'mongodb_uri = mongodb://127.0.0.1:27017/graylog' \
    "message_journal_dir = ${DATA_ROOT}/journal" \
    'message_journal_max_age = 72h' \
    'message_journal_max_size = 50gb' \
    >> /etc/graylog/server/server.conf
fi

[[ -e /etc/default/graylog-server.pre-graylog ]] ||
  cp -a /etc/default/graylog-server /etc/default/graylog-server.pre-graylog
sed -i 's/-Xms[0-9][0-9]*g -Xmx[0-9][0-9]*g/-Xms4g -Xmx4g/' /etc/default/graylog-server

printf '%s\n' 'vm.max_map_count=262144' > /etc/sysctl.d/99-graylog-datanode.conf
sysctl --system >/dev/null

ufw default deny incoming
ufw default allow outgoing
ufw allow from 191.227.132.9 to any port 22 proto tcp
ufw allow from 191.227.132.9 to any port 9000 proto tcp
ufw allow from 179.42.68.0/23 to any port 22 proto tcp
ufw allow from 179.42.68.0/23 to any port 9000 proto tcp
ufw allow from 45.184.113.3 to any port 22 proto tcp
ufw allow from 45.184.113.3 to any port 9000 proto tcp
ufw --force enable

systemctl daemon-reload
systemctl enable --now mongod
systemctl enable --now graylog-datanode
systemctl enable --now graylog-server

echo "INSTALL_STAGE1_COMPLETE"
