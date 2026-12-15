variable "environment" {
    description = "Deployment environment ( dev, stg or prod)"
    type = string
    default = "dev"

    validation {
      condition = contains(["dev", "stg" , "prod"], var.environment)
      error_message = "Environment must be  dev, stg or prod"
    }
}

variable "instance_config" {
    description = "Core compute specifications for EC2 instance"
    type = object({
      ami_id = string
      instance_type = string
      root_volume_size = number
      enable_monitoring = optional(bool,false) # Defaults to false if ommited
    })

    validation {
      condition = can(regex("^ami-[a-z0-9]{8,17}$", var.instance_config.ami_id))
      error_message = "The ami_id must be a valid AWS AMI identifier (e.g., ami-0abcdef1234567890)."
    }
}

variable "allowed_ssh_cidrs" {
    description = "List of CIDR blocks permitted to access port 22"
    type        = list(string)
    default     = ["10.0.0.0/8"]
}

variable "default_tags" {
    description = "Base tags applied to all resources"
    type        = map(string)
    default = {
        Terraform = true
        Project   = "Roboshop"
    }
}

variable "db_connection_secret" {
    description = "Sensitive secret string injected into user_data"
    type        = string
    sensitive   = true
}

variable "bootstrap_api_token" {
    description = "Short-lived token used only during initial instance setup (never saved to state)"
    type        = string
    ephemeral   = true
}