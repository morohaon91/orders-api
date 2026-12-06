terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
  }
}

# Talks to the cluster exactly like kubectl:
# same kubeconfig file, same context
provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "docker-desktop"
}

resource "kubernetes_namespace_v1" "final" {
  metadata {
    name = "final"
  }
}
