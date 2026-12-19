package Logsmith::Normalizer;

use strict;
use warnings;

# Converts parser output into the common Logsmith::Event representation.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;

