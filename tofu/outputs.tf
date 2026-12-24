output "ansible_inventory" {
  value = yamlencode({
    all = {
      vars = { ansible_user = "admin" }
      children = {
        for role in ["server", "agent"] : role => {
          hosts = {
            for name, n in var.nodes : name => { ansible_host = split("/", n.ip)[0] }
            if n.role == role
          }
        }
      }
    }
  })
}
