# orders-api: several Pods, and a Service open on localhost:8080
resource "kubernetes_deployment_v1" "app" {
  metadata {
    name      = "orders-api"
    namespace = "final"
  }
  spec {
    replicas = var.replicas
    selector {
      match_labels = { app = "orders-api" }
    }
    template {
      metadata {
        labels = { app = "orders-api" }
      }
      spec {
        container {
          name              = "orders-api"
          image             = var.image
          image_pull_policy = "IfNotPresent"
          env {
            name  = "DATABASE_URL"
            value = "postgres://postgres:devpass@orders-db:5432/orders"
          }
        }
      }
    }
  }
  depends_on = [kubernetes_deployment_v1.db]
}

resource "kubernetes_service_v1" "app" {
  metadata {
    name      = "orders-api"
    namespace = "final"
  }
  spec {
    type     = "LoadBalancer"
    selector = { app = "orders-api" }
    port {
      port        = 8080
      target_port = var.app_port
    }
  }
  depends_on = [kubernetes_namespace_v1.final]
}
