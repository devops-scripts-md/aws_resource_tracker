#!/bin/bash
##################################
### Author: MD Jainoddin #########
### Date: 12/08/2026 #############
### Version :v1 ##################

####### This script track the aws resources ######
# EC2
# S3
# Lambda
# IAM users
# #################################################

set -x


echo "EC2 instance"
#list EC2 instance 
#aws ec2 describe-instances 
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'

echo "S3 buket list"
#list S3 buckets
aws s3 ls

echo "lambda details"
#list lambda
aws lambda list-functions


echo "IAM User details"
#list Iam users
aws iam list-users
aws iam list-users | jq '.Users[].UserName'









