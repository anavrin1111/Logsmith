# Logsmith – Project Context

**Project:** Logsmith  
**Language:** Perl  
**Platform:** Linux (WSL2 on Windows)  
**Development environment:** Visual Studio Code  
**Status:** Initial development / architecture phase

---

## 1. Project Overview

Logsmith is a Perl-based command-line log investigation and intelligence tool.

Its purpose is to ingest log data from multiple sources, identify recurring patterns, detect unusual activity and reconstruct chronological event timelines.

The project aims to provide a practical tool for investigating log data, identifying potentially significant events and producing useful reports.

Logsmith will be developed incrementally, using AI-assisted software engineering alongside conventional development practices.

## 2. Core Objectives

The application should eventually support:

- Analysing logs from multiple sources.
- Detecting and grouping recurring patterns.
- Normalising timestamps across different log formats and time zones.
- Reconstructing chronological event timelines.
- Identifying unusual events and authentication failures.
- Exporting investigation results in JSON, CSV and human-readable formats.

## 3. Project Goals

Logsmith has two main purposes.

### Technical goals

- Build a functional and maintainable Perl application.
- Demonstrate modular software architecture.
- Demonstrate practical log analysis and data processing.
- Implement automated testing and quality controls.
- Produce useful, structured investigation reports.

### Professional goals

- Establish a polished public GitHub repository.
- Demonstrate AI-assisted software engineering.
- Create a portfolio project that can attract potential employment opportunities.
- Publish technical development articles and project updates through a blog, LinkedIn and X.

## 4. Technology and Development Environment

Current environment:

| Component | Technology |
|---|---|
| Operating system | Windows |
| Linux environment | WSL2 |
| Linux distribution | Ubuntu (assumed; confirm if necessary) |
| Programming language | Perl |
| Editor / IDE | Visual Studio Code |
| Version control | Git |
| Repository hosting | GitHub |

Perl is installed through the Ubuntu package manager.

```bash
sudo apt update
sudo apt install perl
```

Development takes place within the WSL2 Linux filesystem rather than the Windows-mounted filesystem.

The project is located under:

```text
~/projects/logsmith
```

## 5. Application Architecture

Logsmith will use a modular architecture.

A single main executable will act as the application entry point, coordinating functionality implemented in separate Perl modules.

Proposed structure:

```text
logsmith/
├── bin/
│   └── logsmith
├── lib/
│   └── Logsmith/
│       ├── CLI.pm
│       ├── Parser.pm
│       ├── Normalizer.pm
│       ├── Analyzer.pm
│       ├── Timeline.pm
│       └── Reporter.pm
├── t/
├── examples/
├── docs/
│   └── PROJECT_CONTEXT.md
├── README.md
├── CHANGELOG.md
├── LICENSE
└── .gitignore
```

This is the proposed target structure, not a representation of already implemented functionality.

### Module responsibilities

**CLI.pm**
- Process command-line arguments.
- Handle commands and options.
- Coordinate application execution.

**Parser.pm**
- Read supported log files.
- Interpret different log formats.
- Extract relevant event information.

**Normalizer.pm**
- Standardise timestamps.
- Convert parsed records into a common event representation.
- Handle differences between log sources.

**Analyzer.pm**
- Identify recurring patterns.
- Group related events.
- Detect authentication failures and unusual activity.

**Timeline.pm**
- Arrange events chronologically.
- Reconstruct sequences of activity.
- Support investigation of related events across multiple sources.

**Reporter.pm**
- Generate human-readable reports.
- Export results in JSON and CSV.
- Provide structured investigation summaries.

### Architectural principles

1. Keep the main executable relatively lightweight.
2. Implement functionality in independent modules.
3. Separate responsibilities between modules.
4. Avoid unnecessary dependencies between components.
5. Use a common event representation throughout the application.
6. Make modules independently testable.
7. Design for future expansion to additional log formats and analysis capabilities.

## 6. Common Event Representation

An important architectural requirement is to establish a standard internal representation for events.

Different log sources will have different formats. Logsmith should convert these into a common structure before passing them to the analysis and timeline components.

Illustrative event:

```json
{
  "timestamp": "2026-12-16T14:32:10Z",
  "source": "linux_auth",
  "event_type": "authentication_failure",
  "severity": "warning",
  "host": "server01",
  "message": "Failed password for user",
  "user": "administrator",
  "source_ip": "192.168.1.50"
}
```

This is an initial conceptual example, not the final event schema.

The objective is to ensure that downstream components do not need to understand the original format of every log source.

## 7. Development Roadmap

Development will proceed incrementally.

| Stage | Objective | Status |
|---|---|---|
| 1 | Development environment setup | In progress |
| 2 | Initial project structure | Planned |
| 3 | CLI entry point | Planned |
| 4 | File ingestion and parsing | Planned |
| 5 | Common event representation | Planned |
| 6 | Timestamp normalisation | Planned |
| 7 | Pattern detection and grouping | Planned |
| 8 | Timeline reconstruction | Planned |
| 9 | Reporting and exports | Planned |
| 10 | Testing and quality improvements | Planned |
| 11 | Documentation and release preparation | Planned |

The roadmap is flexible and can be adjusted as architectural decisions are made.

## 8. Testing and Quality

Automated testing will be incorporated from the early stages.

The initial testing approach will use Perl's testing ecosystem, including:

- Test::More
- Unit tests for individual modules.
- Integration tests for application workflows.
- Test fixtures containing representative log data.
- Regression tests for previously identified bugs.

Code should use:

```perl
use strict;
use warnings;
```

These should be standard in Perl scripts and modules.

## 9. AI-Assisted Development Methodology

Logsmith will be developed collaboratively using AI assistance.

The objective is not to generate an entire application in one go.

Instead, development will follow an iterative engineering workflow:

1. Discuss and establish requirements.
2. Agree on the design before implementation.
3. Implement individual components.
4. Review the generated code and understand its operation.
5. Test functionality.
6. Identify and resolve problems.
7. Commit working changes to Git.
8. Update documentation and project context.

AI assistance should support engineering decisions, code implementation, debugging, testing and documentation.

The developer should retain an understanding of the architecture and implementation rather than relying on opaque, AI-generated code.

## 10. Project Management and Documentation

The Git repository is the authoritative source of truth for the project.

ChatGPT conversations are used for discussion, planning, implementation assistance and technical guidance.

Important architectural decisions and development progress should be recorded in repository documentation.

Recommended documentation:

- `PROJECT_CONTEXT.md` – Overall project context and architecture.
- `README.md` – Public-facing project introduction and usage.
- `CHANGELOG.md` – Development history and significant changes.

Separate ChatGPT conversations may be used for different development areas, with this document providing continuity.

## 11. Current Development Position

At the time of writing:

- Git has been configured.
- The GitHub repository has been created.
- Visual Studio Code is being used as the development environment.
- Perl installation and initial testing have been addressed.
- The modular application architecture has been agreed conceptually.
- No substantive Logsmith functionality has been implemented yet.

The immediate next objective is to establish the initial project directory structure and implement the main CLI entry point.

---

**Project principle:**

Build Logsmith incrementally, prioritising sound engineering, understandable implementation, modularity, testing and maintainability over rapid code generation.