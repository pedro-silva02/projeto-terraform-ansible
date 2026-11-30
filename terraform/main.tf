terraform {
  required_providers {
    libvirt = {
      source  = "dmacvicar/libvirt"
      version = "0.9.9"
    }
  }
}

provider "libvirt" {
  uri = "qemu:///system"
}

resource "libvirt_volume" "app" {
  name = "vm-app.qcow2"
  pool = "projeto"

  target = {
    format = {
      type = "qcow2"
    }
  }

  create = {
    content = {
      url = "file:///var/lib/libvirt/images/projeto/ubuntu-24.04-cloudimg-amd64.img"
    }
  }
}

resource "libvirt_volume" "proxy" {
  name = "vm-proxy.qcow2"
  pool = "projeto"

  target = {
    format = {
      type = "qcow2"
    }
  }

  create = {
    content = {
      url = "file:///var/lib/libvirt/images/projeto/ubuntu-24.04-cloudimg-amd64.img"
    }
  }
}

resource "libvirt_volume" "db" {
  name = "vm-db.qcow2"
  pool = "projeto"

  target = {
    format = {
      type = "qcow2"
    }
  }

  create = {
    content = {
      url = "file:///var/lib/libvirt/images/projeto/ubuntu-24.04-cloudimg-amd64.img"
    }
  }
}
