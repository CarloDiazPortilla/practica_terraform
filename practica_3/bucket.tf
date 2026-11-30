data "aws_caller_identity" "current" {}
data "aws_region" "current" {}


# account regional bucket
resource "aws_s3_bucket" "providers" {
  count            = 5
  bucket           = format("${count.index}-providers-%s-%s-an", data.aws_caller_identity.current.account_id, data.aws_region.current.region)
  bucket_namespace = "account-regional"

  tags = {
    Owner       = "Carlo"
    Environment = "DEV"
    Office      = "Proveedores"
  }
}
