use v5.30;
use warnings;
use strict;
open my $fh, "<", "input12";
#open my $fh, "<", "ex12";
my @line = <$fh>;
close $fh;
chomp @line;
