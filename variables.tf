variable "project" {
    type=string
}

variable "environment" {
    type=string
}

variable "sgname"{
    type=string
}

variable "vpcid" {
  type=string
}

variable "tags" {
    type=map
    default={}
}