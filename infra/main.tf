
resource "terraform_data" "docker_install" {

  triggers_replace = [
    data.aws_instance.existing.id,
    filesha256("${path.module}/../scripts/installdocker.sh")
  ]

  connection {
    type        = "ssh"
    user        = var.ssh_user
    host        = data.aws_instance.existing.public_ip
    private_key = file(var.ssh_private_key_path)
    timeout     = "5m"
  }

  provisioner "file" {
    source      = "${path.module}/../scripts/installdocker.sh"
    destination = "/tmp/installdocker.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "echo 'Checking Docker installation script'",
      "ls -lh /tmp/installdocker.sh",
      "test -f /tmp/installdocker.sh",
      "chmod +x /tmp/installdocker.sh",
      "sudo bash /tmp/installdocker.sh",
      "echo 'Docker installation script execution completed'"
    ]
  }
}
