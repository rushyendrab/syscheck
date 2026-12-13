# syscheck
Shows disk, memory and uptime, and warns when the disk is 80% full or more.

## Usage

    bash syscheck.sh

To set your own warning limit (default 80):

    bash syscheck.sh 90


## Dashboard

[![check](https://github.com/rushyendrab/syscheck/actions/workflows/check.yml/badge.svg?branch=main)](https://github.com/rushyendrab/syscheck/actions)
[![release](https://img.shields.io/github/v/release/rushyendrab/syscheck)](https://github.com/rushyendrab/syscheck/releases)
[![downloads](https://img.shields.io/github/downloads/rushyendrab/syscheck/total)](https://github.com/rushyendrab/syscheck/releases)
[![issues](https://img.shields.io/github/issues/rushyendrab/syscheck)](https://github.com/rushyendrab/syscheck/issues)

[Deployment history](https://github.com/rushyendrab/syscheck/deployments)

## Release pipeline

```mermaid
flowchart LR
  A[test] --> B[pre-prod] --> C{approval} --> D[prod release]
```

## Quick install

```bash
curl -fsSLO https://github.com/rushyendrab/syscheck/releases/latest/download/syscheck.sh
bash syscheck.sh
```
