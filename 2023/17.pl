use v5.30; use warnings;
my $no = substr $0, 0, 2;
my $input_file = ($ARGV[0]) ? "input$no" : "ex$no";
open my $fh, "<", $input_file;
my @line = <$fh>; close $fh; chomp @line;
my @A; push @A, [split "", $_] for (@line);
my $w = @{$A[0]}; my $h = @A;
use experimental 'signatures';
#use experimental 'switch';
#say foreach @line;

# Both hashes keyed to positions
my %cost;
my %path;

for my $i (0 .. $h - 1) {
    for my $j (0 .. $w - 1) {    
	me($i, $j);
    }
}

sub me ($i, $j) {
    
}
