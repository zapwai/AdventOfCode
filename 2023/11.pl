use v5.30;
use warnings;
use strict;
open my $fh, "<", "input11";
#open my $fh, "<", "ex11";
my @line = <$fh>;
close $fh;
chomp @line;
my @B = map { [] } @line;
my $blank_rows;
for my $i (0 .. $#line) {
    my @ch = split "", $line[$i];
    push @B, \@ch;
    my @newline = @ch;
    if ($line[$i] !~ /#/) {
	push @B, \@newline;  # WOOOOOW. careful with those references.
	$blank_rows++;
    }
}
my $rowlength = scalar @{$B[0]};
my $collength = $rowlength + $blank_rows;

my @col_ind;
col: for my $j (0 .. $rowlength - 1 ) {
    for my $i (0 .. $collength - 1) {
	if (${$B[$i]}[$j] ne ".") {
	    next col;
	}
    }
    push @col_ind, $j;
}

# Pre expansion
# for my $k (0 .. $collength - 1) {
#     say @{$B[$k]};
# }

# splice at j and make a new array.
my $cnt = 0;
for my $j (@col_ind) {
    for my $k (0 .. $collength - 1) {
	my @a = @{$B[$k]}[0 .. $j+$cnt - 1];
	my @b = @{$B[$k]}[$j+$cnt .. $#{$B[$k]}];
	@{$B[$k]} = (@a, ".", @b);
    }
    $cnt++;
}
$rowlength += $cnt;
# Testing post expansion
# for my $k (0 .. $collength - 1) {
#     say @{$B[$k]};
# }

sub dist {
    my ($i, $j, $x, $y) = @_;
    my ($dx, $dy) = (abs($i - $x),abs($j - $y));
    return $dx + $dy;
}

my (@X,@Y);
loadup();
sub loadup {
    for my $i (0 .. $collength - 1) {
	for my $j (0 .. $rowlength - 1) { 	
	    if (${$B[$i]}[$j] eq "#") {
		push @X, $i;
		push @Y, $j;
	    }
	}
    }
}
my $sum = 0;
foreach my $i (0 .. $#X) {
    for my $j ($i + 1 .. $#X) {
	$sum += dist($X[$i],$Y[$i],$X[$j],$Y[$j]);
    }
}
say $sum;

