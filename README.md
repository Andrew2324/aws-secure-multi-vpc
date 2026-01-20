# aws-secure-multi-vpc
**Secure Multi-VPC AWS Architecture (Hub-and-Spoke with Transit Gateway) — Terraform**

This repo demonstrates a secure, scalable **multi-VPC network** design in AWS using **Terraform modules**. The goal is to model what real organizations do in production: isolate workloads into multiple VPCs, centralize connectivity, and control traffic paths for security and operations.

## What this project teaches
In production, teams split workloads across multiple VPCs to:
- **Isolate blast radius** (dev/prod, app tiers, business units, regulated workloads)
- **Centralize connectivity** through a hub (Transit Gateway) instead of ad-hoc peering
- **Control routing** (who can talk to who, and through what inspection/egress points)
- **Standardize** networking with reusable Terraform modules (repeatable deployments)

If you can explain this repo clearly, you can answer a *lot* of Cloud Engineer interview questions.

---

## High-level architecture
Typical secure multi-VPC pattern:

- **Transit Gateway (TGW)** = central router for VPC-to-VPC connectivity  
- **Spoke VPCs** = application/workload VPCs (private subnets by default)
- (Optional in secure designs) **Shared Services VPC** = AD/DNS/tools, etc.
- (Optional in secure designs) **Inspection/Egress VPC** = centralized outbound + inspection

**Core idea:** spokes do not “mesh” with each other directly. They attach to TGW, and routing controls what’s allowed.

---

## Repo layout
- `modules/` – reusable Terraform modules (VPC, subnets, TGW attachments, routing, etc.)
- `envs/lab/` – an example environment that composes the modules into a working build
- `RUNBOOK.md` – operational steps (deploy, validate, destroy)
- `TROUBLESHOOTING.md` – common failure modes + how to fix them

> If you’re studying: start in `envs/lab/`, then jump into `modules/` as soon as you see a resource you want to understand.

---

## Prerequisites
- AWS Account with permissions to create VPC, subnets, route tables, TGW, attachments
- Terraform installed
- AWS CLI configured (`aws sts get-caller-identity` should work)

Recommended:
- A dedicated sandbox AWS account for labs
- Set a small budget alarm to avoid surprises

---

## Validation (how you know it works)

After apply, confirm:

1) Network primitives exist

VPCs + subnets created as expected (public/private depending on design)

TGW created (or referenced) and VPC attachments present

2) Route tables are correct

Spoke VPC route tables point other VPC CIDRs to the TGW

Return routing exists (routing is bi-directional)

3) Connectivity tests

From an instance in Spoke A to Spoke B:

Ping / curl depending on security group rules

If it fails, check routes first, then SG/NACL, then TGW route tables

---

## Security design notes (what makes it “secure”)

This project is intended to reflect secure defaults:

Private subnets for workloads (no direct inbound from internet)

Centralized routing via TGW (visibility + control)

Least privilege traffic (SGs only allow what’s necessary)

Predictable segmentation (you can add “dev/prod” spokes without redesign)

In real enterprise builds, you’d also see centralized egress, inspection (Network Firewall), flow logs, and/or GWLB-based inspection. This repo is a strong foundation for those enhancements.

---

## How to deploy
From the lab environment folder:

```bash
cd envs/lab
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

---

To tear down:

terraform destroy
