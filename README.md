
## Ansible Capstone Project- Deploying application to kubernetes (EKS cluster)

First EKS Cluster and VPCS have been created using IaC (Terraform) [Check Terraform provisioning files in the eks BRANCH in this repo].
Then, I configured that AWS EKS cluster using Ansible. An Nginx deployment and service have been deployed to the cluster
through an Ansible playbook.


## Technologies I have used here:
- Ansible
- Jenkins
- Terraform
- AWS EKS
- Docker
- Python
- Git & 
- Linux


## I learned the following from this project:

- How to use the kubernetes.core.k8s module from the Ansible documentation, along with its 
  prerequisites (python3, pyYAML, kubernetes, and jsonpatch).
- How to create a new namespace in an EKS cluster and deploy an application into that namespace.
- How to generate and update a kubeconfig file to enable Ansible to connect to the EKS cluster.
- How to set environment variables required for the Kubernetes module to function correctly.



