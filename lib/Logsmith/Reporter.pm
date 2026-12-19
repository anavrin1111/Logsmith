package Logsmith::Reporter;

use strict;
use warnings;

# Formats investigation results for terminal, JSON, CSV and other outputs.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;

