variable "image" {
  description = "Local image of orders-api"
  type        = string
  default     = "orders-api:2.0"
}

variable "replicas" {
  description = "How many copies of orders-api"
  type        = number
  default     = 4
}

variable "app_port" {
  description = "Port the app listens on inside the Pod"
  type        = number
  default     = 3000
}
