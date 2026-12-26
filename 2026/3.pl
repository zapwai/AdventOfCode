use v5.38;

sub is_alt_square($rot, $posx, $posy, $side, @M) {
    if ($M[$posx + $side][$posy + $rot] eq '#') {
	if ($M[$posx][$posy + $side - $rot] eq '#') {
	    if ($M[$posx + $side - $rot][$posy + $side] eq '#') {
		if ($M[$posx + $rot][$posy] eq '#') {
		    return 1;
		}
	    }
	}
    }
    return 0;
}

sub is_square($posx, $posy, $side, @M) {
    if ($M[$posx + $side][$posy] eq '#') {
	if ($M[$posx][$posy + $side] eq '#') {
	    if ($M[$posx + $side][$posy + $side] eq '#') {
		if ($M[$posx][$posy] eq '#') {
		    return 1;
		}
	    }
	}
    }
    return 0;
}

open my $fh, "<", "input.txt";
my @M;
while (<$fh>) {
    chomp $_;
    push @M, [split '', $_];
}

my $cnt = 0;
# check up to side = 140, moving position as we go
for my $side (1 .. 140) {
    for my $y (0 .. 140 - $side) {
	for my $x (0 .. 140 - $side) {
	    if ($side == 1) {
		$cnt++ if (is_square($x, $y, $side, @M));
	    } else {
		for my $rot (0 .. $side - 1) {
		    $cnt++ if (is_alt_square($rot, $x, $y, $side, @M));
		}
	    }
	}
    }
}
say $cnt;
