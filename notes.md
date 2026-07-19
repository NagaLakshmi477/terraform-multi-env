# Multiple Infrastructure using Terraform

## Environments

* dev
* qa
* sit
* uat
* pre-prod
* prod

---

## Naming Convention

Base domain:

* lakshmireddy.site

### Resource Naming Pattern

* roboshop-<env>-<service>

Examples:

### DEV

* roboshop-dev-mongodb
* roboshop-dev-redis
* roboshop-dev-mysql

### UAT

* roboshop-uat-mongodb
* roboshop-uat-redis
* roboshop-uat-mysql

### PROD

* roboshop-prod-mongodb
* roboshop-prod-redis
* roboshop-prod-mysql

---

## DNS / Site Naming

Pattern:

* <service>-<env>.lakshmireddy.site

Example:

* mongodb-dev.lakshmireddy.site

# How to Run Provisioners (Terraform Commands)

1. Initialize Terraform with backend config:

* `terraform init -backend-config=dev/backend.tf`

2. Plan using environment-specific variables:

* `terraform plan -var-file=dev/dev.tfvars`

3. Apply the changes:

* `terraform apply -var-file=dev/dev.tfvars`

---

## Explanation

* `init` → initializes Terraform and configures the backend (e.g., S3 for state)
* `plan` → shows what changes will be made using the given variables
* `apply` → creates/updates infrastructure and runs provisioners

Note:

* Provisioners run automatically during `terraform apply`


# Switching to PROD Environment

If you want to switch from one environment (e.g., dev) to another (e.g., prod):

1. Reinitialize Terraform with the prod backend:

* `terraform init -reconfigure -backend-config=prod/backend.tf`

2. Plan using prod variables:

* `terraform plan -var-file=prod/prod.tfvars`

3. Apply the changes:

* `terraform apply -var-file=prod/prod.tfvars`

---

## Explanation

* `-reconfigure` → tells Terraform to reinitialize and switch to a different backend (prod state)
* `backend.tf` → points to the correct remote state (e.g., S3 for prod)
* `prod.tfvars` → contains values specific to the prod environment

---

## Key Idea

* Each environment (dev, prod, etc.) has:

  * Its own backend (separate state file)
  * Its own variable file

* This ensures environments are **isolated and managed independently**



pros:
====
no need to duplicate the code
consitency

cons:
====
should be very cautious change done in DEV may go to prod alos by mistake



# Terraform Workspaces

## What is a Workspace?

* A workspace is used to manage **multiple environments** (like dev, qa, prod) using the **same Terraform code**
* Each workspace has its **own separate state file**

---

## Terraform Workspace Command

* `terraform workspace` → shows all available workspace commands

Usage:

* `terraform [global options] workspace`

---

## Subcommands

* `terraform workspace new <name>`
  → Create a new workspace

* `terraform workspace list`
  → List all workspaces

* `terraform workspace select <name>`
  → Switch to a workspace

* `terraform workspace show`
  → Show current workspace

* `terraform workspace delete <name>`
  → Delete a workspace

---

## Key Idea

* Same code, different environments
* Each workspace = separate state
* Helps avoid duplicating Terraform code

# Terraform Workspace Usage

## Create a Workspace

* `terraform workspace new dev`
  → Creates a new workspace called **dev**

---

## Select a Workspace

* `terraform workspace select dev`
  → Switch to **dev environment**

* `terraform workspace select prod`
  → Switch to **prod environment**

---

## Current Workspace

* `terraform.workspace`
  → Returns the current workspace name (e.g., dev / prod)

---

## Using Workspace in Code

Example:

* `terraform.workspace == "dev" ? "t3.micro" : "t3.medium"`

---

## Using lookup Function

* `lookup(map, key)`
  → Returns value for the given key

* `lookup(map, key, default)`
  → Returns default value if key is not found

Examples:

* `lookup(instance_type_map, terraform.workspace)` → gets value for dev/prod
* `lookup(instance_type_map, "qa", "t3.micro")` → returns default if qa not present

---

## Key Idea

* Workspaces help switch environments easily
* `terraform.workspace` is used to apply environment-specific logic
