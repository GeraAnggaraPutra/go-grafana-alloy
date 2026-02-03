logging {
  level = "info"
}

prometheus.scrape "go_app" {
  targets = [
    {
      "__address__" = "go-grafana-alloy:8001",
    },
  ]
  forward_to = [prometheus.remote_write.default.receiver]
}

prometheus.remote_write "default" {
  endpoint {
    url = "http://prometheus:9090/api/v1/write"
  }
}

local.file_match "app_logs" {
  path_targets = [
    {
      "__path__" = "/app/logs/*.log",
    },
  ]
}

loki.source.file "app_logs" {
  targets    = local.file_match.app_logs.targets
  forward_to = [loki.process.filter_logs.receiver]
}

loki.process "filter_logs" {
  stage.regex {
    expression = "(?P<ignore_path>/metrics|/health)"
  }

  stage.drop {
    source = "ignore_path"
    expression = "/metrics|/health"
  }

  stage.static_labels {
    values = {
      "job"  = "go-grafana-logs",
      "host" = "alloy",
    }
  }

  forward_to = [loki.write.default.receiver]
}

loki.write "default" {
  endpoint {
    url = "http://loki:3100/loki/api/v1/push"
  }
}