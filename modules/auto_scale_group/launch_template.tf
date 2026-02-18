resource "aws_launch_template" "webserver_launch_template" {
  name = "webserver-launch-template"

  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_size = 8
    }
  }
  instance_type = var.instance_type
  image_id = var.ami
  user_data = base64encode(file("${path.module}/userdata.sh"))
  key_name = aws_key_pair.webserver_kp.key_name
  vpc_security_group_ids= var.vpc_security_group_ids
  
}