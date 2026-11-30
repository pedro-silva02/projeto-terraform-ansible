locals {
  cloudinit_instances = {
    app   = "vm-app"
    proxy = "vm-proxy"
    db    = "vm-db"
  }
}

resource "libvirt_cloudinit_disk" "seed" {
  for_each = local.cloudinit_instances

  name      = "${each.value}-cloudinit.iso"
  user_data = file("${path.module}/cloud-init/user-data")

  meta_data = yamlencode({
    instance-id    = each.value
    local-hostname = each.value
  })
}

resource "libvirt_volume" "cloudinit" {
  for_each = local.cloudinit_instances

  name = "${each.value}-cloudinit.iso"
  pool = "projeto"

  target = {
    format = {
      type = "iso"
    }
  }

  create = {
    content = {
      url = libvirt_cloudinit_disk.seed[each.key].path
    }
  }
}
