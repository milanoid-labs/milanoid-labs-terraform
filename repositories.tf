# Settings applied to every repository in the organization.
# Squash-only merge strategy: keeps history linear and branches tidy.
locals {
  # Topic added to every managed repository, to distinguish it from
  # non-managed repos in the org.
  managed_topic = "terraform-managed"

  # Referenced by name (not via github_repository.this["template-repo"]) in
  # the `template` block below: since template-repo is itself one of the
  # for_each instances of github_repository.this, referencing another
  # instance of the same resource from within it is a self-reference -
  # OpenTofu builds the dependency graph per-resource, not per-instance, so
  # that would make github_repository.this depend on itself and cycle.
  template_repository_name = "template-repo"

  merge_strategy = {
    allow_merge_commit          = false
    allow_squash_merge          = true
    allow_rebase_merge          = false
    allow_auto_merge            = true
    delete_branch_on_merge      = true
    squash_merge_commit_title   = "PR_TITLE"
    squash_merge_commit_message = "PR_BODY"
  }

  repositories = {
    "homelab-cluster" = {
      description  = "My Homelab Cluster"
      visibility   = "public"
      has_issues   = true
      has_projects = true
      has_wiki     = true
      topics       = ["fluxcd", "kubernetes"]
      is_template  = false
      auto_init    = false
      use_template = false
      dependabot   = false
    }
    "fizz-buzz" = {
      description  = ""
      visibility   = "public"
      has_issues   = true
      has_projects = true
      has_wiki     = false
      topics       = ["java", "ci-cd"]
      is_template  = false
      auto_init    = false
      use_template = false
      dependabot   = true
    }
    "milanoid-labs-terraform" = {
      description  = "OpenTofu code to manage the milanoid-labs GitHub organization"
      visibility   = "public"
      has_issues   = true
      has_projects = true
      has_wiki     = false
      topics       = ["tofu", "terraform"]
      is_template  = false
      auto_init    = false
      use_template = false
      dependabot   = false
    }
    "devops-study-app" = {
      description  = "(My) Python project for Mischa's DevOps Masterclass"
      visibility   = "public"
      has_issues   = true
      has_projects = true
      has_wiki     = false
      topics       = ["python", "uv"]
      is_template  = false
      auto_init    = false
      use_template = false
      dependabot   = false
    }
    "milanoid-aws-terraform" = {
      description  = "OpenTofu code for my personal ECS lab in AWS"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["tofu", "terraform", "aws", "ecs"]
      is_template  = false
      auto_init    = false
      use_template = false
      dependabot   = false
    }
    "LFS256-code" = {
      description  = "Code for DevOps and Workflow Management with Argo (LFS256)"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["argo", "gitops"]
      is_template  = false
      auto_init    = false
      use_template = false
      dependabot   = false
    }
    "import-me-tofu" = {
      description  = "test tofu import feature"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = []
      is_template  = false
      auto_init    = false
      use_template = false
      dependabot   = false
    }
    "milanoid-net-terraform" = {
      description  = "Cloudflare milanoid.net Terraform configuration"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["tofu", "terraform", "cloudflare", "dns"]
      is_template  = false
      auto_init    = false
      use_template = false
      dependabot   = false
    }
    # Private: the tailnet config names family devices and, in the ACL,
    # eventually family members' emails.
    "milanoid-tailscale-terraform" = {
      description  = "OpenTofu configuration for the milanoid Tailscale tailnet"
      visibility   = "private"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["tofu", "terraform", "tailscale"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    # Public: Nexus config holds no secrets (credentials are CI secrets / tfvars), and
    # it doubles as a reference. CI runs on homelab-runners, the only runners on the
    # LAN that can reach Nexus (192.168.1.204:8081).
    "nexus-config-terraform" = {
      description  = "OpenTofu configuration for the homelab Nexus Repository (repos, roles, users)"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["tofu", "terraform", "nexus"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    # Public: DependencyTrack config holds no secrets (the API key is a CI secret / local
    # env file), and it doubles as a reference. CI runs on homelab-runners: DependencyTrack
    # is LAN-only (http://dependencytrack.milanoid.net, homelab-cluster ingress).
    "dependencytrack-config-terraform" = {
      description  = "OpenTofu configuration for the homelab DependencyTrack (teams, projects, settings)"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["tofu", "terraform", "dependencytrack"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    # Public: Hetzner resources (the Storage Box that holds the NAS's encrypted off-site
    # backup, homelab-cluster #872). No secrets in the repo: the Hetzner API token is a CI
    # secret / local env file, and generated passwords live only in the S3 state. CI runs
    # on homelab-runners, like the other tofu repos.
    "milanoid-hetzner-terraform" = {
      description  = "OpenTofu configuration for Hetzner resources (Storage Box for the NAS off-site backup)"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["tofu", "terraform", "hetzner"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    # Private: config of the OPNsense box that replaces the ASUS router as the home gateway
    # (homelab-cluster #988). Firewall rules, NAT and internal addressing would map the home
    # network's defences for anyone. The API key is a CI secret / local env file, not in git.
    # No ruleset: the free plan doesn't enforce them on private repos, so PR-only is by
    # convention, as for milanoid-tailscale-terraform. CI runs on homelab-runners (LAN).
    "opnsense-config-terraform" = {
      description  = "OpenTofu configuration for the homelab OPNsense firewall"
      visibility   = "private"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["tofu", "terraform", "opnsense"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    # Public: VM-based GitHub Actions runners for the homelab (KubeVirt + actions/scaleset):
    # the runner VM disk image (vm-image/) and the autoscaler. No secrets in the repo; CI
    # runs on homelab-runners, which reach Nexus (192.168.1.204:8081) to push the image.
    "kubevirt-scaleset" = {
      description  = "KubeVirt VM GitHub Actions runners: runner VM image and actions/scaleset autoscaler"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["kubevirt", "github-actions", "go", "homelab"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    # Public: shared composite GitHub Actions used by the org's workflows, e.g.
    # dependencytrack-sbom (SBOM of an image, uploaded to DependencyTrack before the push).
    # Public so any repo, public or private, can call them; they hold no secrets.
    "actions" = {
      description  = "Shared composite GitHub Actions for milanoid-labs workflows"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["github-actions", "homelab"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    "home-dashboard" = {
      description  = "Mobile-friendly dashboard for my Eaton xComfort smart home controller"
      visibility   = "public"
      has_issues   = true
      has_projects = true
      has_wiki     = false
      topics       = ["python", "uv", "home-automation"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    # Private: course files for Homelab OS part 2 (Proxmox on Hetzner, Rancher, RKE2 built
    # by Terraform), kept private like the course itself. Tokens live in the git-ignored .env and
    # terraform.tfvars. No ruleset: the free plan doesn't enforce them on private repos.
    "homelab-os-2" = {
      description  = "Homelab OS part 2: Proxmox on Hetzner, Rancher and an RKE2 cluster built with Terraform"
      visibility   = "private"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["terraform", "proxmox", "rancher", "rke2", "homelab"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    # Public: examples from the O'Reilly book "Generative AI on Kubernetes" (uv, transformers,
    # FastAPI). No secrets in the repo: the Hugging Face token stays in ~/.cache/huggingface.
    "gen-ai-kubernetes" = {
      description  = "Examples from the O'Reilly book Generative AI on Kubernetes"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = ["python", "uv", "kubernetes", "llm"]
      is_template  = false
      auto_init    = false
      use_template = true
      dependabot   = false
    }
    "template-repo" = {
      description  = "Template used to scaffold new milanoid-labs repositories"
      visibility   = "public"
      has_issues   = true
      has_projects = false
      has_wiki     = false
      topics       = []
      is_template  = true
      auto_init    = true
      use_template = false
      dependabot   = false
    }
  }
}

# https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository
resource "github_repository" "this" {
  for_each = local.repositories

  name        = each.key
  description = each.value.description
  visibility  = each.value.visibility

  has_issues   = each.value.has_issues
  has_projects = each.value.has_projects
  has_wiki     = each.value.has_wiki

  topics = concat(each.value.topics, [local.managed_topic])

  is_template = each.value.is_template
  auto_init   = each.value.auto_init

  # Create from template-repo instead of from scratch, so the repo starts
  # with a default branch/commit already in place (see #36: pushing
  # CODEOWNERS to a repo with no branches yet fails with a 404).
  dynamic "template" {
    for_each = each.value.use_template ? [1] : []
    content {
      owner      = var.github_organization
      repository = local.template_repository_name
    }
  }

  allow_merge_commit          = local.merge_strategy.allow_merge_commit
  allow_squash_merge          = local.merge_strategy.allow_squash_merge
  allow_rebase_merge          = local.merge_strategy.allow_rebase_merge
  allow_auto_merge            = local.merge_strategy.allow_auto_merge
  delete_branch_on_merge      = local.merge_strategy.delete_branch_on_merge
  squash_merge_commit_title   = local.merge_strategy.squash_merge_commit_title
  squash_merge_commit_message = local.merge_strategy.squash_merge_commit_message

  lifecycle {
    prevent_destroy = true
  }
}

# https://registry.terraform.io/providers/integrations/github/latest/docs/resources/workflow_repository_permissions
resource "github_workflow_repository_permissions" "devops_study_app" {
  repository                   = github_repository.this["devops-study-app"].name
  default_workflow_permissions = "write"
}

resource "github_workflow_repository_permissions" "home_dashboard" {
  repository                   = github_repository.this["home-dashboard"].name
  default_workflow_permissions = "write"
}

# GitHub App installations in this org and their repository access:
#   - arc-runners-milanoid-labs-org: "All repositories". Intentional, not
#     managed here - the provider has no resource for the installation-wide
#     repository_selection setting itself, only for individual repo grants
#     under "selected" mode.
#   - sonarqube-milanoid-bot: "All repositories". Same as above.
#   - Milanoid Renovate Bot (installation id 119949905): "Only select
#     repositories". Each granted repo is modeled explicitly below.
# https://registry.terraform.io/providers/integrations/github/latest/docs/resources/app_installation_repository
locals {
  renovate_installation_id = "119949905"
  # Renovate itself runs from homelab-cluster's CronJob, which lists the same repos
  # explicitly (autodiscover is off); a repo needs both entries.
  renovate_repositories = [
    "homelab-cluster",
    "devops-study-app",
    "home-dashboard",
    "kubevirt-scaleset",
    "dependencytrack-config-terraform",
    "milanoid-hetzner-terraform",
    "opnsense-config-terraform",
    "actions",
  ]
}

resource "github_app_installation_repository" "renovate" {
  for_each = toset(local.renovate_repositories)

  installation_id = local.renovate_installation_id
  repository      = github_repository.this[each.key].name
}
