# Logsmith – Project Context

**Project:** Logsmith  
**Language:** Perl  
**Platform:** Linux (WSL2 on Windows)  
**Development environment:** Visual Studio Code  
**Repository:** `~/projects/logsmith`  
**Status:** Initial scaffold created; CLI implementation is the next task

---

## 1. Project Overview

Logsmith is a Perl-based command-line log investigation and intelligence tool.

Its purpose is to ingest log data from multiple sources, identify recurring patterns, detect potentially unusual activity, reconstruct chronological event timelines, and produce useful investigation reports.

The project is being developed incrementally with AI assistance. Design decisions should be discussed before implementation, and the developer should understand the code rather than accept large opaque code-generation steps.

## 2. Project Goals

### Technical goals

- Build a functional, maintainable Perl application.
- Use a modular architecture with clear separation of responsibilities.
- Support multiple log formats.
- Convert source-specific records into a common event representation.
- Normalise timestamps and support chronological reconstruction.
- Identify patterns, authentication failures and potentially unusual activity.
- Export JSON, CSV and human-readable reports.
- Incorporate automated tests and quality controls from the beginning.

### Professional goals

- Build a polished public GitHub repository.
- Demonstrate practical log analysis and software engineering.
- Demonstrate thoughtful AI-assisted development.
- Use the project as a portfolio example and potential route to employment opportunities.
- Publish suitable technical development updates through a blog, LinkedIn and X.

## 3. Development Environment

| Component | Technology |
|---|---|
| Host operating system | Windows |
| Linux environment | WSL2 |
| Distribution | Ubuntu |
| Language | Perl |
| Editor | Visual Studio Code |
| Version control | Git |
| Repository hosting | GitHub |
| Project directory | `~/projects/logsmith` |

Perl is installed in the WSL2 Ubuntu environment. Development takes place in the Linux filesystem.

The Git repository has already been created and configured.

## 4. Current Project Structure

The initial directory structure and module skeletons have been created successfully.

```text
logsmith/
├── bin/
│   └── logsmith
├── lib/
│   └── Logsmith/
│       ├── CLI.pm
│       ├── Parser.pm
│       ├── Normalizer.pm
│       ├── Event.pm
│       ├── Analyzer.pm
│       ├── Timeline.pm
│       ├── Reporter.pm
│       └── Parser/
│           ├── Syslog.pm
│           ├── LinuxAuth.pm
│           ├── Apache.pm
│           └── Windows.pm
├── t/
│   └── 00-load.t
├── examples/
├── docs/
└── .gitignore
```

The README, CHANGELOG and LICENSE are planned repository files; confirm whether they have been created locally before editing them.

### Verification already completed

The bootstrap script ran successfully and created the scaffold. The user confirmed that setup succeeded.

The intended verification commands are:

```bash
cd ~/projects/logsmith
perl -Ilib -c bin/logsmith
prove -Ilib t
./bin/logsmith
```

The scaffold is not yet substantive application functionality.

## 5. Architecture

The main executable, `bin/logsmith`, will be a lightweight application entry point. It will coordinate the processing workflow while implementation details live in independent modules under `lib/Logsmith`.

The intended processing pipeline is:

```text
Command-line arguments
        |
        v
CLI.pm
        |
        v
Parser.pm
  |-- Parser/LinuxAuth.pm
  |-- Parser/Syslog.pm
  |-- Parser/Apache.pm
  `-- Parser/Windows.pm
        |
        v
Normalizer.pm
        |
        v
Event.pm
        |
        +-------------------+
        |                   |
        v                   v
    Analyzer.pm          Timeline.pm
        |                   |
        +---------+---------+
                  |
                  v
              Reporter.pm
                  |
                  v
        Investigation output
```

The exact orchestration and data flow may be refined as implementation proceeds.

### Module responsibilities

| Module | Responsibility |
|---|---|
| `CLI.pm` | Parse command-line arguments, commands and options; validate user input and provide configuration to the application. |
| `Parser.pm` | Ingest files and select/delegate to the appropriate format-specific parser. |
| `Parser/LinuxAuth.pm` | Parse Linux authentication logs. |
| `Parser/Syslog.pm` | Parse syslog records. |
| `Parser/Apache.pm` | Parse Apache access and error logs. |
| `Parser/Windows.pm` | Parse supported Windows event exports or text representations. |
| `Normalizer.pm` | Convert parser output into the common event representation and normalise timestamps. |
| `Event.pm` | Define and represent a normalised Logsmith event. |
| `Analyzer.pm` | Detect patterns, repeated events, correlations and potentially anomalous activity. |
| `Timeline.pm` | Sort events chronologically and reconstruct activity sequences. |
| `Reporter.pm` | Format and export findings, timelines and summaries. |

## 6. Main Executable

The initial `bin/logsmith` is a deliberately minimal executable scaffold.

It currently:

- Uses `strict` and `warnings`.
- Uses `FindBin` to add the project's `lib` directory to `@INC`.
- Loads the planned Logsmith modules.
- Calls `main()` and returns an exit status.
- Prints an initial startup message.

It does **not** yet parse arguments, read logs, normalise records, analyse events, build timelines or generate reports.

The executable is intended to remain an orchestrator rather than become a place where all application logic accumulates.

## 7. Common Event Representation

A common event representation is a central architectural requirement.

Different log formats will be parsed independently, then converted into a standard Logsmith event before being passed to downstream components. The Analyzer and Timeline should not need to understand every original log format.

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

This is an example, not a final schema.

`Event.pm` currently contains only a minimal constructor that blesses a hash reference. The schema, required fields, optional fields, validation and accessors have not yet been designed or implemented.

Consider retaining source-specific information in an optional metadata field so normalisation does not discard useful details.

## 8. CLI – Immediate Next Development Task

The next chat should focus on designing and implementing `Logsmith::CLI` and integrating it with `bin/logsmith`.

The CLI should initially support a simple and clear interface for specifying one or more input files and output preferences.

An illustrative future invocation might be:

```bash
./bin/logsmith --input examples/auth.log
```

Multiple input files may be supported using repeated options:

```bash
./bin/logsmith \
    --input examples/auth.log \
    --input examples/syslog.log \
    --format json \
    --output investigation.json
```

These are proposed examples, not implemented or final command-line contracts.

### Suggested initial CLI responsibilities

1. Parse command-line arguments.
2. Accept one or more input file paths.
3. Accept an output format, initially with a sensible default.
4. Accept an optional output destination.
5. Provide `--help` and preferably `--version`.
6. Validate basic option combinations and missing values.
7. Return a predictable configuration structure to the main application.
8. Keep argument parsing separate from log parsing and analysis.

### CLI design considerations to discuss before coding

- Whether to use `Getopt::Long` (a Perl core module).
- Exact option names and whether repeated `--input` options are supported.
- Whether to support positional input paths as well as `--input`.
- Default output format and default output destination.
- Help and version behaviour.
- Error messages and appropriate process exit codes.
- Whether the CLI module should print help/errors itself or return structured results for the executable to display.
- How to test valid arguments, invalid arguments and missing input files.

Do not implement the entire application pipeline as part of the CLI task. The immediate goal is a reliable CLI that can be tested independently and called cleanly from `bin/logsmith`.

## 9. Perl Practices and Dependencies

All Perl scripts and modules should use:

```perl
use strict;
use warnings;
```

Prefer core Perl modules initially and avoid unnecessary dependencies.

| Module | Purpose | Availability / status |
|---|---|---|
| `FindBin` | Locate executable and project paths | Core; used by main script |
| `Getopt::Long` | Parse command-line options | Core; intended for CLI |
| `File::Spec` | Portable path handling | Core; possible future use |
| `JSON::PP` | JSON encoding/decoding | Core; intended for reporting |
| `Time::Piece` | Basic timestamp handling | Core; possible future use |
| `Test::More` | Automated testing | Core; used by initial test |

Keep dependencies close to the modules that actually use them. For example, `Getopt::Long` belongs in `CLI.pm`, rather than being imported by the main executable if it does not use it directly.

## 10. Testing and Quality

The project has an initial test file:

```text
t/00-load.t
```

It checks that the core modules can be loaded.

Testing should expand incrementally:

- Unit tests for CLI option parsing and validation.
- Unit tests for each parser and normalisation behaviour.
- Event schema and validation tests.
- Analyzer and timeline tests.
- Reporter output tests.
- Integration tests for complete workflows.
- Fixtures containing representative log data.
- Regression tests for bugs.

Use Perl's `Test::More` initially. Run tests with:

```bash
prove -Ilib t
```

Use syntax checks where useful:

```bash
perl -Ilib -c bin/logsmith
```

## 11. AI-Assisted Development Methodology

Development should remain incremental and collaborative.

For each component:

1. Discuss its requirements and responsibility.
2. Agree on the interface and design before implementation.
3. Implement a small, understandable piece.
4. Explain important Perl syntax and design decisions.
5. Review the code and identify potential problems.
6. Add or update tests.
7. Run the tests and resolve failures.
8. Commit working changes to Git.
9. Update project documentation when decisions or progress materially change.

Do not generate the entire application in one prompt. The user wants to understand and retain ownership of the architecture and code.

Separate chats may be used for different components. This context document and the Git repository should provide continuity. The Git repository is the authoritative source of truth for the actual implementation.

## 12. Development Roadmap

| Stage | Objective | Status |
|---|---|---|
| 1 | Development environment setup | Completed |
| 2 | Initial project structure and module skeletons | Completed |
| 3 | CLI entry point and argument handling | Next |
| 4 | File ingestion and parser dispatch | Planned |
| 5 | Format-specific parsing | Planned |
| 6 | Common event representation | Skeleton only |
| 7 | Timestamp normalisation | Planned |
| 8 | Pattern detection and grouping | Planned |
| 9 | Timeline reconstruction | Planned |
| 10 | Reporting and exports | Planned |
| 11 | Testing and quality improvements | Ongoing throughout |
| 12 | Documentation and release preparation | Planned |

---

## 13. Instructions for the Next CLI Development Chat

Continue the Logsmith project from this context.

The immediate task is to design and implement the CLI module (`lib/Logsmith/CLI.pm`) and connect it to the existing main executable (`bin/logsmith`).

Start by reviewing the current skeleton and agreeing on the CLI interface. Explain the design choices and Perl implementation as we go. Keep the work focused on CLI behaviour; do not jump ahead and implement parsing, normalisation, analysis or reporting.

Preserve the modular architecture, use `strict` and `warnings`, write tests with `Test::More`, and make changes incrementally.

**Project principle:** Build Logsmith incrementally, prioritising sound engineering, understandable implementation, modularity, testing and maintainability over rapid code generation.
