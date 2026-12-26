use v5.30;
open (my $fh, "<", "input");
my %h;
for (1 .. 193) {
    $h{$_} = 1;
}
my $sum;
my $line_num = 1;
while (my $line = <$fh>) {
    chomp $line;
    my ($junk,$x) = split(":",$line);
    my @p = split(' ',$x);
    my @win;
    my @mine = @p;
    for (0 .. $#p) {
	push @win, shift @mine;
	last if ($mine[0] eq "|");
    }
    shift @mine;
    my $points = 0;
    foreach my $w (@win) {
	if ($w ~~ @mine) {
	    $points++;
	}
    }
    
    for my $val ($line_num + 1 .. $line_num + $points) {
	$h{$val} = $h{$val} + $h{$line_num};
    }
    $line_num++;
}
$sum += $_ for (values %h);
say $sum;

# 834 I try at 12:14... site is slow. :-\
# Site is down. sigh.
# Nope, it's my laptop for some reason.
# By 12:25  3566 have two stars and 5719 have one.
# My answer was wrong, so I'm not one of them. Sigh.
# By 12:41 it was 6571 and 5560. I got my second star!
