pid_file = "/tmp/pidfile"

auto_auth {
  method "approle" {
    config = {
      role_id_file_path                   = "/vault-creds/role-id"
      secret_id_file_path                 = "/vault-creds/secret-id"
      remove_secret_id_file_after_reading = false
    }
  }
  sink "file" {
    config = {
      path = "/tmp/token"
    }
  }
}

# Every minute, not the default five: the JWT itself lives five minutes, and
# carries no lease that would tell the agent when to fetch the next one.
template_config {
  static_secret_render_interval = "1m"
}

# 0444, not 0400: the agent writes as root, and dagu on the host reads it
# as a user of its own. A lab simplification (docs/RATIONALE.md); on a
# host, a group the worker is in.
template {
  contents    = "{{ with secret \"identity/oidc/token/savalet\" }}{{ .Data.token }}{{ end }}"
  destination = "/vault/file/token"
  perms       = "0444"
}
