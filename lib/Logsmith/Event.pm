package Logsmith::Event;

use strict;
use warnings;

# Represents one normalised event shared by all downstream components.

sub new {
    my ($class, %fields) = @_;
    return bless \%fields, $class;
}

1;

