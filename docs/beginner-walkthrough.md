# Beginner Walkthrough

This guide is for someone new to Terraform who wants to understand this repository before running any commands.

## Before You Type Anything

Look at these visual artifacts first:

![Repository overview](../screenshots/01-repository-overview.svg)

![Terraform workflow](../screenshots/02-terraform-workflow.svg)

![First run checklist](../screenshots/04-first-run-checklist.svg)

## What You Edit

There are only two files most beginners need to touch first:

- `terraform/terraform.tfvars`
- `terraform/vm-lifecycle.auto.tfvars`

Use `terraform/terraform.tfvars` for environment-wide settings such as:

- vCenter address
- username and password
- datacenter, cluster, and datastore
- default VM folder and DNS settings

Use `terraform/vm-lifecycle.auto.tfvars` for the machines you want Terraform to manage.

## Pick One Starting Point

Choose the deployment style that fits your environment:

- `template_deployments`: best when you already have a clean base template
- `ova_deployments`: best when a vendor gives you an appliance package
- `iso_deployments`: best when you want a fresh OS installation from ISO
- `managed_existing_vms`: best when the VM already exists and you want Terraform to manage future changes

## Your First Safe Workflow

1. Copy the example variable files.
2. Edit the two copied files with your own values.
3. Run `terraform init` once.
4. Run `terraform plan` and read the output carefully.
5. Run `terraform apply` only after the plan looks correct.
6. Open the VM console in vCenter for ISO installs.

## What To Expect After `terraform plan`

A beginner-friendly plan review means checking these things:

- the VM names are exactly what you want
- the source template, OVA, or ISO paths look correct
- the network names and folder names are correct
- existing VMs are not being replaced unexpectedly

## When To Use The ISO Guide

If you are building from an installer ISO, continue with:

- `docs/iso-installation-guide.md`

That guide explains how to prepare optional Kickstart or Autoinstall seed media and how it maps to the Terraform configuration.
