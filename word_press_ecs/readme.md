
https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/users/details/cloud_user/create-access-key


https://github.com/pluralsight-cloud/aws-certified-solutions-architect-associate/tree/main/bootcamp-hands-on-labs/04-week-4/4.3%20-%20Hosting%20a%20Wordpress%20Application%20on%20ECS%20Fargate%20with%20RDS%20DB%20and%20Parameter%20Store


# create aws_access_key_id and aws_secret_access_key via cloudshell
```
git clone https://github.com/mxcheung/aws-ecs.git
cd /home/cloudshell-user/aws-ecs/word_press_ecs/user_credentials/

response=$(aws iam create-access-key --output json)

# Write the response to a JSON file
echo "$response" > access-key-response.json

# Extract AccessKeyId and SecretAccessKey from the response file
access_key_id=$(jq -r '.AccessKey.AccessKeyId' access-key-response.json)
secret_access_key=$(jq -r '.AccessKey.SecretAccessKey' access-key-response.json)

# Print the extracted values (optional)
echo "AccessKeyId: $access_key_id"
echo "SecretAccessKey: $secret_access_key"

export MY_ENV_DIR="$HOME/environment"
cd $MY_ENV_DIR/aws-ecs/word_press_ecs/
. ./set_up.sh


cd /home/cloudshell-user/aws-ecs/word_press_ecs/user_credentials/
. ./set_up.sh
cd /home/cloudshell-user/aws-ecs/word_press_ecs/
. ./set_up.sh

```

 

# step 1 - quickstart
```
git clone https://github.com/mxcheung/aws-ecs.git
cd /home/cloudshell-user/aws-ecs/word_press_ecs/
. ./set_up.sh

export AWS_ACCESS_KEY_ID=AKIAZESXXXXXXXXXXXXXXX
export AWS_SECRET_ACCESS_KEY=4mWan3ZPXXXXXXXX
git clone https://github.com/mxcheung/aws-ecs.git
export MY_ENV_DIR="$HOME/environment"
cd $MY_ENV_DIR/aws-ecs/word_press_ecs/
. ./set_up.sh


```



# Install step by step

```
export aws_access_key_id=AKIA5Wzzzzzzz
export aws_secret_access_key=k8NWd1mtCRazzzzzzzzzzzzzzzzzz
git clone https://github.com/mxcheung/aws-ecs.git
export aws_access_key_id=AKIAZXXXXXXXXX
export aws_secret_access_key=rjQ68lnGFhjezzzzzzzzzzzzzzzzzzz
cd /home/ec2-user/environment/aws-ecs/
cd /home/ec2-user/environment/aws-ecs/word_press_ecs/user_credentials
. ./set_up.sh
aws logs create-log-group --log-group-name /ecs/wordpress-td
cd /home/ec2-user/environment/aws-ecs/word_press_ecs/networks
. ./set_up.sh
cd /home/ec2-user/environment/aws-ecs/word_press_ecs/rds
nohup bash ./set_up.sh  > /home/ec2-user/environment/aws-ecs/word_press_ecs/rds/set_up.log 2>&1 &
cd /home/ec2-user/environment/aws-ecs/word_press_ecs/ecs-cluster
. ./set_up.sh
cd /home/ec2-user/environment/aws-ecs/word_press_ecs/ecr
. ./set_up.sh
cd /home/ec2-user/environment/aws-ecs/word_press_ecs/ecs-task-definition
. ./set_up.sh
cd /home/ec2-user/environment/aws-ecs/word_press_ecs/ecs
. ./set_up.sh

```

# Test RDS Connection Cloud 9
```
cloud_user:~/environment/aws-ecs/word_press_ecs/rds (main) $ sudo yum -y install telnet

cloud_user:~/environment/aws-ecs/word_press_ecs/rds (main) $ telnet wordpress.cw86n944zjs4.us-east-1.rds.amazonaws.com 3306
Trying 10.0.20.160...
Connected to wordpress.cw86n944zjs4.us-east-1.rds.amazonaws.com.
Escape character is '^]'.
J
```

```
cloud_user:~/environment/aws-ecs/word_press_ecs/rds (main) $ mysql --user=admin --password  -h wordpress.xxxxxx.us-east-1.rds.amazonaws.com
Enter password: 
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MySQL connection id is 35
Server version: 8.0.35 Source distribution

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MySQL [(none)]>
```

# Reference
https://github.com/pluralsight-cloud/aws-certified-solutions-architect-associate/tree/main/bootcamp-hands-on-labs/04-week-4/4.3%20-%20Hosting%20a%20Wordpress%20Application%20on%20ECS%20Fargate%20with%20RDS%20DB%20and%20Parameter%20Store
