client {
  enabled = true
  server_join {
    retry_join = [ "10.10.10.7:4647", "10.10.10.6:4647", "10.10.10.14:4647" ]
    retry_max = 3
    retry_interval = "15s"
  }
  meta {
  }
}

plugin "docker" {
  config {
    allow_caps = [ "ALL" ]
    allow_privileged = true
    volumes {
      enabled = true
    }
  }
}

#plugin "raw_exec" {
#  config {
#    enabled = true
#  }
#}
