datacenter = "dc1"
data_dir = "/opt/consul"
encrypt = "fhBm8KVEchPEbD1d1QNWSJIOEfL/9X2gpo8n1AnRQ18="

tls {
   defaults {
      ca_file = "/etc/consul.d/certs/consul-agent-ca.pem"
      cert_file = "/etc/consul.d/certs/dc1-server-consul-0.pem"
      key_file = "/etc/consul.d/certs/dc1-server-consul-0-key.pem"

      verify_incoming = false
      verify_outgoing = false
      verify_server_hostname = false
   }
   internal_rpc {
      verify_server_hostname = true
   }
}

auto_encrypt {
  allow_tls = true
}

retry_join = ["10.10.10.7", "10.10.10.14", "10.10.10.6"]

acl {
  enabled = true
  default_policy = "allow"
  enable_token_persistence = true
}

