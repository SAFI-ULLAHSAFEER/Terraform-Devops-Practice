resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name = "safi-state-table"
  #billing_mode   = "PROVISIONED"  #Finops how a devops engineer manage finance. the operations through which with least finance more and better output.In this case provisioned means it will continously or active always running once it created and monthly bill occurs.
  #in this scenario we use pay_per_request means if you request 10 time then you only have to pay for 10 reuqest not for whole period.So PAY_PER_REQUEST is better.
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID" # Hash key is very important your lock_id is your hash key.

  attribute {
    name = "LockID"
    type = "S" #type S means String
  }
  tags = {
    Name = "safi-state-table"
  }
}