# output "<LABEL>" {
#   type        = <TYPE>
#   value       = <EXPRESSION>
#   description = "<STRING>"
#   sensitive   = <true|false>
#   ephemeral   = <true|false>
#   depends_on  = [<REFERENCE>]
#   deprecated  = "<STRING>"

#   precondition {
#     condition     = <EXPRESSION>
#     error_message = "<STRING>"
#   }
# }

# Save output to a json file
# terraform output -json > tf_outputs.json


# output "aws_inatance_info" {
#     value = aws_instance.roboshop[0].private_ip
# }

output "ami_id" {
    value = data.aws_ami.joindevops.id 
}