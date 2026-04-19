# Start by adding resources directly in this file.
# Once the configuration grows, move logical groups into modules/.

module "sample" {
  source = "../../modules/sample"

  enabled = false
}

