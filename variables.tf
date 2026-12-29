variable "instancetype" {
  default     = "t3.micro"
  type        = string
  description = "Change the type accordig to your needs"
}
variable "key-name" {
  type        = string
  description = "Use your own key"
}
variable "sec-tag" {
  type        = string
  default     = "docker-instance"
  description = "Use tags"
}
variable "docer-intance-ports" {
  type        = list(number)
  description = "docker-instance-sec-gr-inbound-rules"
  default     = [22, 80, 8080]
}
variable "server-name" {
  type        = string
  description = "Use as hostname"
  default     = "docker-instance"
}
variable "num-of-instance" {
  type        = number
  default     = 1
  description = "Enter the # of instance to be provisioned"
}