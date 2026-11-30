resource "libvirt_network" "rede_projeto" {
  name      = "rede-projeto"
  autostart = true

  forward = {
    mode = "nat"
  }

  domain = {
    name = "projeto.local"
  }

  dns = {
    enable = "yes"
  }

  ips = [{
    address = "10.10.20.1"
    prefix  = 24

    dhcp = {
      ranges = [{
        start = "10.10.20.100"
        end   = "10.10.20.200"
      }]
    }
  }]
}
