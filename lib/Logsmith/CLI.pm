package Logsmith::CLI;

use strict;
use warnings;

# Responsible for command-line arguments, commands and options.

sub new {
    my ($class, %args) = @_;
    return bless \%args, $class;
}

1;

