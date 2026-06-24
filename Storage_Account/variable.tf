resource "random_string" "rds" {
  length = 10
  lower = true
  upper = false
  special = false
}

locals {
  strg_name = "strg-${random_string.rds.result}"
}

