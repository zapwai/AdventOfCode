use v5.38;
use List::Util qw(min);

sub proc(@lvl) {
    for my $i (0 .. $#lvl) {
	my @l = @lvl;
	splice(@l, $i, 1);
	say "@l";
	return 1 if is_safe(@l);
    }
    return 0;
}

sub is_safe(@lvl) {
    my $unsafe_count = min(asc(@lvl), des(@lvl)) + narrow(@lvl);
    return $unsafe_count == 0
}

sub asc(@lvl) {
    my $unsafe_cnt = 0;
    for my $i (0 .. $#lvl - 1) {
	$unsafe_cnt++ if $lvl[$i+1] <= $lvl[$i];
    }
    return $unsafe_cnt;
}

sub des(@lvl) {
    my $unsafe_cnt = 0;
    for my $i (0 .. $#lvl - 1) {
	$unsafe_cnt++ if $lvl[$i+1] >= $lvl[$i];
    }
    return $unsafe_cnt;
}

sub narrow(@lvl) {
    my $unsafe_cnt = 0;
    my $min = 10;
    my $max = 0;
    for my $i (0 .. $#lvl - 1) {
	my $diff = abs($lvl[$i + 1] - $lvl[$i]);
	if ($diff < $min) {
	    $min = $diff;
	}
	if ($diff > $max) {
	    $max = $diff;
	}
	$unsafe_cnt++ if $diff == 0 || $diff > 3;
    }
    return $unsafe_cnt;
}

open my $fh, "<", "input";
my @lines = <$fh>;
chomp @lines;
my @rel;
my $cnt = 0;
for (@lines) {
    my @lvl = split " ", $_;
    $cnt++ if proc(@lvl);
}
say $cnt;
