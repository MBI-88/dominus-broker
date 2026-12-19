
variable "dominus_image_name" {
  type    = string
  default = "dominus-broker:local"
}

variable "dominus_file" {
  type        = string
  description = "Path to the Docker build context (repo root with Dockerfile), relative to Terraform cwd or absolute"
}

variable "dominus_container_name" {
  type    = string
  default = "dominus"
}

variable "dominus_container_ports" {
  type = list(object({
    internal = number
    external = number
  }))
}

variable "dominus_volume_cert" {
  type        = string
  description = "Name cert"
  default     = "dominus_certs"
}

variable "dominus_volume_driver" {
  type    = string
  default = "local"
}

variable "dominus_network_name" {
  type = string
}

variable "dominus_container_cpu_resources" {
  type    = string
  default = "4"
}

variable "dominus_container_memory_resources" {
  type    = number
  default = 1000
}

variable "dominus_container_healcheck" {
  type    = list(string)
  default = ["CMD", "wget", "-qO-", "--header", "x-api-key: dominus_example_@10102024KeyServerToken", "http://127.0.0.1:8000/health"]
}

variable "dominus_github_token" {
  type = string
}

variable "dominus_container_env" {
  type = list(string) 
  default = [
    "PROD=false",
    "BANNER=true",
    "APP_CONFIG={\"grpc_config\":{\"port\":5000,\"api_token\":\"dominus-api-key-1233464687\"},\"rest_config\":{\"port\":8000,\"api_token\":\"dominus_example_@10102024KeyServerToken\",\"allow_origins\":\"0.0.0.0/0\"},\"cert_config\":{\"key_file\":\"./certs/cert.key\",\"ssl_ca_cert\":\"./certs/ca_cert.pem\",\"ssl_cert\":\"./certs/cert.pem\"},\"redis_config\":{\"port\":6379,\"memory_db\":0,\"checker_db\":1,\"host\":\"localhost\",\"password\":\"dominus\",\"tls\":false,\"username\":\"dominus\",\"idem_potency_ex\":10,\"stream_id\":\"consumer\",\"group_id\":\"consumer-group\"},\"log_config\":{\"log_mode\":\"cmd\",\"log_url\":\"\"}}"
  ]
}