variable "domain_master_user_password" {
  type      = string
  sensitive = true
}

module "opensearch" {
  source                      = "../.."
  project_name                = "opensearch-dev"
  domain_master_user_password = var.domain_master_user_password
  domain_master_username      = "admin-dev"
}
