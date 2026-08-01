#!/bin/bash

DATE=$(date +%Y-%m-%d-%H-%M-%S)

BACKUP_NAME=jenkins-$DATE.tar.gz

BACKUP_DIR=/tmp

JENKINS_HOME=/var/lib/jenkins

S3_BUCKET=jenkins-project-s3-1

echo "Creating Jenkins backup..."

sudo tar -czf $BACKUP_DIR/$BACKUP_NAME $JENKINS_HOME

echo "Uploading to S3..."

aws s3 cp $BACKUP_DIR/$BACKUP_NAME s3://$S3_BUCKET/

echo "Cleaning temporary files..."

sudo rm -f $BACKUP_DIR/$BACKUP_NAME

echo "Backup completed successfully!"

