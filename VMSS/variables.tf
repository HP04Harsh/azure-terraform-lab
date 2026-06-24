variable "rules" {
    type = map(object({
        name= string,
        priority= number,
        port = number
    }))
    default = {
      "HTTP" = {priority=100,port=80},
      "SSH" = {priority=110,port=22}
    }

}