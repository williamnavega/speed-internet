param(
    [string]$BaseUri = "http://127.0.0.1:19000/api",
    [string]$CredentialPath = "$PSScriptRoot\..\.codex\private\graylog-admin-password.dpapi"
)

$ErrorActionPreference = "Stop"
$streamId = "6a6a59a8359337feaae6c6ea"

$encryptedPassword = Get-Content -LiteralPath $CredentialPath
$securePassword = ConvertTo-SecureString $encryptedPassword
$passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)
try {
    $password = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($passwordPointer)
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
}

$basicToken = [Convert]::ToBase64String(
    [Text.Encoding]::ASCII.GetBytes("admin:$password")
)
$headers = @{
    Authorization  = "Basic $basicToken"
    Accept         = "application/json"
    "X-Requested-By" = "Hostrios Solutions"
}

function New-Identifier {
    [guid]::NewGuid().ToString()
}

function New-ValuePivot {
    param(
        [string]$Id,
        [string]$Name,
        [string]$Field,
        [int]$Limit
    )

    [ordered]@{
        timerange        = $null
        query            = $null
        streams          = @($streamId)
        stream_categories = @()
        id               = $Id
        name             = $Name
        series           = @([ordered]@{ type = "count"; id = "count()"; field = $null })
        sort             = @()
        rollup           = $true
        type             = "pivot"
        row_groups       = @([ordered]@{
            type              = "values"
            fields            = @($Field)
            limit             = $Limit
            skip_empty_values = $true
        })
        column_groups    = @()
        filter           = $null
        filters          = @()
    }
}

function New-AggregationWidget {
    param(
        [string]$Id,
        [string]$Visualization,
        [AllowNull()][string]$Field,
        [AllowNull()][int]$Limit
    )

    $rowPivots = @()
    if ($Field -eq "timestamp") {
        $rowPivots = @([ordered]@{
            fields = @("timestamp")
            type   = "time"
            config = [ordered]@{
                interval = [ordered]@{ type = "auto"; scaling = 1.0 }
            }
        })
    } elseif ($Field) {
        $rowPivots = @([ordered]@{
            fields = @($Field)
            type   = "values"
            config = [ordered]@{ limit = $Limit }
        })
    }

    $visualizationConfig = $null
    if ($Visualization -eq "bar") {
        $visualizationConfig = [ordered]@{
            barmode    = "stack"
            axis_type  = "linear"
            axis_config = $null
        }
    } elseif ($Visualization -eq "table") {
        $visualizationConfig = [ordered]@{
            pinned_columns  = @()
            show_row_numbers = $true
        }
    }

    $sort = @()
    if ($Field -and $Field -ne "timestamp") {
        $sort = @([ordered]@{
            type      = "series"
            field     = "count()"
            direction = "Descending"
        })
    }

    [ordered]@{
        id                = $Id
        type              = "aggregation"
        filter            = $null
        filters           = @()
        timerange         = [ordered]@{ range = 3600; type = "relative" }
        query             = $null
        streams           = @($streamId)
        stream_categories = @()
        config            = [ordered]@{
            row_pivots         = $rowPivots
            units              = @{}
            column_pivots      = @()
            series             = @([ordered]@{
                config   = [ordered]@{ name = "Registros"; thresholds = @() }
                function = "count()"
            })
            sort               = $sort
            visualization      = $Visualization
            visualization_config = $visualizationConfig
            formatting_settings = $null
            rollup             = $true
            event_annotation   = $false
            column_limit       = $null
            row_limit          = if ($Limit) { $Limit } else { $null }
        }
        description       = $null
        context           = $null
    }
}

$queryId = New-Identifier
$searchTypeIds = @{
    total    = New-Identifier
    time     = New-Identifier
    protocol = New-Identifier
    public   = New-Identifier
    private  = New-Identifier
    event    = New-Identifier
    messages = New-Identifier
}

$searchTypes = @(
    [ordered]@{
        timerange = $null; query = $null; streams = @($streamId); stream_categories = @()
        id = $searchTypeIds.total; name = "Total de registros"
        series = @([ordered]@{ type = "count"; id = "count()"; field = $null })
        sort = @(); rollup = $true; type = "pivot"; row_groups = @(); column_groups = @()
        filter = $null; filters = @()
    }
    [ordered]@{
        timerange = $null; query = $null; streams = @($streamId); stream_categories = @()
        id = $searchTypeIds.time; name = "Eventos ao longo do tempo"
        series = @([ordered]@{ type = "count"; id = "count()"; field = $null })
        sort = @(); rollup = $true; type = "pivot"
        row_groups = @([ordered]@{
            type = "time"; fields = @("timestamp")
            interval = [ordered]@{ type = "auto"; scaling = 1.0 }
        })
        column_groups = @(); filter = $null; filters = @()
    }
    (New-ValuePivot $searchTypeIds.protocol "Distribuicao por protocolo" "cgnat_protocolo" 10)
    (New-ValuePivot $searchTypeIds.public "Top IPs publicos" "cgnat_ip_publico" 15)
    (New-ValuePivot $searchTypeIds.private "Top IPs privados CGNAT" "cgnat_ip_privado" 15)
    (New-ValuePivot $searchTypeIds.event "Eventos NAT" "cgnat_evento_codigo" 10)
    [ordered]@{
        timerange = $null; query = $null; streams = @($streamId); stream_categories = @()
        type = "messages"; id = $searchTypeIds.messages; name = "Alocacoes BPA recentes"
        limit = 50; offset = 0
        sort = @([ordered]@{ field = "timestamp"; order = "DESC" })
        fields = @(
            "timestamp", "cgnat_ip_publico", "cgnat_bloco_porta_inicio", "cgnat_bloco_porta_fim",
            "cgnat_bloco_portas_quantidade", "cgnat_bloco_porta_passo", "cgnat_protocolo",
            "cgnat_ip_privado", "cgnat_evento_codigo", "cgnat_exportador"
        )
        decorators = @(); filter = $null; filters = @()
    }
)

$searchBody = [ordered]@{
    queries = @([ordered]@{
        id           = $queryId
        timerange    = [ordered]@{ type = "relative"; range = 3600 }
        filter       = $null
        query        = [ordered]@{
            type         = "elasticsearch"
            query_string = "cgnat_finalidade:(registro_conexao_forense OR alocacao_bloco_bpa_forense)"
        }
        search_types = $searchTypes
    })
    parameters            = @()
    skip_no_streams_check = $false
}

$search = Invoke-RestMethod -Method Post -Uri "$BaseUri/views/search" -Headers $headers `
    -ContentType "application/json" -Body ($searchBody | ConvertTo-Json -Depth 30 -Compress)

$widgetIds = @{
    total    = New-Identifier
    time     = New-Identifier
    protocol = New-Identifier
    public   = New-Identifier
    private  = New-Identifier
    event    = New-Identifier
    messages = New-Identifier
}

$widgets = @(
    (New-AggregationWidget $widgetIds.total "numeric" $null $null)
    (New-AggregationWidget $widgetIds.time "bar" "timestamp" $null)
    (New-AggregationWidget $widgetIds.protocol "pie" "cgnat_protocolo" 10)
    (New-AggregationWidget $widgetIds.public "table" "cgnat_ip_publico" 15)
    (New-AggregationWidget $widgetIds.private "table" "cgnat_ip_privado" 15)
    (New-AggregationWidget $widgetIds.event "pie" "cgnat_evento_codigo" 10)
    [ordered]@{
        id = $widgetIds.messages; type = "messages"; filter = $null; filters = @()
        timerange = [ordered]@{ range = 3600; type = "relative" }
        query = $null; streams = @($streamId); stream_categories = @()
        config = [ordered]@{
            fields = @(
                "timestamp", "cgnat_ip_publico", "cgnat_bloco_porta_inicio", "cgnat_bloco_porta_fim",
                "cgnat_bloco_portas_quantidade", "cgnat_bloco_porta_passo", "cgnat_protocolo",
                "cgnat_ip_privado", "cgnat_evento_codigo", "cgnat_exportador"
            )
            show_message_row = $true
            show_summary     = $true
            sort             = @()
        }
        description = $null; context = $null
    }
)

$widgetMapping = @{}
foreach ($key in $widgetIds.Keys) {
    $widgetMapping[$widgetIds[$key]] = @($searchTypeIds[$key])
}

$positions = @{}
$positions[$widgetIds.total] = [ordered]@{ col = 1; row = 1; height = 2; width = 3 }
$positions[$widgetIds.protocol] = [ordered]@{ col = 4; row = 1; height = 4; width = 4 }
$positions[$widgetIds.event] = [ordered]@{ col = 8; row = 1; height = 4; width = 4 }
$positions[$widgetIds.time] = [ordered]@{ col = 1; row = 5; height = 4; width = 11 }
$positions[$widgetIds.public] = [ordered]@{ col = 1; row = 9; height = 5; width = 5 }
$positions[$widgetIds.private] = [ordered]@{ col = 7; row = 9; height = 5; width = 5 }
$positions[$widgetIds.messages] = [ordered]@{ col = 1; row = 14; height = 7; width = 11 }

$widgetTitles = @{}
$widgetTitles[$widgetIds.total] = "Eventos BPA recebidos"
$widgetTitles[$widgetIds.time] = "Volume de eventos por horario"
$widgetTitles[$widgetIds.protocol] = "Protocolos"
$widgetTitles[$widgetIds.public] = "IPs publicos mais utilizados"
$widgetTitles[$widgetIds.private] = "Clientes CGNAT mais ativos"
$widgetTitles[$widgetIds.event] = "Eventos BPA: 1 aloca / 2 libera"
$widgetTitles[$widgetIds.messages] = "Alocacoes BPA recentes - pesquisa forense"

$state = @{}
$state[$queryId] = [ordered]@{
    titles                = [ordered]@{
        tab    = [ordered]@{ title = "BPA Operacional - 1 hora" }
        widget = $widgetTitles
    }
    widgets               = $widgets
    widget_mapping        = $widgetMapping
    positions             = $positions
    formatting            = [ordered]@{ highlighting = @() }
    display_mode_settings = [ordered]@{ positions = @{} }
    static_message_list_id = $null
}

$viewBody = [ordered]@{
    entity = [ordered]@{
        title       = "CGNAT Forense ISP"
        summary     = "Operacao, capacidade e pesquisa de registros CGNAT"
        description = "Use IP publico, porta, protocolo e horario UTC; correlacione o IP privado com RADIUS/PPPoE."
        type        = "DASHBOARD"
        search_id   = $search.id
        state       = $state
        properties  = @()
        requires    = @{}
        favorite    = $true
    }
}

try {
    $view = Invoke-RestMethod -Method Post -Uri "$BaseUri/views" -Headers $headers `
        -ContentType "application/json" -Body ($viewBody | ConvertTo-Json -Depth 40 -Compress)
} catch {
    $detail = $_.ErrorDetails.Message
    if (-not $detail) {
        $detail = $_.Exception.Message
    }
    Write-Error "A pesquisa $($search.id) foi criada, mas o dashboard foi recusado: $detail"
}

[pscustomobject]@{
    SearchId   = $search.id
    DashboardId = $view.id
    Title      = $view.title
    Widgets    = $widgets.Count
}
