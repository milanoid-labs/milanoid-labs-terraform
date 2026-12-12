variable "github_organization" {
  description = "Name of the GitHub organization to manage."
  type        = string
  default     = "milanoid-labs"
}

variable "devops_study_app_pat" {
  description = "PAT used by release-please in the devops-study-app repository. Provide via the TF_VAR_devops_study_app_pat environment variable; never commit a value."
  type        = string
  sensitive   = true
}

variable "home_dashboard_pat" {
  description = "PAT used by release-please in the home-dashboard repository. Provide via the TF_VAR_home_dashboard_pat environment variable; never commit a value."
  type        = string
  sensitive   = true
}

variable "actions_release_pat" {
  description = "PAT used by release-please in the actions repository (fine-grained: contents + pull requests write on milanoid-labs/actions). Provide via the TF_VAR_actions_release_pat environment variable; never commit a value."
  type        = string
  sensitive   = true
}

variable "nexus_username" {
  description = "Nexus username used by devops-study-app to publish artifacts. Provide via the TF_VAR_nexus_username environment variable; never commit a value."
  type        = string
  sensitive   = true
}

variable "nexus_password" {
  description = "Nexus password used by devops-study-app to publish artifacts. Provide via the TF_VAR_nexus_password environment variable; never commit a value."
  type        = string
  sensitive   = true
}

variable "dependencytrack_api_key" {
  description = "API key of the DependencyTrack Automation team (BOM upload), exposed to image-building workflows as the DEPENDENCYTRACK_API_KEY organization secret. Provide via the TF_VAR_dependencytrack_api_key environment variable; never commit a value."
  type        = string
  sensitive   = true
}

variable "sonar_token" {
  description = "SonarQube Global Analysis Token, exposed to all repositories as the SONAR_TOKEN Actions and Dependabot organization secrets. Provide via the TF_VAR_sonar_token environment variable; never commit a value."
  type        = string
  sensitive   = true

  # CI sets TF_VAR_sonar_token from a repo secret; if that secret is missing the
  # value is an empty string, which would otherwise be published as the token.
  validation {
    condition     = length(var.sonar_token) > 0
    error_message = "sonar_token must not be empty."
  }
}

variable "sonar_host_url" {
  description = "Base URL of the SonarQube server, exposed to workflows as the SONAR_HOST_URL organization Actions variable."
  type        = string
  default     = "http://sonar.milanoid.net:9000"
}
