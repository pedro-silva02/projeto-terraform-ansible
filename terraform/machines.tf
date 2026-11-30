resource "libvirt_domain" "app" {
  name        = "vm-app"
  type        = "kvm"
  memory      = 768
  memory_unit = "MiB"
  vcpu        = 1

  os = {
    type         = "hvm"
    type_arch    = "x86_64"
    type_machine = "q35"

    boot_devices = [
      {
        dev = "hd"
      }
    ]
  }

  devices = {
    serials = [
      {
        type = "pty"
        target = {
          port = 0
          type = "isa-serial"
        }
      }
    ]

    consoles = [
      {
        type = "pty"
        target = {
          port = 0
          type = "serial"
        }
      }
    ]

    disks = [
      {
        driver = {
          name = "qemu"
          type = "qcow2"
        }

        source = {
          volume = {
            pool   = "projeto"
            volume = libvirt_volume.app.name
          }
        }

        target = {
          dev = "vda"
          bus = "virtio"
        }
      },
      {
        device = "cdrom"

        source = {
          volume = {
            pool   = "projeto"
            volume = libvirt_volume.cloudinit["app"].name
          }
        }

        target = {
          dev = "sda"
          bus = "sata"
        }
      }
    ]

    interfaces = [
      {
        source = {
          network = {
            network = libvirt_network.rede_projeto.name
          }
        }

        model = {
          type = "virtio"
        }
      }
    ]
  }
}

resource "libvirt_domain" "proxy" {
  name        = "vm-proxy"
  type        = "kvm"
  memory      = 512
  memory_unit = "MiB"
  vcpu        = 1

  os = {
    type         = "hvm"
    type_arch    = "x86_64"
    type_machine = "q35"

    boot_devices = [
      {
        dev = "hd"
      }
    ]
  }

  devices = {
    serials = [
      {
        type = "pty"
        target = {
          port = 0
          type = "isa-serial"
        }
      }
    ]

    consoles = [
      {
        type = "pty"
        target = {
          port = 0
          type = "serial"
        }
      }
    ]

    disks = [
      {
        driver = {
          name = "qemu"
          type = "qcow2"
        }

        source = {
          volume = {
            pool   = "projeto"
            volume = libvirt_volume.proxy.name
          }
        }

        target = {
          dev = "vda"
          bus = "virtio"
        }
      },
      {
        device = "cdrom"

        source = {
          volume = {
            pool   = "projeto"
            volume = libvirt_volume.cloudinit["proxy"].name
          }
        }

        target = {
          dev = "sda"
          bus = "sata"
        }
      }
    ]

    interfaces = [
      {
        source = {
          network = {
            network = libvirt_network.rede_projeto.name
          }
        }

        model = {
          type = "virtio"
        }
      }
    ]
  }
}

resource "libvirt_domain" "db" {
  name        = "vm-db"
  type        = "kvm"
  memory      = 768
  memory_unit = "MiB"
  vcpu        = 1

  os = {
    type         = "hvm"
    type_arch    = "x86_64"
    type_machine = "q35"

    boot_devices = [
      {
        dev = "hd"
      }
    ]
  }

  devices = {
    serials = [
      {
        type = "pty"
        target = {
          port = 0
          type = "isa-serial"
        }
      }
    ]

    consoles = [
      {
        type = "pty"
        target = {
          port = 0
          type = "serial"
        }
      }
    ]

    disks = [
      {
        driver = {
          name = "qemu"
          type = "qcow2"
        }

        source = {
          volume = {
            pool   = "projeto"
            volume = libvirt_volume.db.name
          }
        }

        target = {
          dev = "vda"
          bus = "virtio"
        }
      },
      {
        device = "cdrom"

        source = {
          volume = {
            pool   = "projeto"
            volume = libvirt_volume.cloudinit["db"].name
          }
        }

        target = {
          dev = "sda"
          bus = "sata"
        }
      }
    ]

    interfaces = [
      {
        source = {
          network = {
            network = libvirt_network.rede_projeto.name
          }
        }

        model = {
          type = "virtio"
        }
      }
    ]
  }
}
