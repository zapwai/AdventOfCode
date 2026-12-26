use v5.38;

sub invalid($index_value, $lvl, $href) {
    my %h = %$href;
    my @invalid = @{$h{$lvl}};
    # print "$index_value -> ";
#    say "@invalid";
    
    # Bad ranges begin on an even index and end on the next index
    for my $i (0 .. $#invalid) {
	if ($invalid[$i] >= $index_value) {
	    if ($i % 2 == 0) {
		return 0;
	    } else {
		return 1;
	    }
	}
    }
    return (@invalid % 2 != 0);
}

sub invalid_range($on, $off) {
    my @do = @$on;
    my @dont = @$off;
    my @bad_range; push @bad_range, $dont[0];
    my $outflag = 1;
    my $flag = 0;
    do {
	for my $entry (@do) {
	    if ($flag == 1) {
		$outflag = 0;
		last;
	    }
	    next unless $entry > $bad_range[$#bad_range];
	    push @bad_range, $entry;
	    $flag = 1;
	    last;
	}

	for my $entry (@dont) {
	    if ($flag == 0) {
		$outflag = 0;
		last;
	    }
	    next unless $entry > $bad_range[$#bad_range];
	    push @bad_range, $entry;
	    $flag = 0;
	    last;
	}
	
    } while ($outflag);
    return \@bad_range;
}

open my $fh, "<", "input";
my @lines = <$fh>;
chomp @lines;

my %invalid;
my $lvl = 0;

for (@lines) {
    my $curr_ind = 0;
    my $ind = 0;
    my @doind;
    do {
	$curr_ind = index($_, "do()", $ind);
	push @doind, $curr_ind unless $curr_ind == -1;
	$ind = $curr_ind + 1;
    } while ($curr_ind != -1);
    
    $ind = 0;
    my @dontind;
    do {
	$curr_ind = index($_, "don't()", $ind);
	push @dontind, $curr_ind unless $curr_ind == -1;
	$ind = $curr_ind + 1;
    } while ($curr_ind != -1);
    $invalid{$lvl++} = invalid_range(\@doind, \@dontind);
}


my (%m, %n, %index);


for my $i (0 .. $#lines) {
    my (@m, @n);
    my @index;
    my $l = $lines[$i];
    do {
	if ($l =~ m/mul\((\d+),(\d+)\)/) {
	    push @m, $1;
	    push @n, $2;
	    push @index, index $l, "mul($1,$2)";
	    my $replace = "mul(" . '.' x length $1;
	    $replace .= ',' . '.' x length $2;
	    $replace .= ")";
#	    say $replace." $1 $2 ";
	    $l =~ s/mul\($1,$2\)/$replace/;
	     #say "-" x 5;
	    say $l;
	    #say "-" x 10;
	}
	say $l;
    } while ($l =~ m/mul\(\d+,\d+\)/);
    $m{$i} = \@m;
    $n{$i} = \@n;
    $index{$i} = \@index;
}

my $sum = 0;
for my $i (0 .. $#lines) {
    for my $j (0 .. $#{$m{$i}}) {
	$sum += ${$m{$i}}[$j]*${$n{$i}}[$j] unless invalid(${$index{$i}}[$j], $i, \%invalid);
    }
}

say $sum;

#  ans for part 1, and is too high for part 2
# part 2:  is too low.
#  is way too low

#  too low

#  maybe... nope.
# Not sure why it's wrong now.
