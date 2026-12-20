{
    "UserId": "<REDACTED_USER_ID>",
    "Account": "<REDACTED_AWS_ACCOUNT_ID>",
    "Arn": "arn:aws:iam::<REDACTED_AWS_ACCOUNT_ID>:user/<REDACTED_USER>"
}
------------------------------------------------------------
|                       DescribeVpcs                       |
+--------------+-----------------+-------------------------+
|     Cidr     |      Name       |          VpcId          |
+--------------+-----------------+-------------------------+
|  10.20.0.0/16|  lab-4-vpc-vpc  |  vpc-00afef11984d1031e  |
+--------------+-----------------+-------------------------+
BUCKET=lab-4-bashirullah09-assets
{
    "Status": "Enabled"
}
{
    "PublicAccessBlockConfiguration": {
        "BlockPublicAcls": true,
        "IgnorePublicAcls": true,
        "BlockPublicPolicy": true,
        "RestrictPublicBuckets": true
    }
}
HTTP/1.1 403 Forbidden
x-amz-request-id: JN2N40KSBETCMMDM
x-amz-id-2: SL9WpMIAH3Nv64MOUgI9otwJju9KSJGmP7wwrjWDlc937bwqWo5TGFDgFXRMAJAS7LUd1WfjatA=
Date: Sun, 20 Dec 2026 16:38:49 GMT
Content-Type: application/xml
CF_DOMAIN=dxxxxxxxxxxxxx.cloudfront.net
CF_DOMAIN=d3lqm8rk5k4kvf.cloudfront.net
x-cache: Miss from cloudfront
x-cache: Miss from cloudfront
--- Request 1 ---
HTTP/2 200 
x-cache: Hit from cloudfront
via: 1.1 e84ac7c48bcaf88bde0fb096fb97628c.cloudfront.net (CloudFront)
--- Request 2 ---
HTTP/2 200 
x-cache: Hit from cloudfront
via: 1.1 d03e1fdb296cec133b80d2f6e5d8974a.cloudfront.net (CloudFront)
--- Request 3 ---
HTTP/2 200 
x-cache: Hit from cloudfront
via: 1.1 0cbd41082a6576859c7276cb4bd0e42c.cloudfront.net (CloudFront)
VER uploads/sample.txt f0TSj7iHJvEXkZ3.rXjHPJjY73hQBdR. False
VER uploads/sample.txt JIj16Dv7eUVL2nAs.NlR40rAyqfPeskK False
VER uploads/sample.txt YNGoZJkb2g0N4.XLZ9vPWVDby57zp6HH False
VER uploads/sample.txt 0pPUZJyfQyYwHUsvKUk3dP1_YyRzXKKg False
DEL uploads/sample.txt qvZ1Zg9ZuGg.JFRTdOPl2cGx_BhxwcAj True
DEL uploads/sample.txt FD_hN1x1VKIDHKtE7KRdIOQIxAe0UI7H False
2026-12-20 17:15:45         10 sample.txt
PRESIGNED_URL=<REDACTED_PRESIGNED_URL>
HTTP/1.1 307 Temporary Redirect
x-amz-bucket-region: ap-south-1
Server: AmazonS3
x-amz-request-id: TW99H153B6ZKSWG1
x-amz-id-2: z/vVVJejPNdKhfjjFbQkuLZsgolSKozePk0K9DX9K4fFYYjctgNv4oyeKYcah0Sj2NysgIgqud2Qs84rrBmdE9ouN3VRld8s
Location: <REDACTED_PRESIGNED_URL>
Content-Type: application/xml
Transfer-Encoding: chunked
Date: Sun, 20 Dec 2026 17:18:17 GMT
Connection: close

<?xml version="1.0" encoding="UTF-8"?>
<Error><Code>TemporaryRedirect</Code><Message>Please re-send this request to the specified temporary endpoint. Continue to use the original request endpoint for future requests.</Message><Endpoint>lab-4-bashirullah09-assets.s3.ap-south-1.amazonaws.com</Endpoint><Bucket>lab-4-bashirullah09-assets</Bucket><RequestId>TW99H153B6ZKSWG1</RequestId><HostId>z/vVVJejPNdKhfjjFbQkuLZsgolSKozePk0K9DX9K4fFYYjctgNv4oyeKYcah0Sj2NysgIgqud2Qs84rrBmdE9ouN3VRld8s</HostId></Error>HTTP/1.1 200 OK
x-amz-id-2: b/aQYx33xz0NFrX0bgZtIH2ZmZF2UadS+oT8XYvo9UeLOhP62YJfh+Wz+wkO6vtn/OMAyPT+tYo2bgRJPdlaCcxZUIBRzWbK
x-amz-request-id: PMSETC81S6ZYGVW5
Server: AmazonS3
Date: Sun, 20 Dec 2026 17:19:19 GMT
x-amz-version-id: mtNtasEBkrM16MpW9A.X2bj5CQywjt0g
x-amz-server-side-encryption: AES256
ETag: "e4baf58543ae5d36ee4a829e63028eae"
x-amz-checksum-crc64nvme: 1nhUVUyQaD8=
x-amz-checksum-type: FULL_OBJECT
Content-Length: 0

2026-12-20 17:19:19         15 photo.jpg
2026-12-20 17:15:45         10 sample.txt
--------------------------------------------------------------------------------------------------------
|                                            DescribeSubnets                                           |
+-------------+-----------------+-----------------------------------------+----------------------------+
|     AZ      |      Cidr       |                  Name                   |         SubnetId           |
+-------------+-----------------+-----------------------------------------+----------------------------+
|  ap-south-1a|  10.20.128.0/20 |  lab-4-vpc-subnet-private1-ap-south-1a  |  subnet-033d8fee0247263a2  |
|  ap-south-1b|  10.20.16.0/20  |  lab-4-vpc-subnet-public2-ap-south-1b   |  subnet-0006a140d57f279f6  |
|  ap-south-1b|  10.20.144.0/20 |  lab-4-vpc-subnet-private2-ap-south-1b  |  subnet-0768e8f56437461a1  |
|  ap-south-1a|  10.20.0.0/20   |  lab-4-vpc-subnet-public1-ap-south-1a   |  subnet-0b9c9dbc6d3ef4574  |
+-------------+-----------------+-----------------------------------------+----------------------------+
VPC_ID=vpc-00afef11984d1031e
APP_A=subnet-033d8fee0247263a2
APP_B=subnet-0768e8f56437461a1
EFS_SG=sg-0d19cf69d08089975
APP_SG=None
FS_ID=fs-0aaaf61399f7d4f10
----------------------------------------------------------------------------------------------------
|                                       DescribeMountTargets                                       |
+-------------+----------------+--------------------------+-----------+----------------------------+
|     AZ      |      Ip        |      MountTargetId       |   State   |         SubnetId           |
+-------------+----------------+--------------------------+-----------+----------------------------+
|  ap-south-1a|  10.20.143.186 |  fsmt-04e59642f71b6dc55  |  creating |  subnet-033d8fee0247263a2  |
|  ap-south-1b|  10.20.151.94  |  fsmt-0285aa318be89799f  |  creating |  subnet-0768e8f56437461a1  |
+-------------+----------------+--------------------------+-----------+----------------------------+
-------------------------------------------------------------------------
|                         DescribeMountTargets                          |
+-------------+----------------+--------------------------+-------------+
|     AZ      |      Ip        |      MountTargetId       |    State    |
+-------------+----------------+--------------------------+-------------+
|  ap-south-1a|  10.20.143.186 |  fsmt-04e59642f71b6dc55  |  available  |
|  ap-south-1b|  10.20.151.94  |  fsmt-0285aa318be89799f  |  available  |
+-------------+----------------+--------------------------+-------------+
Step 5 (EFS):
- File System: fs-0aaaf61399f7d4f10 (encrypted, available)
- Security Group: sg-0d19cf69d08089975 (lab4-efs-sg, TCP 2049 from 10.20.0.0/16)
- Mount Target A (ap-south-1a, subnet-033d8fee0247263a2): fsmt-04e59642f71b6dc55 (10.20.143.186, available)
- Mount Target B (ap-south-1b, subnet-0768e8f56437461a1): fsmt-0285aa318be89799f (10.20.151.94, available)
- Mount test: skipped from 172.31.4.104 (default VPC vs 10.20.0.0/16); nfs-common not installed
----------------------------------------------------------------------------------------------
|                                      CreateBackupVault                                     |
+-----------------+--------------------------------------------------------------------------+
|  BackupVaultArn |  arn:aws:backup:ap-south-1:<REDACTED_AWS_ACCOUNT_ID>:backup-vault:lab4-backup-vault   |
|  BackupVaultName|  lab4-backup-vault                                                       |
|  CreationDate   |  2026-12-20T17:29:28.608000+00:00                                        |
+-----------------+--------------------------------------------------------------------------+
---------------------------------------------------------------------------------------------
|                                    DescribeBackupVault                                    |
+----------------+--------------------------------------------------------------------------+
|  Arn           |  arn:aws:backup:ap-south-1:<REDACTED_AWS_ACCOUNT_ID>:backup-vault:lab4-backup-vault   |
|  RecoveryPoints|  0                                                                       |
|  VaultName     |  lab4-backup-vault                                                       |
+----------------+--------------------------------------------------------------------------+
ROLE_ARN=arn:aws:iam::<REDACTED_AWS_ACCOUNT_ID>:role/lab4-backup-role
PLAN_ID=38cb49ea-ef7e-4461-950d-43500b33859b
SEL_ID=ea5f6de6-9a6b-407b-bbd7-79f8180f297c
JOB_ID=a8db72ff-6a59-4e4e-af09-16885153949a
-------------------------------------------------------------------------------------------------------
|                                          DescribeBackupJob                                          |
+-------------+---------------------------------------------------------------------------------------+
|  JobId      |  a8db72ff-6a59-4e4e-af09-16885153949a                                                 |
|  ResourceArn|  arn:aws:elasticfilesystem:ap-south-1:<REDACTED_AWS_ACCOUNT_ID>:file-system/fs-0aaaf61399f7d4f10   |
|  State      |  PENDING                                                                              |
+-------------+---------------------------------------------------------------------------------------+
---------------------------------------------------------------
|                      DescribeBackupJob                      |
+--------------------+----------------------------------------+
|  BackupSizeInBytes |  72                                    |
|  CompletionDate    |  2026-12-20T17:32:29.073000+00:00      |
|  JobId             |  a8db72ff-6a59-4e4e-af09-16885153949a  |
|  State             |  COMPLETED                             |
+--------------------+----------------------------------------+
Step 6 (AWS Backup):
- Vault: lab4-backup-vault
- Role: lab4-backup-role
- Plan: 38cb49ea-ef7e-4461-950d-43500b33859b (lab4-daily-backup-plan)
- Selection: ea5f6de6-9a6b-407b-bbd7-79f8180f297c
- Backup Job: a8db72ff-6a59-4e4e-af09-16885153949a (COMPLETED, 72 bytes)
Terraform Apply Outputs:
- cloudfront_domain: d2yf2fuy5q4ebx.cloudfront.net
- efs_id: fs-05607cb1af0c0e62f
