use v5.30.0;
no warnings;
#use List::Util qw( min );
open FH , "<" , "input" or die;
#open FH , "<" , "ex6" or die;
my @cmd = <FH>; close FH; chomp @cmd;
my (@time, @dist);
for my $i (0 .. 1) {
    my ($junk, $nums) = split(":", $cmd[$i]);
    given ($i) {
	when(0) {@time = split(" ", $nums);}
	when(1) {@dist = split(" ", $nums);}
    }
}
#my $prod = 1;
#for my $i (0 .. 3) {
# my $N = num_wins($time[$i],$dist[$i]);
# say $N;
# $prod *= $N;
#}
#say "Prod: $prod";

my $time = join("", @time);
my $dist = join "", @dist;
say num_wins($time,$dist);

sub num_wins {
    my $time = shift;
    my $dist = shift;
    my $cnt = 0;
    for my $t (1 .. $time - 1) { # time holding button
	if ( $t*($time - $t) > $dist) {
	    $cnt++;
	}
    }
    return $cnt;
}
