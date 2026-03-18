provider "kubernetes" {
  config_path = "~/.kube/config"
}

resource "kubernetes_pod" "mongo" {
  metadata {
    name = "mongodb-pod"
    labels = {
      app = "mongodb"
    }
  }

  spec {
    container {
      image = "mongo:latest"
      name  = "mongodb"

      port {
        container_port = 27017
      }
    }
  }
}
