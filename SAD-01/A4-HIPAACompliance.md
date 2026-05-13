## Appendix 4: HIPAA Service Compliance

### AWS

We have a Business Associate Agreement with AWS.

The below table notes the AWS Services that we use and their HIPAA compliance. The list of confirmed HIPAA Eligible Services can be access here: <https://aws.amazon.com/compliance/hipaa-eligible-services-reference/>

| Type | HIPAA Eligible | Used for Health<br/>Data Storage | Used for Health<br/>Data Transit |
| --- | :---: | :---: | :---: |
| **Product Services** |  |  |  |
| API Gateway | Yes | No | Yes |
| AWS Lambda | Yes | No | Yes |
| Dynamo DB | Yes | Yes | Yes |
| ElastiCache | Yes | Yes | Yes |
| S3 | Yes | Yes | Yes |
| CloudFront | Yes | No | Yes |
| Global Acceleration | Yes | No | Yes |
| Web Application  Firewall | Yes | No | Yes |
| SNS | Yes | Yes | Yes |
| SQS | Yes | Yes | Yes |
| Simple Email, Service | Yes | No | No |
| VPC (and related services) | Yes | No | Yes |
| Elastic Load Balancing | Yes | No | Yes |
| Route 53 | Yes | No | No |
| OpenSearch | Yes | Yes | Yes |
| **Security Tools** |  |  |  |
| AWS Config | Yes | No | No |
| AWS CloudWatch\* | Yes | Possible\* | No |
| AWS GuardDuty | Yes | No | No |
| AWS Control Tower | Yes | No | No |
| AWS Inspector | Yes | No | No |
| AWS Single Sign On | Yes | No | No |
| AWS Organisation | Yes | No | No |

\* CloudWatch primarily stores application logging information (not health data) but that does not preclude personal information being written to a log. All care must be taken to ensure no personal identifiable information (other than user account emails) is written to log files.

### Datadog

Our Datadog log monitoring service is HIPAA compliant, and a Business Associate Agreement has been entered into.

Datadog primarily stores application logging information (not health data) but that does not preclude personal information being written to a log. All care must be taken to ensure no personal identifiable information (other than user account emails) is written to log files.