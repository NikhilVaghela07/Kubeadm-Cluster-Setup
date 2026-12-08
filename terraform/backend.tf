terraform {
  backend "s3" {
    bucket = "kuberentes-cluster-kubeadmm"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
