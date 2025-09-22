server = true
bootstrap_expect = 3
server = true
bootstrap_expect = 3

bind_addr="10.10.10.14"
client_addr="0.0.0.0"

performance {
  raft_multiplier = 1
}

connect {
  enabled = true
}

addresses {
  grpc = "127.0.0.1"
}

ports {
  grpc  = 8502
  grpc_tls = 8503
}

ui_config {
  enabled = true
}

