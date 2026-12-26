use v5.30;
open (my $fh, "<", "input");
my $sum = 0;
my $sum2 = 0;
my ($r, $g, $b) = (12, 13, 14);
while (my $line = <$fh>) {
    chomp $line;
    my ($game_number) = $line =~ m/(\d+):/;
    say $line;
    my $cnt = 0;
    my @chunk = split(";", $line);
    $chunk[0] = substr $chunk[0], index($chunk[0], ":") + 1;
    my %m;
    foreach my $chunk (@chunk) {
	my @piece = split(",", $chunk);
	my %q;	
	foreach (@piece) {
	    my ($quantity, $color) = split(" ", $_);
	    $q{$color} = $quantity;
	    if ($m{$color} < $quantity) {
		$m{$color} = $quantity;
	    }
	}
	if ( ($q{red} <= $r) && ($q{green} <= $g) && ($q{blue} <= $b) ) {
	    $cnt++ ;
	}
    }
    $sum += $game_number if ($cnt == @chunk);
    say "Maxes: Red $m{red} Green $m{green} Blue $m{blue}";
    my $power = $m{red}*$m{green}*$m{blue};
    say "Power: " . $power;
    $sum2 += $power;
}
say "Ans: $sum";
say "Power: $sum2";

#  wrong, oops
# . I was missing the red count on the first set each game.
