datacenter = "dc1"
data_dir = "/opt/consul"
encrypt = "fhBm8KVEchPEbD1d1QNWSJIOEfL/9X2gpo8n1AnRQ18="

addresses = {
  https = "0.0.0.0"
}
ports {
  https = 8501
  grpc = 8502
  grpc_tls = 8503
}
tls {
  defaults {
    ca_file = "/etc/consul.d/certs/consul-agent-ca.pem"
    verify_incoming = false
    verify_outgoing = true
    verify_server_hostname = true
  }
}
auto_encrypt = {
  tls = true
}

retry_join = ["10.10.10.7", "10.10.10.14", "10.10.10.6"]

acl {
  enabled = true
  default_policy = "deny"
  enable_token_persistence = true
}


