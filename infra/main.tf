
resource "terraform_data" "docker_install" {

  triggers_replace = [
    data.aws_instance.existing.id,
    filesha256("${path.module}/../scripts/install-docker.sh")
  ]

  connection {
    type        = "ssh"
    user        = var.ssh_user
    host        = data.aws_instance.existing.public_ip
    private_key = file(var.ssh_private_key_path)
    timeout     = "5m"
  }

  provisioner "file" {
    source      = "${path.module}/../scripts/install-docker.sh"
    destination = "/tmp/install-docker.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/install-docker.sh",
      "sudo /tmp/install-docker.sh"
    ]
  }
}
