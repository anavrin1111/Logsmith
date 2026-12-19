
package Logsmith::CLI;

use strict;
use warnings;

use Getopt::Long qw(GetOptionsFromArray);
use Logsmith::Colours qw(:all);

our $VERSION = '0.1.0';

sub parse_args {
    my ($class, $argv) = @_;

    my @args = @{ $argv // [] };

    my @input_files;
    my $format = 'text';
    my $output;
    my $help = 0;
    my $version = 0;

    my $success = GetOptionsFromArray(
        \@args,
        'input|i=s@'   => \@input_files,
        'format|f=s'   => \$format,
        'output|o=s'   => \$output,
        'help|h'       => \$help,
        'version|v'    => \$version,
    );

    return {
        success => 0,
        error   => 'Invalid command-line arguments',
    } unless $success;

    return {
        success => 0,
        error   => 'Unexpected positional arguments: '
                   . join(' ', @args),
    } if @args;

    return {
        success => 1,
        help    => 1,
    } if $help;

    return {
        success => 1,
        version => 1,
    } if $version;

    return {
        success => 0,
        error   => 'At least one input file is required',
    } unless @input_files;

    my %valid_formats = map { $_ => 1 }
        qw(text json csv);

    return {
        success => 0,
        error   => "Unsupported output format: $format",
    } unless $valid_formats{$format};

    return {
        success => 1,
        config  => {
            input  => \@input_files,
            format => $format,
            output => $output,
        },
    };
}

sub print_help {
    print CYAN, BOLD,
        "\nLogsmith - Log Intelligence & Investigation\n",
        RESET;

    print "\nUsage: logsmith [OPTIONS]\n\n";

    print BOLD, "Options:\n", RESET;

    print "  -i, --input FILE       Input log file (repeatable)\n";
    print "  -f, --format FORMAT    Output format (text, json, csv)\n";
    print "  -o, --output FILE      Output destination\n";
    print "  -h, --help             Display help\n";
    print "  -v, --version          Display version\n";

    print "\nExamples:\n";
    print "  logsmith --input auth.log\n";
    print "  logsmith -i auth.log -i syslog.log --format json\n";
}

sub print_version {
    print "Logsmith version $VERSION\n";
}

sub print_error {
    my ($message) = @_;

    print STDERR RED, BOLD, "[ERROR] ", RESET;
    print STDERR "$message\n";
}

1;
