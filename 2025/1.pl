use v5.38;

my $fh;
open $fh, "<", "input";

my $point = 50;

my $pw = 0;
for my $line (<$fh>) {
    chomp $line;
    my $letter = substr $line, 0, 1;
    my $num = substr $line, 1;
    if ($num > 100) {
	my $K = int ($num / 100);
	$pw += $K;
	$num %= 100;
	say $num;
    }
    if ($letter eq "R") {
	$pw++ if ($point + $num > 100); # part b
	$point += $num;
    } else {
	unless ($point == 0) {
	    $pw++ if ($point - $num < 0); # part b
	}
	$point -= $num;
    }
    $point = $point % 100;
    say "point: $point [$line]";
    $pw++ if ($point == 0);
}

say $pw;

# too low
# didn't realize the turns can be higher than 100

# too high
#forgot to alter num (mod 100) after checking for multi rotations.

# too high?
# You're over counting, barely, when you START on 0, one of the conditions will always be true. oops.

#yay!
