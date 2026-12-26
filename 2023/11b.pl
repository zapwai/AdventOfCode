use v5.30;
use List::Util qw( min max );
open my $fh, "<", "input11";
#open my $fh, "<", "ex11";
my @line = <$fh>;
close $fh;
chomp @line;
my @B = map { [split "", $_] } @line;
my $rowlength = scalar @{$B[0]};
my $collength = scalar @line;
# Locations of gaps in rows or cols
my @col_ind;
my @row_ind;
col: for my $j (0 .. $rowlength - 1 ) {
    for my $i (0 .. $collength - 1) {
	if ($B[$i][$j] ne ".") {
	    next col;
	}
    }
    push @col_ind, $j;
}
row: for my $i (0 .. $collength - 1) {
    for my $j (0 .. $rowlength - 1 ) {
	if ($B[$i][$j] ne ".") {
	    next row;
	}
    }
    push @row_ind, $i;
}

# Rewrite! If you cross an index, you add N-1
#  (So for a million add 999999, for 10 add 9.)
sub dist {
    my ($i, $j, $x, $y) = @_;
    my $N = 1000000;
    my ($dx, $dy) = (abs($i - $x),abs($j - $y));
    return $dx + $dy + ($N - 1)*gap($i,$j,$x,$y);
}

# Return # of gaps between the given two points. (Using the col/row lists)
sub gap {
    my ($i, $j, $x, $y) = @_;
    my $gap = 0;
    my $min = min($i, $x);
    my $Min = min($j, $y);
    my $max = max($i, $x);
    my $Max = max($j, $y);
    for my $r (@row_ind) {
	last if ($r > $max);
	next if ($r < $min);
	$gap++;
    }
    for my $r (@col_ind) {
	last if ($r > $Max);
	next if ($r < $Min);
	$gap++;
    }    
    return $gap;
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
