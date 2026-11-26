locals {
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    /* example local.vpc_id = "vpc-0123456789abcdef0" */
    private_subnet_ids = split ("," , data.aws_ssm_parameter.private_subnet_ids.value)
    backend_alb_sg_id = data.aws_ssm_parameter.backend_alb_sg_id.value

    common_tags = {
        Project = var.project
        Environment = var.environment
        Terraform = "true"
    }
}
                           