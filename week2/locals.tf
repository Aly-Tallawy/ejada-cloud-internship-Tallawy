locals {
  vcn_name            = "${var.name_prefix}-vcn"
  public_subnet_name  = "${var.name_prefix}-public-subnet"
  private_subnet_name = "${var.name_prefix}-private-subnet"
  igw_name            = "${var.name_prefix}-igw"
  natgw_name          = "${var.name_prefix}-natgw"
  private_rt_name     = "${var.name_prefix}-private-rt"
  private_sl_name     = "${var.name_prefix}-private-sl"

  lb_name          = "${var.name_prefix}-lb"
  lb_listener_name = "${var.name_prefix}-listener"
  lb_backend_name  = "${var.name_prefix}-backend-set"

  instance_name = "${var.name_prefix}-instance"
  bastion_name  = "${var.name_prefix}-bastion"
  jump_vm_name  = "${var.name_prefix}-jumpvm"

  fss_name          = "${var.name_prefix}-fs"
  mount_target_name = "${var.name_prefix}-mt"
  
  freeform_tags = {
    project     = "week2-lab"
    owner       = "aly-tallawy"
    environment = "internship"
  }
}
