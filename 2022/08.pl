use v5.30.0;
no warnings;
open FH , "<" , "input" or die; # 99 x 99 grid
#open FH , "<" , "inp" or die;
my @lines = <FH>;
close FH;			
chomp @lines;
# $N is length minus one. (so in a 5x5 grid it's 4)
my $N = -1 + length $lines[0];
my $tot = 4*$N;

# will have 4 x 98 on the outside, plus the interior computation.

my @A;
foreach (@lines) {
    my @row = split("",$_);
    push @A, \@row;
}

sub looking {
    my ($i,$j) = @_;
    my $up = seeking('N',$i,$j);
    my $ri = seeking('E',$i,$j);
    my $do = seeking('S',$i,$j);
    my $le = seeking('W',$i,$j);
    my $prod = 1;
    $prod = $up * $ri * $do * $le;
    return $prod;
}

my $max = 0;
my $I;
my $J;
for my $i (1 .. $N-1) {
    for my $j (1 .. $N-1) {

	my $cnt = looking($i,$j);
	if ($max < $cnt) {
	    $max = $cnt;
	    $I = $i;
	    $J = $j;
	}
    }
}
sub test_pt {
    
    my $itest = shift;
    my $jtest = shift;
    say "Testing point (ENSW) at ($itest,$jtest)";
    say "N: ".seeking('N',$itest,$jtest);
    say "E: ".seeking('E',$itest,$jtest);
    say "S: ".seeking('S',$itest,$jtest);
    say "W: ".seeking('W',$itest,$jtest);
    say "Score is: ".looking($itest,$jtest);
}

test_pt(3,3);

say "max: $max";
say "(I,J): ($I,$J)";


sub seeking {
    my ($dir, $i, $j) = @_;
    my $total = 0;
    my $value = $A[$i][$j];
    given ($dir) {
	when ($dir eq 'N') {
	    for my $k (1 .. $i) {
		my $I = $i - $k;
		$total++;
		last unless ($A[$I][$j] < $value);
	    }
	}
	when ($dir eq 'E') {
	    for my $k (1 .. $N - $j) {
		my $J = $j + $k;
		$total++;
		last unless ($A[$i][$J] < $value);
	    }	    
	}
	when ($dir eq 'S') {
	    for my $k (1 .. $N - $i) {
		my $I = $i + $k;
		$total++;
		last unless ($A[$I][$j] < $value);
	    }
	}
	when ($dir eq 'W') {
	    for my $k (1 .. $j) {
		my $J = $j - $k;
		$total++;
		last unless ($A[$i][$J] < $value);
	    }	    	    
	}
    }
    $total
}


################################################

# for my $i (0 .. $N) {
#     for my $j (0 .. $N) {
# 	print $A[$i][$j];
#     }
#     say;
# }

# for my $i (1 .. $N-1) {
#     for my $j (1 .. $N-1) {
# 	print is_vis($i,$j);
# 	$tot++ if is_vis($i,$j);
#     }
#     say;
# }

# say $tot;
## Part One Stuff:
# Input: Direction (NESW) and location in grid
#Output: 0 if cannot be seen from that direction, 1 if it can.
sub scan {
    my ($dir, $i, $j) = @_;
    my $value = $A[$i][$j];
    given ($dir) {
	when ($dir eq 'N') {
	    for my $k (1 .. $i) {
		my $I = $i - $k;
		return 0 if ($A[$I][$j] >= $value);
	    }
	}
	when ($dir eq 'E') {
	    for my $k (1 .. $N - $j) {
		my $J = $j + $k;
		return 0 if ($A[$i][$J] >= $value);
	    }	    
	}
	when ($dir eq 'S') {
	    for my $k (1 .. $N - $i) {
		my $I = $i + $k;
		return 0 if ($A[$I][$j] >= $value);
	    }
	}
	when ($dir eq 'W') {
	    for my $k (1 .. $j) {
		my $J = $j - $k;
		return 0 if ($A[$i][$J] >= $value);
	    }	    	    
	}
    }
    1
}

#Output: Whether a given tree is visible from a cardinal direction.
sub is_vis {
    my ($i, $j) = @_;
    return 1 unless ( !scan('N',$i,$j) and !scan('E',$i,$j) and !scan('S',$i,$j) and !scan('W',$i,$j) );
    0
}
