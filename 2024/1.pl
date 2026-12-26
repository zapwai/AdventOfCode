use v5.38;
open my $fh, "<", "input";
my @lines = <$fh>;
my (@l, @r);
foreach (@lines) {
    my ($a, $b) = split " ", $_;
    push @l, $a;
    push @r, $b;
}
@l = sort { $a <=> $b } @l;
@r = sort { $a <=> $b } @r;
my $sum = 0;
for my $i (0 .. $#l) {
    $sum += abs($l[$i] - $r[$i]);
}
say $sum;

my $sim = 0;
for my $l (@l) {
    my $cnt = 0;
    for my $r (@r) {
	$cnt++ if $r == $l;
    }
    $sim += $cnt * $l;
}
say $sim;
