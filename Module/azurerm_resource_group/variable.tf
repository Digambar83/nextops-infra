variable "config" {
     type = map(object({
    name     = string
    location = string
  }))
}