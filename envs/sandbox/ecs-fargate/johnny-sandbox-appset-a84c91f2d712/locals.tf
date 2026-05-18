locals {
  name_prefix = "styxcd-demo"

  common_tags = {
    Project          = "styxcd"
    EnvironmentClass = var.environment_class
    EnvironmentName  = var.environment_name
    AppSet           = var.app_set_name
    ManagedBy        = "terraform"
  }
}
