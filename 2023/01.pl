use v5.30;
open (my $fh, "<", "input");
my $sum;
while (my $line = <$fh>) {
    chomp $line;
    my $first = -1;
    my $last = -1;
    print $line;
    my @char = split("",$line);

    foreach (0 .. $#char) {
	if ( ($char[$_] =~ /[0-9]/) ) {
	    $first = $char[$_];
	    last;
	} elsif (my $digit = chump("l", substr $line, $_)) {
	    $first = $digit;
	    last;
	}
    }
    my $rline = scalar reverse $line;
    my @rchar = split("", $rline);    
    
    foreach (0 .. $#rchar) {    
	if ( ($rchar[$_] =~ /[0-9]/) ) {
	    $last = $rchar[$_];
	    last;
	} elsif (my $digit = chump("r", substr($rline, $_))) {
	    $last = $digit;
	    last;
	}
    }
    say "\t$first$last";
    $sum += $first.$last;
}
say $sum;
close $fh;

# Return 0 or the number detected.
sub chump {
    my $flag = shift;
    my $string = shift;
    my @word = qw( one two three four five six seven eight nine );
    my @rword = qw( eno owt eerht ruof evif xis neves thgie enin );    
    my @num = qw( 1 2 3 4 5 6 7 8 9 );
    for my $i (0 .. $#word) {
	if ($flag eq "l") {
	    if ($string =~ m/^$word[$i].*/) {
		return $num[$i];
	    }
	} elsif ($flag eq "r") {
	    if ($string =~ m/^$rword[$i].*/) {
		say "\n  R: $rword[$i]";
		return $num[$i];
	    }
	}
    }
    return 0;
}

# still buggy. I'm gonna have to just go char by char, sigh.
# ah well. (I was initially just using s/word/num/)

# at like 2am there were 7000 that did the first star, maybe 1200  did both
# at noon the next day, 35k!

#  is wrong and  is too low I think.
# getting it now...

# there should be a difference from right / left on the fourth input.
# But mine incorrectly gives 91 instead of 98.
# fixed that, but now...

#eight5nine	81
# 1vvssfvlfbg2eightmxbqbvgsixnine	11

# got it.
#  regex issue.
# m/^$rword[$i].*/ is better than m/^$rword[$i]*/
# (it was identifying enin as eno)

# You should use statistics and probability to influence software solutions.
