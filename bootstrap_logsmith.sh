#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${1:-$HOME/projects/logsmith}"

if [[ -e "$PROJECT_DIR" && ! -d "$PROJECT_DIR" ]]; then
    echo "Error: $PROJECT_DIR exists but is not a directory." >&2
    exit 1
fi

mkdir -p "$PROJECT_DIR"
cd "$PROJECT_DIR"

# Create the planned directory structure.
mkdir -p \
    bin \
    lib/Logsmith/Parser \
    t \
    examples \
    docs

# Create files only when they do not already exist. This makes the script
# safe to re-run without overwriting existing work.
create_file() {
    local path="$1"
    local content="$2"

    if [[ -e "$path" ]]; then
        echo "Keeping existing: $path"
    else
        printf '%s\n' "$content" > "$path"
        echo "Created: $path"
    fi
}

create_file "bin/logsmith" '#!/usr/bin/env perl

use strict;
use warnings;

use FindBin;
use lib "$FindBin::Bin/../lib";

# Load application components. Their responsibilities are implemented
# incrementally; this entry point will eventually orchestrate the workflow.
use Logsmith::CLI;
use Logsmith::Parser;
use Logsmith::Normalizer;
use Logsmith::Event;
use Logsmith::Analyzer;
use Logsmith::Timeline;
use Logsmith::Reporter;

exit main();

sub main {
    print "Logsmith - Log Intelligence Tool\n";
    print "=================================\n";
    print "Application scaffold loaded successfully.\n";
    print "The processing pipeline has not been implemented yet.\n";

    return 0;
}
'

create_file "lib/Logsmith/CLI.pm" 'package Logsmith::CLI;

use strict;
use warnings;

# Responsible for command-line arguments, commands and options.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;
'

create_file "lib/Logsmith/Parser.pm" 'package Logsmith::Parser;

use strict;
use warnings;

# Coordinates file ingestion and dispatches records to format-specific parsers.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;
'

create_file "lib/Logsmith/Normalizer.pm" 'package Logsmith::Normalizer;

use strict;
use warnings;

# Converts parser output into the common Logsmith::Event representation.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;
'

create_file "lib/Logsmith/Event.pm" 'package Logsmith::Event;

use strict;
use warnings;

# Represents one normalised event shared by all downstream components.

sub new {
    my ($class, %fields) = @_;
    return bless \%fields, $class;
}

1;
'

create_file "lib/Logsmith/Analyzer.pm" 'package Logsmith::Analyzer;

use strict;
use warnings;

# Analyses normalised events for patterns, correlations and anomalies.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;
'

create_file "lib/Logsmith/Timeline.pm" 'package Logsmith::Timeline;

use strict;
use warnings;

# Orders events chronologically and reconstructs activity sequences.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;
'

create_file "lib/Logsmith/Reporter.pm" 'package Logsmith::Reporter;

use strict;
use warnings;

# Formats investigation results for terminal, JSON, CSV and other outputs.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;
'

create_file "lib/Logsmith/Parser/Syslog.pm" 'package Logsmith::Parser::Syslog;

use strict;
use warnings;

# Parses syslog-formatted records.

1;
'

create_file "lib/Logsmith/Parser/LinuxAuth.pm" 'package Logsmith::Parser::LinuxAuth;

use strict;
use warnings;

# Parses Linux authentication log records.

1;
'

create_file "lib/Logsmith/Parser/Apache.pm" 'package Logsmith::Parser::Apache;

use strict;
use warnings;

# Parses Apache access/error log records.

1;
'

create_file "lib/Logsmith/Parser/Windows.pm" 'package Logsmith::Parser::Windows;

use strict;
use warnings;

# Parses Windows event exports or supported text representations.

1;
'

create_file "t/00-load.t" 'use strict;
use warnings;

use Test::More;

use_ok("Logsmith::CLI");
use_ok("Logsmith::Parser");
use_ok("Logsmith::Normalizer");
use_ok("Logsmith::Event");
use_ok("Logsmith::Analyzer");
use_ok("Logsmith::Timeline");
use_ok("Logsmith::Reporter");

done_testing();
'

create_file ".gitignore" '# Perl
*.bak
*.old
*.swp
*.swo
blib/
_build/
MYMETA.*

# Editor / operating system
.vscode/
.DS_Store
Thumbs.db
'

# Ensure the main executable can be run.
chmod +x bin/logsmith

echo
echo "Logsmith scaffold is ready at: $PROJECT_DIR"
echo
echo "Next checks:"
echo "  cd \"$PROJECT_DIR\""
echo "  perl -Ilib -c bin/logsmith"
echo "  prove -Ilib t"
echo "  ./bin/logsmith"
