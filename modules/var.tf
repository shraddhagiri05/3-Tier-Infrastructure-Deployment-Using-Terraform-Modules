variable "key_name" {
  description = "Existing EC2 key pair name"
  default = "mumbai-key"
}
variable "private_subnet_cidrs" {
  type = list(string)
  default = [
    "10.0.16.0/20",
    "10.0.32.0/20"
  ]
}