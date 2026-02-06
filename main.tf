# On dit à Terraform de travailler avec AWS
provider "aws" {
  region = "eu-west-3" # Région Paris
}

# On définit la création du bucket S3
resource "aws_s3_bucket" "mon_test_bucket" {
  bucket = "formation-devops-binome-2026" # /!\ Doit être unique au monde
}

# Optionnel : On ajoute un tag pour s'y retrouver
resource "aws_s3_bucket_tagging" "tags" {
  bucket = aws_s3_bucket.mon_test_bucket.id
  tagging {
    tag {
      key   = "Environnement"
      value = "Apprentissage"
    }
  }
}