package Logsmith::Analyzer;

use strict;
use warnings;

# Analyses normalised events for patterns, correlations and anomalies.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;

