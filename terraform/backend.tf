# Example backend configuration for remote state
# Rename this file to backend.tf and update with your values

terraform {
  backend "s3" {
    bucket       = "demo-terraform-state-bucket"
    key          = "eks-cluster/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true

    # dynamodb_table = "terraform-state-lock"

    # Optional: use a specific profile
    # profile = "demo-aws-profile"
  }
}

# To create the S3 bucket and DynamoDB table for state locking:

# aws s3api create-bucket \
#   --bucket demo-terraform-state-bucket \
#   --region us-east-1 #\
#   # --create-bucket-configuration LocationConstraint=us-east-1

# aws s3api put-bucket-versioning \
#   --bucket demo-terraform-state-bucket \
#   --versioning-configuration Status=Enabled

# aws s3api put-bucket-encryption \
#   --bucket demo-terraform-state-bucket \
#   --server-side-encryption-configuration '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'

# aws dynamodb create-table \
#   --table-name terraform-state-lock \
#   --attribute-definitions AttributeName=LockID,AttributeType=S \
#   --key-schema AttributeName=LockID,KeyType=HASH \
#   --billing-mode PAY_PER_REQUEST \
#   --region us-east-1
