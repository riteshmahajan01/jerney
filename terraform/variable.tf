variable "aws_region" {
description = " AWS region to deploy the EKS cluster"
type    = string
default = "eu-west-1"
}

variable "environment" {
    description = "Environment name (dev, staging, prod)"
    type = string
    default = "dev"
}

variable "cluster_name" {
    description = "Name of the EKS cluster"
    type = string
    default = "jerney-eks"
}

variable "cluster_version" {
    description = "kubernetes version for the EKS cluster"
    type = string
    default = "1.37"
}

variable "vpc_cidr" {
    description = "CIDR block for the vpc"
    type = string
    default = "10.0.0.0/16"
}