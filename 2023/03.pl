use v5.30;
my @loc;
my @gear_loc;
find_locs();
my $sum = 0;
# proc_input();
# say "Sum: $sum";
#say "\nGear Locations: @gear_loc \n";
my $sum2 = 0;
my @A;
load_A();
proc2();
say "Sum of gear ratios: $sum2";

# Return the contiguous number given the location of any of its digits.
sub num_at {
    my ($i, $j) = @_;
    my $val = val($i, $j);
    return if ( $val =~ /\D/ );
    my ($prenum, $postnum, $number);
    # Construct string (prenum) of digits that come before the given location.
    my ($h, $endflag) = (0,0);
    do {
	$h++;
	my $char = val($i, $j-$h);
	if ($char =~ /\d/) {
	    $prenum = $char . $prenum;
	} else {
	    $endflag = 1;
	}
    } while ($endflag == 0);
    ($h,$endflag) = (0,0);
    do {
	$h++;
	my $char = val($i, $j+$h);
	if ($char =~ /\d/) {
	    $postnum = $postnum . $char;
	} else {
	    $endflag = 1;
	}
    } while ($endflag == 0);    
    $number = $prenum . $val . $postnum;
    return $number; 
}
# For each gear, produce a list of the numbers which neighbor it.
sub proc2{
    for my $loc (@gear_loc) {
	my %h;
	# Find any neighboring digits.
	my ($i, $j) = split(",",$loc);
	for my $x (-1, 0, 1) {
	    for my $y (-1, 0, 1) {
		next if ( ($x == 0) && ($y == 0) );
		next if ( (($i + $x) < 0) || (($i + $x) > 139) );
		next if ( (($j + $y) < 0) || (($j + $y) > 139) );
		my $value = val($i+$x,$j+$y);
		if ($value =~ /\d/) {
		    $h{num_at($i+$x,$j+$y)}++;
		}
	    }
	}
	my @nums = keys %h;
	say "@nums";
	next if ($#nums == 0);
	my $gear_ratio = 1;
	$gear_ratio *= $_ foreach (@nums);
	say "$i, $j : $gear_ratio";
	$sum2 += $gear_ratio;
    }
}

sub val {
    my ($i, $j) = @_;
    return ${$A[$i]}[$j];
}

sub load_A {
    open (my $fh, "<", "input");
    my $line_num = 0;
    while (my $line = <$fh>) {
	chomp $line;
	my @c = split("", $line);
	push @A, \@c;
    }
    close $fh;
}

# For each line, add the number if it neighbors a location.
sub proc_input {
    open (my $fh, "<", "input");
    my $line_num = 0;
    while (my $line = <$fh>) {
	chomp $line;
	my @c = split("", $line);
	my $buffer = 0;
	my $num;
	my $valid_num = 0; # flag if current number neighbors a symbol.
	for my $i (0 .. $#c) {
	    if ($buffer > 0) {	# middle of a digit
		$valid_num = 1 if is_neighbor($line_num, $i);
		# Process the valid number before we leave it.
		if ($buffer == 1) {
		    if ($valid_num) {
			#			say $num ;
			$sum += $num;
		    }
		}
		$buffer--;
	    } elsif ($c[$i] =~ /\d/) { # first char of digit encountered.
		$num = get_num($i, $line);
		$valid_num = 1 if is_neighbor($line_num, $i);
		$buffer = (length $num) - 1;
		if (($buffer == 0) && ($valid_num)) { # for valid single digits.
		    #		    say $num;
		    $sum += $num;
		}
	    } else {
		$valid_num = 0;
	    }
	}
	$line_num++;
    }
    close $fh;
}

# Return the number beginning at given location.
sub get_num {
    my ($i, $line) = @_;
    my $str = substr $line, $i;
    $str =~ /(\d+)/;
    return $1;
}

# Return 1 if given location [(0,0) to (139, 139)] is adjacent to a symbol.
sub is_neighbor {
    my ($i, $j) = @_;		# line number, then column
    for my $x (-1, 0, 1) {
	for my $y (-1, 0, 1) {
	    next if ( ($x == 0) && ($y == 0) );
	    next if ( (($i + $x) < 0) || (($i + $x) > 139) );
	    next if ( (($j + $y) < 0) || (($j + $y) > 139) );	    
	    my $str = ($i + $x) . "," . ($j + $y);
	    foreach my $loc (@loc) {
		return 1 if ($loc eq $str);
	    }
	}
    }
    0
}

# Find location of all symbols. (Non period, non digit.)
sub find_locs {
    my $j = 0;
    open (my $fh, "<", "input");
    while (my $line = <$fh>) {
	chomp $line;
	my @c = split("", $line);
	for my $i (0 .. $#c) {
	    push @loc, "$j,$i" if (($c[$i] ne '.') and ($c[$i] =~ /\D/));
	    push @gear_loc, "$j,$i" if ($c[$i] eq '*');
	}
	$j++;
    }
    close $fh;
}


#  my first attempt... is too high. It's skipping diagonals!! (wrong spot for the sum, I was only catching valid nums at end of a line.)
# . TOO HIGH! GRRR (wrong if statement, silly mistake.)
# .  Phew.
# I notice there are no gears connecting three numbers. Only one or two.
#  for task two.
