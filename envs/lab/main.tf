module "hub" {
  source   = "../../modules/vpc"
  name     = "${var.name}-hub"
  cidr     = var.hub_cidr
  az_count = var.az_count
}

module "app" {
  source   = "../../modules/vpc"
  name     = "${var.name}-app"
  cidr     = var.app_cidr
  az_count = var.az_count
}

module "data" {
  source   = "../../modules/vpc"
  name     = "${var.name}-data"
  cidr     = var.data_cidr
  az_count = var.az_count
}

module "tgw" {
  source = "../../modules/tgw"
  name   = "${var.name}-tgw"
}

# Attachments + segmentation rules:
# - hub is associated to hub RT
# - app is associated to app RT and can propagate to hub RT (so hub learns app routes)
# - data is associated to data RT and can propagate to hub RT ONLY (keeps app<->data blocked by default)

module "attach_hub" {
  source = "../../modules/attachment"

  name                = "${var.name}-attach-hub"
  tgw_id              = module.tgw.tgw_id
  vpc_id              = module.hub.vpc_id
  subnet_ids          = module.hub.private_subnet_ids
  associate_rt_id     = module.tgw.rt_hub_id
  propagate_to_rt_ids = [module.tgw.rt_hub_id]
}

module "attach_app" {
  source = "../../modules/attachment"

  name                = "${var.name}-attach-app"
  tgw_id              = module.tgw.tgw_id
  vpc_id              = module.app.vpc_id
  subnet_ids          = module.app.private_subnet_ids
  associate_rt_id     = module.tgw.rt_app_id
  propagate_to_rt_ids = [module.tgw.rt_hub_id] # hub learns app routes
}

module "attach_data" {
  source = "../../modules/attachment"

  name                = "${var.name}-attach-data"
  tgw_id              = module.tgw.tgw_id
  vpc_id              = module.data.vpc_id
  subnet_ids          = module.data.private_subnet_ids
  associate_rt_id     = module.tgw.rt_data_id
  propagate_to_rt_ids = [module.tgw.rt_hub_id] # hub learns data routes
}

# Flow logs (cost controlled)
module "flowlogs_hub" {
  count          = var.enable_flow_logs ? 1 : 0
  source         = "../../modules/flowlogs"
  name           = "${var.name}-hub"
  vpc_id         = module.hub.vpc_id
  retention_days = var.flow_logs_retention_days
}

module "flowlogs_app" {
  count          = var.enable_flow_logs ? 1 : 0
  source         = "../../modules/flowlogs"
  name           = "${var.name}-app"
  vpc_id         = module.app.vpc_id
  retention_days = var.flow_logs_retention_days
}

module "flowlogs_data" {
  count          = var.enable_flow_logs ? 1 : 0
  source         = "../../modules/flowlogs"
  name           = "${var.name}-data"
  vpc_id         = module.data.vpc_id
  retention_days = var.flow_logs_retention_days
}
