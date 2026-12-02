variable "webapp" {
 type = map(object({
   name = string
   resource_group_name = string
   location = string
   python_version = optional(string,null)
   node_version = optional(string,null)
   app_command_line = optional(string,null)
   spname = string

 }))
}