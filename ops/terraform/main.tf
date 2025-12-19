# Start a container
resource "docker_container" "nginx" {
  name  = "nginx-terraform"
  image = docker_image.nginx.image_id
   ports {
    internal = "80"
    external = "8888"
  }
}

resource "docker_image" "nginx" {
    name="nginx:1.29.4-alpine-slim"
}