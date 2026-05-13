# Other System configuration
## Key locations

| Name | Location |
| --- | --- |
| Microservice source code locations | <https://gitlab.cloud.spacetalk.co/product/platform/microservices> |
| UI source code locations | <https://gitlab.cloud.spacetalk.co/product/platform/UI> |
| Common GitLab CI Pipeline configuration | <https://gitlab.cloud.spacetalk.co/ci-cd/ci-templates> |
| Common Code configuration | <https://gitlab.cloud.spacetalk.co/ci-cd/common-code-config> |
| Terraform environment configuration | <https://gitlab.cloud.spacetalk.co/infrastructure> |
| Gitlab Runner images in use: | <https://gitlab.cloud.spacetalk.co/ci-cd/docker> |

## Deployment environments

The platform will be deployed to three environments:

| Environment | Purpose | UI URI | API Domain(s) |
| --- | --- | --- | --- |
| Development | Used to test latest code and new feature changes | https://app.dev.cloud.spacetalk.co/ | https://api.dev.cloud.spacetalk.co/<br/>https://apse2.test.cloud.spacetalk.co/ |
| Test  also known as staging | Used for system and integration testing | https://app.test.cloud.spacetalk.co/ | https://api.test.cloud.spacetalk.co/<br/>https://apse2.test.cloud.spacetalk.co/ |
| Production | Live application used by users | https://app.spacetalk.co/ | https://api.spacetalk.co/<br/>https://apse2.api.spacetalk.co/ |

Each environment exists within its own AWS Account to ensure complete segregation of environments.

Each deployment will be controlled vi Gitlab CI Pipelines. Deployments to Test and Production environments will be manually triggered and must only originate from the main code branch of each service. Releases will be managed and co-ordinated in line with the [SDLC](https://spacetalkco.sharepoint.com/SitePages/SDLC.aspx) .

## Continuous Integration and Continuous Deployment (CICD)
### Pipelines

A Pipeline is a collection of automated jobs split into different stages. We use Gitlab CI Pipelines to control quality and releases.

Each UI and Service Layer Software Item will have its own version controlled Gitlab CI Pipeline configuration file (.gitlab-ci.yml). Generally, these will include the common Gitlab CI Pipeline templates unless otherwise specified in detailed design.

The Gitlab CI Pipeline templates ensure that on each commit a number of test and verification steps occur to ensure code quality. They can also facilitate the release to a development environment.

On merging of new features to the main code branch the pipelines also allow either releases to Test and Production environments or the publication of packages to our private Gitlab NPM repository.

### Runners

A Gitlab Runner is a Docker Instance that executes each Pipeline job individually that can spin up or down as needed.

To ensure build and deployment consistency our runners Docker images are configured and managed as code.

Our node-serverless docker image is used for all runners related to this system.

### Terraform

Terraform is utilised to manage common infrastructure / core-networking components as code.

Common infrastructure managed by Terraform in relation to the platform includes the following for each of the three environments:

- VPCs,
- Route53,
- shared S3 buckets,
- KMS config,
- CloudFront configuration,
- SES,
- SSL Certificates.

Infrastructure management terraform configuration files are managed and versioned in Gitlab at https://gitlab.cloud.spacetalk.co/infrastructure 

### SST framework

Microservices will use the [SST.dev Framework](https://sst.dev/) to ensure appropriate infrastructure and code is provisioned, deployed and controlled for that Microservice.

The serverless framework utilise Pulumi and the AWS API to control deployments.

Each Microservice code repository has a version and change controlled serverless configuration file (sst.config.ts) which specifies the following:

- Lambda Functions to be deployed
- API Endpoints to be configured
- Permissions to be granted to lambda functions
- Configuration of lambda functions including environment variables, runtime, memory and timeout requirements
- Additional third-party resources (and their respective configuration required) by the Microservice e.g.
  + Message Queues
  + SNS Topics
  + DynamoDB tables
  + S3 Buckets
  + Any other resource orchestrate-able with Pulumi
  
## Naming conventions

Naming conventions for AWS resources will be as per our [SDLC](https://spacetalkco.sharepoint.com/SitePages/SDLC.aspx) published cloud naming conventions .

Naming of Software Items code repositories will follow the pattern:

- **ui-<purpose>** for User Interface software items e.g., ui-common
- **ms-<purpose>** for Microservice software Items e.g., ms-auth

Microservices deployed will use **ms-<purpose>** as their service name in the SST framework configuration.
