resource "aws_ssm_parameter" "vpc_id" {
  name  = "/${var.project}/${var.environment}/vpc_id"
  type  = "String"
  value = module.vpc.vpc_id
}

resource "aws_ssm_parameter" "public_subnet_ids" {
  name  = "/${var.project}/${var.environment}/public_subnet_ids"
  type  = "StringList"
  value = join(",", module.vpc.public_subnet_ids)
}
  /* we are storing in aws in the form of string

  subnet-00817f676e3edf558, subnet-0839aecc3198c3e99 
  --> for terrform it is string  --> for AWS it is string list

  actually we got 

  vpc_ids = [
      "subnet-00817f676e3edf558",
      "subnet-0839aecc3198c3e99",
   ]
   but AWS doesnt stores like that we need to convert it  */




resource "aws_ssm_parameter" "private_subnet_ids" {
  name  = "/${var.project}/${var.environment}/private_subnet_ids"
  type  = "StringList"
  value = join(",", module.vpc.private_subnet_ids)
}

resource "aws_ssm_parameter" "database_subnet_ids" {
  name  = "/${var.project}/${var.environment}/database_subnet_ids"
  type  = "StringList"
  value = join(",", module.vpc.database_subnet_ids)
}