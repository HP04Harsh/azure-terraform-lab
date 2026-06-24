variable "buisness-unit" {
  description = "Enter the your department"
  default     = "IT"
  type        = string
}

variable "environment" {
  description = "Enter the envrionment"
  default     = "prod"
  type        = string
}

variable "subnets" {
  type = map(string)
  default = {
    "web-app"    = "10.0.1.0/24",
    "db-app"     = "10.0.2.0/24",
    "server-app" = "10.0.3.0/24",
    "bastion"    = "10.0.4.0/24"
  }

}


locals {
  name = "${var.buisness-unit}-${var.environment}"
  common_tags = {
    env  = "${var.environment}",
    cost = "${var.buisness-unit}"

  }
}