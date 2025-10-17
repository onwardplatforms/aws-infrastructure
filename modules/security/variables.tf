variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "enable_waf" {
  description = "Enable AWS WAF"
  type        = bool
  default     = true
}

variable "enable_guardduty" {
  description = "Enable AWS GuardDuty"
  type        = bool
  default     = true
}

variable "enable_shield_advanced" {
  description = "Enable AWS Shield Advanced"
  type        = bool
  default     = false
}

variable "alb_arn" {
  description = "ALB ARN for Shield protection"
  type        = string
  default     = ""
}

variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
}

variable "admin_cidr_blocks" {
  description = "CIDR blocks allowed for admin access (SSH to bastion)"
  type        = list(string)
  default     = [] # Must be explicitly set for security
}

variable "sftp_allowed_cidrs" {
  description = "CIDR blocks allowed for SFTP access"
  type        = list(string)
  default     = [] # Must be explicitly set for security
}