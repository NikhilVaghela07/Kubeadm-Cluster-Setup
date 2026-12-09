variable "ports" {
  type = set(number)
  description = "enter security group ports"
}

variable "region" {
  type = string
  description = "provider region for infrastrcture"
}

variable "key_name" {
  type        = string
  description = "Name of the EC2 key pair to create"
}

variable "private_key_filename" {
  type        = string
  description = "Local path where Terraform saves the generated private key"
}

variable "cidr_ipv4" {
  type = list(string)
  description = "provide list of cidr block for security group"
}


variable "instance_type" {
  type = string
  description = "enter instance type eg. t3.micro, t2.micro"
}

variable "worker_node_count" {
  type = number
  description = "enter how many worker node ec2 instance want"
}

variable "tags_for_ec2_master" {
  type = map(string)
  description = "Tags for ec2 instance master node"
}

variable "tags_for_ec2_worker" {
  type = map(string)
  description = "Tags for ec2 instance worker node"
}

variable "sg_name" {
  type        = string
  description = "Add security name"
}

variable "ip_protocol_outgooing" {
  type        = string
  description = "outbound rule for ec2"
}

variable "protocol_incomming" {
  type        = string
  description = "inbound rule for ec2"
}

variable "tags_for_sg" {
  type        = map(string)
  description = "tags for security group"
}
