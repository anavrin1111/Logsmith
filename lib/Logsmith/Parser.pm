package Logsmith::Parser;

use strict;
use warnings;

# Coordinates file ingestion and dispatches records to format-specific parsers.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;

