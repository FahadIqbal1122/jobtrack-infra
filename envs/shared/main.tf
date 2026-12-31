module "registry" {
  source = "../../modules/registry"

  project      = "jobtrack"
  repositories = ["api", "migrate", "web"]
  keep_last    = 20
  force_delete = false
}