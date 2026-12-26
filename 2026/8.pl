use v5.38;

my $seed = "abcde";
my $pwstart = 6000;
my $pwlength = 8;
#$pwstart += 100000000000000;

# my $seed = "pwbtjcvn";
# my $pwstart = 1344;
# my $pwlength = 16;

my $s = $seed;
my $N = 1;
my $lvl = 0;

my $steps = int(sqrt(2*($pwstart+$pwlength) - length($seed) + 0.25) - 0.5);
while ($N <= $steps + 1) {
    my $pos = $N-1 - 10*$lvl;
    my $sub = substr($s, $pos, $N);
    $s .= reverse($sub);
    $N++;
    if (($N-1) % 10 == 0) {
	$lvl++;
	$s = substr($s, 10);
    }

}
say $s;
my $pass = substr($s, $pwstart-1-10*$lvl, $pwlength);
say $pass;
