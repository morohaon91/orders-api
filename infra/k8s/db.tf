# Postgres: one Pod, and a Service named orders-db
resource "kubernetes_deployment_v1" "db" {
  metadata {
    name      = "orders-db"
    namespace = "final"
  }
  spec {
    replicas = 1
    selector {
      match_labels = { app = "orders-db" }
    }
    template {
      metadata {
        labels = { app = "orders-db" }
      }
      spec {
        container {
          name  = "postgres"
          image = "postgres:16-alpine"
          env {
            name  = "POSTGRES_PASSWORD"
            value = "devpass"
          }
          env {
            name  = "POSTGRES_DB"
            value = "orders"
          }
        }
      }
    }
  }
  depends_on = [kubernetes_namespace_v1.final]
}

resource "kubernetes_service_v1" "db" {
  metadata {
    name      = "orders-db"
    namespace = "final"
  }
  spec {
    selector = { app = "orders-db" }
    port {
      port = 5432
    }
  }
  depends_on = [kubernetes_namespace_v1.final]
}
