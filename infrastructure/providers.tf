provider "aws" {
  region = "ap-southeast-2"
  assume_role {
    role_arn = var.provider_role_arn
  }

  default_tags {
    tags = {
      Environment = var.environment
      Owner       = "Platform"
      Service     = "DNS"
    }
  }
}

provider "aws" {
  alias = "parent"
  region = "ap-southeast-2"
  assume_role {
    role_arn = var.parent_provider_role_arn
  }

  default_tags {
    tags = {
      Environment = var.environment
      Owner       = "Platform"
      Service     = "DNS"
    }
  }
}
