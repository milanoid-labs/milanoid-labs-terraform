# https://registry.terraform.io/providers/integrations/github/latest/docs/resources/actions_secret
resource "github_actions_secret" "devops_study_app_pat" {
  repository      = github_repository.this["devops-study-app"].name
  secret_name     = "DEVOPS_STUDY_APP"
  plaintext_value = var.devops_study_app_pat
}

resource "github_actions_secret" "home_dashboard_pat" {
  repository      = github_repository.this["home-dashboard"].name
  secret_name     = "HOME_DASHBOARD"
  plaintext_value = var.home_dashboard_pat
}

resource "github_actions_secret" "actions_release_pat" {
  repository      = github_repository.this["actions"].name
  secret_name     = "ACTIONS_RELEASE"
  plaintext_value = var.actions_release_pat
}

locals {
  nexus_secret_repository_ids = [
    github_repository.this["devops-study-app"].repo_id,
    github_repository.this["milanoid-labs-terraform"].repo_id,
    github_repository.this["home-dashboard"].repo_id
  ]
}

# https://registry.terraform.io/providers/integrations/github/latest/docs/resources/actions_organization_secret
resource "github_actions_organization_secret" "nexus_username" {
  secret_name             = "NEXUS_USERNAME"
  visibility              = "selected"
  selected_repository_ids = local.nexus_secret_repository_ids
  plaintext_value         = var.nexus_username
}

resource "github_actions_organization_secret" "nexus_password" {
  secret_name             = "NEXUS_PASSWORD"
  visibility              = "selected"
  selected_repository_ids = local.nexus_secret_repository_ids
  plaintext_value         = var.nexus_password
}

# Repos whose CI builds container images: each uploads the image's SBOM to DependencyTrack
# (milanoid-labs/actions dependencytrack-sbom) before pushing it. The key belongs to DT's
# Automation team (BOM upload, project auto-create, deactivate old versions), managed in
# milanoid-labs/dependencytrack-config-terraform; the key itself is made by hand in DT.
resource "github_actions_organization_secret" "dependencytrack_api_key" {
  secret_name     = "DEPENDENCYTRACK_API_KEY"
  visibility      = "selected"
  plaintext_value = var.dependencytrack_api_key
  selected_repository_ids = [
    github_repository.this["homelab-cluster"].repo_id,
    github_repository.this["devops-study-app"].repo_id,
    github_repository.this["home-dashboard"].repo_id,
    github_repository.this["kubevirt-scaleset"].repo_id,
  ]
}

# SONAR_TOKEN: one SonarQube Global Analysis Token for every repo's Sonar scan
# (SonarSource/sonarqube-scan-action) and quality gate. It is published twice
# from the same variable, because workflow runs triggered by Dependabot only
# receive Dependabot secrets, never Actions secrets. A global analysis token can
# only submit analyses, which limits the harm if unreviewed upstream code in a
# Dependabot PR reads it.
# https://registry.terraform.io/providers/integrations/github/latest/docs/resources/actions_organization_secret
resource "github_actions_organization_secret" "sonar_token" {
  secret_name     = "SONAR_TOKEN"
  visibility      = "all"
  plaintext_value = var.sonar_token
}

# https://registry.terraform.io/providers/integrations/github/latest/docs/resources/dependabot_organization_secret
resource "github_dependabot_organization_secret" "sonar_token" {
  secret_name     = "SONAR_TOKEN"
  visibility      = "all"
  plaintext_value = var.sonar_token
}
