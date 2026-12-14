

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}



provider "docker" { 
  host = "unix:///var/run/docker.sock"
}


resource "docker_container" "container01" {
  image = "nginx:latest"
  name  = "NginxContainer01"


 ports {
    internal=80
    external=7070

  }

}


