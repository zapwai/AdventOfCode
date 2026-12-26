use v5.30;
open my $fh, "<", "input7";
#open my $fh, "<", "ex7";
my @line = <$fh>;
chomp @line;

my (@rank, @hand, @bid);
($hand[$_], $bid[$_]) = split(" ", $line[$_]) for (0 .. $#line);
#my @R = ('2', '3', '4', '5', '6', '7', '8', '9', 'T', 'J', 'Q', 'K', 'A');
my @R = ('J', '2', '3', '4', '5', '6', '7', '8', '9', 'T', 'Q', 'K', 'A');
my @type = ("11111", "1112", "122", "113", "23", "14", "5");
# queue for hands of same type.
my %q;
# indices for the queue.
my %i;

for my $i (0 .. $#hand ) {
    my %hand;
    my @c = split "", $hand[$i];
    $hand{$_}++ for (@c);
    my $freq = join "", sort values %hand;
    my $lvl = ind($freq, \@type);
    if ($hand[$i] =~ /J/) {
	$lvl = proc_J(\%hand, $lvl);
    }
    push @{$q{$lvl}}, $hand[$i];
    push @{$i{$lvl}}, $i;
}

# start filling rank array with the ranked value of the corresponding hand.
my $rank = 1;
for (0 .. $#type) {
    next unless ($q{$_});
    my $qsize = scalar @{$q{$_}};
    if ($qsize == 1) {
	$rank[${$i{$_}}[0]] = $rank; $rank++;
    } elsif ($qsize > 1) {
	rank_battle($_, $rank, $qsize); $rank = $rank + $qsize;
    }
}

#say "@{$q{6}}";

printout();

sub proc_J {
    my $ref = shift;
    my $lvl = shift;
    my $numJ = $$ref{"J"};
    if ( $numJ > 3 ) {
	return 6;
    } elsif ( $numJ == 3 ) {	# JJJ23, JJJ22 [113, 23]
	if ($lvl == 3) {
	    $lvl = 5;
	} elsif ($lvl == 4) {
	    $lvl = 6;
	}
    }
    elsif ( $numJ == 2 ) {	# JJ234, JJ224, JJ222 [1112, 122, 23]
	if ($lvl == 1) {
	    $lvl = 3;
	} elsif ($lvl == 2) {
	    $lvl = 5;
	} elsif ($lvl == 4) {
	    $lvl = 6;
	}
    } else {			# J2345, J2234, J2233, J2223, J2222
	if ($lvl == 0) {
	    $lvl = 1;
	} elsif ($lvl == 1) {
	    $lvl = 3;
	} elsif ($lvl == 2) {
	    $lvl = 4;
	} elsif ($lvl == 3) {
	    $lvl = 5;
	} elsif ($lvl == 5) {
	    $lvl = 6;
	}		    
    }
    return $lvl;
}
    
sub printout {
    say "Sum of ";
    my $sum;
    foreach my $i (0 .. $#rank) {
	print "rank[$i] = $rank[$i]: $hand[$i] & $bid[$i] -> ";
	my $val = $rank[$i] * $bid[$i];
	$sum += $val;
	say $val;
    }
    say "is $sum";  
}
# Sort the queue hash using the function below, and assign ranks using the index hash.
sub rank_battle {
    my $lvl = shift;
    my $rank = shift;
    my $qsize = shift;

    # sort this list... weakest first
    my @hands = @{$q{$lvl}};
    my @ind = @{$i{$lvl}};
    # say "-" x 20;
    # say "@hands";
    # say "@ind";
    my $cnt;
    do {
	$cnt = 0;
	for (0 .. $#hands - 1) {
	    if (is_first_stronger($hands[$_], $hands[$_ + 1])) {
		swap($_, \@hands);
		swap($_, \@ind);
		$cnt++;
	    }
	}
    } while ($cnt);
    # say "@hands";
    # say "@ind";    
    # say "-" x 20;
    # assign the lower rank to the lesser hand. Add one each and assign to the others.
    for (0 .. $qsize - 1) {
	$rank[$ind[$_]] = $rank;
	$rank++;
    }
}

sub swap {
    my $index = shift;
    my $ref = shift;
    my $val = $$ref[$index];
    $$ref[$index] = $$ref[$index + 1];
    $$ref[$index + 1] = $val;
}

# return true if first hand is stronger than second
sub is_first_stronger {
    my ($s1, $s2) = @_;
    my @s1 = split "", $s1;
    my @s2 = split "", $s2;
    for (0 .. $#s2) {
	if (ind($s1[$_], \@R) > ind($s2[$_], \@R)) {
	    return 1;
	} elsif (ind($s1[$_], \@R) < ind($s2[$_], \@R)) {
	    return 0
	}
    }
}

sub ind {
    my ($val, $aref) = @_;
    my @A = @$aref;
    for (0 .. $#A) {
	if ($val eq $A[$_]) {
	    return $_;
	}
    }
}


# I forgot about full houses! K, added them...
# It appears like it's not fully sorting things?
# lol, you never incremented the cnt variable in the sort loop.
# too low, sadly.
#  second guess, correct!
# For part two, our ranking array R changes.
# We could tweak it when the hand gets assigned to the queue.
# Count # of J's contained, then bump up the level of the hand.
# part two:  (too low)

# Not sure what's wrong.
#my @line = ("32T3K 765", "T55J5 684","KK677 28","KTJJT 220","QQQJA 483");

# YES.
# I somehow missed J = 3, lol
