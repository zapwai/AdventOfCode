use v5.30.0;
use autodie;
use Switch;
my @A = qw( A B C );
my @B = qw( X Y Z );
open FH, "<", "input";
my $sum = 0;
while (my $line  = <FH>) {
    chomp $line;
    my ($opp, $me) = split(" ", $line);
    $me = throw($opp,$me);
    my $score = round($opp, $me);
    switch ($me) {
	case "X" { $score += 1 }
	case "Y" { $score += 2 }
	case "Z" { $score += 3 }
    }
    $sum += $score;
}
say "Sum: $sum";

# assigns throw (x,y, or z) based on xyz data
sub throw {
    my ($o,$m) = @_;
    my $t;		# your throw
    my $ind = index "ABC", $o;
    switch ($m) {
	case "X" { $t = $B[($ind - 1 ) % 3]; }	# lose
	case "Y" { $t = $B[$ind]; }	# draw
	case "Z" { $t = $B[($ind + 1) % 3]; }	# win
    }
    $t
}

# Score based on the winner of the round.
sub round {
    my ($opp, $me) = @_;
    for (0 .. 2) {
	return 3 if ( ($opp eq $A[$_]) && ($me eq $B[$_]) );
	return 6 if ( ($opp eq $A[$_]) && ($me eq $B[($_ + 1) % 3]) );	
    }
    0
}
# A B C is Rock, Paper, Scissors (and XYZ)
# A beats C, B beats A, C beats B.
# 208201 users did day 2 gold
#
# on part b of this question... 
# X means lose, Y means draw, Z means win.

# too high
# I had been trying to add 4 to subtract 1 ... mod 3. oops. (meant + 2)
