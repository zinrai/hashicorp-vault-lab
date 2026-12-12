# The savalet role only, not identity/oidc/token/*: a JWT for another
# audience would let this worker call a service it has no business with.
path "identity/oidc/token/savalet" {
  capabilities = ["read"]
}
