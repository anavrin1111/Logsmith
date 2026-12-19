package Logsmith::Timeline;

use strict;
use warnings;

# Orders events chronologically and reconstructs activity sequences.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;

