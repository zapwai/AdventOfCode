use v5.30.0;
use warnings;
my $alph = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
my $sum = 0;
open FH , "<" , "input" or die;
my @lines = <FH>;

my @group;
my $str;
foreach (0 .. $#lines) {
    $str .= $lines[$_];
    if ($_ % 3 == 2) {
	push @group, $str;
	$str = "";
    }
}

G: for (0 .. $#group) {	   # if all a, b, and c contain an item sum it
    my @l = split "\n", $group[$_];
  A:    for my $a (split "", $l[0]) {
	my $letter;
	my $b_has = 0;
	for my $b (split "", $l[1]) {
	    if ($a eq $b) {
		$b_has = 1;
		$letter = $a;
	    }
	}
	next unless $b_has;
	for my $c (split "", $l[2]) {
	    if ($a eq $c) {
		$sum += 1 + index $alph, $c;
		next G;
	    }
	}
    }
}

# Part (a)
# foreach my $line (@lines) {
#     my $len = .5 * length $line;
#     my $fir = substr $line, 0, $len;
#     my $sec = substr $line, $len;
#     my @first = split "", $fir;
#     my @second = split "", $sec;
# I:     foreach my $i (@first) {
# 	foreach my $j (@second) {
# 	    if ($i eq $j) {
# 		$sum += 1 + index $alph, $i;
# 		last I;
# 	    }
# 	}
#     }
# }
say "sum: $sum";
