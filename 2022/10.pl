use v5.30.0;
use List::Util qw( sum );
open FH , "<" , "input" or die;
my @cmd = <FH>;
close FH;
chomp @cmd;
my @strength;
my $X = 1;
my $cycle = 1;
my @xadd;
my $add_on = 0;
foreach (@cmd) {
    cyc();
    unless ($_ =~ /noop/) {
	if ($_ =~ /addx (-?\d+)/) {
	    push @xadd, $1;
	    $cycle++;
	    cyc();
	}
	$X += shift @xadd;
    }
    $cycle++;
}
sub cyc {
#    say "[cyc: $cycle, X: $X]\t$_";
    if ( ($cycle == 20) or (($cycle - 20) % 40 == 0) ) {
	push @strength, $cycle*$X;
    }
}
#say "cyc: $cycle, X: $X";    
#say "@strength";
say "sum: " . sum @strength;
