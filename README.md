# Jenkins Backup and Restore using AWS S3

## Project Overview

This project demonstrates how to automate Jenkins backups using AWS S3 and restore Jenkins data after a simulated server failure.

## Technologies Used

- Jenkins
- AWS EC2
- AWS S3
- IAM Role
- AWS CLI
- Git
- GitHub
- Cron

## Project Workflow

1. Install Jenkins on EC2
2. Configure IAM Role for S3 access
3. Create an S3 bucket
4. Write a backup script
5. Upload Jenkins backups to S3
6. Schedule automated backups using Cron
7. Store the backup script in GitHub
8. Simulate Jenkins failure
9. Restore Jenkins from the backup
10. Verify successful recovery

## Backup Script

Run manually:

```bash
./backup.sh
```

## Cron Job

```bash
0 2 * * * /home/ubuntu/backup.sh >> /home/ubuntu/backup.log 2>&1
```

## Restore Steps

```bash
sudo systemctl stop jenkins
sudo mv /var/lib/jenkins /var/lib/jenkins_old
sudo mkdir /var/lib/jenkins
sudo tar -xzf jenkins-<backup>.tar.gz -C /
sudo chown -R jenkins:jenkins /var/lib/jenkins
sudo systemctl start jenkins
```

## Outcome

- Automated Jenkins backups to Amazon S3
- Successful restore after simulated data loss
- Backup script version-controlled in GitHub
