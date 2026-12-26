use v5.38;

my $SIZE = 140;
open my $fh, "<", "input.txt";
my @M;
while (<$fh>) {
    chomp $_;
    push @M, [split '', $_];
}

sub val($r, $c) {
    return '0' if ($r < 0 || $r >= $SIZE);
    return '0' if ($c < 0 || $c >= $SIZE);
    return $M[$r][$c];
}

sub is_blocked($char) {
    return ($char eq "#" || $char eq "0");
}

# r is row, c is column, 0,0 is top left
# handles blocked cells
sub scan1($r, $c) {
    my $current = val($r,$c);
    return "#" if ($current eq "#");
    my $W = val($r, $c - 1);
    my $E = val($r, $c + 1);
    my $N = val($r - 1, $c);
    my $S = val($r + 1, $c);
    if (is_blocked($W) || $W eq "7" || $W eq "J" || $W eq "|") {
	if (is_blocked($E) || $E eq "|" || $E eq "F" || $E eq "L") {
	    return "|";
	} elsif (is_blocked($N) || $N eq "-" || $N eq "L" || $N eq "J") {
	    return "F";
	} elsif (is_blocked($S) || $S eq "-" || $S eq "F" || $S eq "7") {
	    return "L";
	}
	return ".";
    } elsif (is_blocked($E) || $E eq "|" || $E eq "F" || $E eq "L") {
	if (is_blocked($N) || $N eq "-" || $N eq "L" || $N eq "J") {
	    return "7";
	} elsif (is_blocked($S) || $S eq "-" || $S eq "F" || $S eq "7") {
	    return "J";
	}
	return ".";
    } elsif (is_blocked($N) || $N eq "-" || $N eq "L" || $N eq "J") {
	if (is_blocked($S) || $S eq "-" || $S eq "F" || $S eq "7") {
	    return "-";
	}
	return ".";
    } elsif (is_blocked($S) || $S eq "-" || $S eq "F" || $S eq "7") {
	return ".";
    }
    return ".";
}

# handles intake into cells
sub scan2($r, $c){
    my $current = val($r,$c);
    return "#" if ($current eq "#");
    my $W = val($r, $c - 1);
    my $E = val($r, $c + 1);
    my $N = val($r - 1, $c);
    my $S = val($r + 1, $c);
    if ($W eq "L" || $W eq "F" || $W eq "-") {
	if ($E eq "-" || $E eq "7" || $E eq "J") {
	    return "-";
	} elsif ($N eq "|" || $N eq "7" || $N eq "F") {
	    return "J";
	} elsif ($S eq "|" || $S eq "L" || $S eq "J") {
	    return "7";
	}
	return ".";
    } elsif ($E eq "-" || $E eq "7" || $E eq "J") {
	if ($N eq "|" || $N eq "7" || $N eq "F") {
	    return "L";
	} elsif ($S eq "|" || $S eq "L" || $S eq "J") {
	    return "F";
	}
	return ".";
    } elsif ($N eq "|" || $N eq "7" || $N eq "F") {
	if ($S eq "|" || $S eq "L" || $S eq "J") {
	    return "|";
	}
	return ".";
    } elsif ($S eq "|" || $S eq "L" || $S eq "J") {
	return ".";
    }
    return ".";
}


# say @$_ for @M;
# say "";
my @N = @M;

sub fill_blocks($n) {
    my $over = 0;
    my $cnt = 1;
    while ($cnt > 0) {
	$cnt = 0;
	for my $i (0 .. $SIZE - 1) {
	    for my $j (0 .. $SIZE - 1) {
		my $newval = scan1($i, $j);
		if ($newval ne $$n[$i][$j] && $newval ne "." && $newval ne "#") {
		    $$n[$i][$j] = $newval;
		    $cnt++;
		    $over++;
		}
	    }
	}
    }
    return $over;
}

sub fill_intakes($n) {
    my $over = 0;
    my $cnt = 1;
    while ($cnt > 0) {
	$cnt = 0;
	for my $i (0 .. $SIZE - 1) {
	    for my $j (0 .. $SIZE - 1) {
		my $newval = scan2($i, $j);
		if ($newval ne $$n[$i][$j] && $newval ne ".") {
		    $$n[$i][$j] = $newval;
		    $cnt++;
		    $over++;
		}
	    }
	}
    }
    return $over;
}

my $over = 1;
while ($over > 0) {
    $over = 0;
    $over += fill_blocks(\@N);
    $over += fill_intakes(\@N);
}
#say @$_ for @N;

# say scalar @{$M[0]};
# say $M[0][0];

# small example is 10 x 10
# real one is 140 x 140

sub posit($i, $j) {
    return 1000*$j + 1 + $i;
}

sub cost($n){
    my %base = ( "|", 2, "-", 3, "F", 5, "7", 7, "L", 11, "J", 13 );
    my $cost = 0;
    for my $i (0 .. $SIZE - 1) {
	for my $j (0 .. $SIZE - 1) {
	    my $char = $$n[$i][$j];
	    next if ($char eq "." || $char eq "#");
	    $cost += posit($i, $j) * $base{$char};
	}
    }
    return $cost;
}

say cost(\@N);

