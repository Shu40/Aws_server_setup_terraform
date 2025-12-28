output "instance_public_ip" {
  description = "the public ip of instace"
  value = aws_instance.nginxserver.public_ip
}
 
 output "instace_url" {
   description = "my instance url"
   value = "http://${aws_instance.nginxserver.public_ip}"
 }