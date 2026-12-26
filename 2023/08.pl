use v5.30;
use Math::Prime::Util qw( lcm );
open my $fh, "<", "input8";
#open my $fh, "<", "ex8c";
my @line = <$fh>;
close $fh;
chomp @line;
my $cmd = $line[0];
shift @line; shift @line;
my %h;
my @c = split "", $cmd;
foreach my $line (@line) {
    my ($key, $arr) = split(" = ", $line);
    $arr = substr $arr, 1, -1;
    my @arr = split(", ",$arr);
    $h{$key} = \@arr;
}

my @keys = ("JVA", "XLA", "DNA", "AAA", "SHA", "DLA");
my @l;
for my $key (@keys) {
    my $stepnum = 0;
    do {
	for my $c (@c) {
	    if (check($key)) {
#		say "Found ZZZ!";
		last;
	    }
#	    print "$key ";
	    $stepnum++;
	    if ($c eq 'L') {
		$key = $h{$key}[0];
	    } elsif ($c eq 'R') {
		$key = $h{$key}[1];
	    }
	}
    } until (check($key));
    say "[$key] Took $stepnum steps. ";
    push @l, $stepnum;
}
# for part two.
say lcm(@l);


sub check {return 1 if ($_[0] =~ /..Z/); 0} 

#  correct on first try.
