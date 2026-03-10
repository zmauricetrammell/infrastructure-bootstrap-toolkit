# Infrastructure Bootstrap Toolkit

reusable toolkit for turning a fresh Linux servers into an infrastructure nodes with basic hardening and configured services.

## Problem

Provisioning servers manually leads to inconsistent configuration, security drift, and slow deployments.

This project provides modular scripts to bootstrap infrastructure services quickly and consistently.

## Goals

- reproducible infrastructure setup
- modular configuration scripts
- security-first defaults
- minimal dependencies

## Project Structure

bootstrap/  
Scripts that define server roles.

modules/  
Reusable configuration modules.

configs/  
Baseline configuration templates.

docs/  
Architecture and deployment documentation.

## Example Use
```
sudo ./bootstrap/base-server.sh
```

## Planned Server Roles

- base infrastructure node
- bastion host
- logging server
- monitoring node
- tak server