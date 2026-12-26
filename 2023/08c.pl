use v5.30;
#open my $fh, "<", "input8";
open my $fh, "<", "ex8c";

my @line = <$fh>;
close $fh;
chomp @line;
my $cmd = $line[0];
shift @line; shift @line;
my %h;
my @c = split "", $cmd;
my @key;			# for part two, multi keys
foreach my $line (@line) {
    my ($key, $arr) = split(" = ", $line);
    $arr = substr $arr, 1, -1;
    my @arr = split(", ",$arr);
    $h{$key} = \@arr;
    push @key, $key if ($key =~ /..A/);
}

my $stepnum = 0;
my $cnt;
do {
    for my $c (@c) {
	$cnt = 0;
	$stepnum++;
	for my $i (0 .. $#key) {
	    if ($c eq 'L') {
		$key[$i] = $h{$key[$i]}[0];
	    } elsif ($c eq 'R') {
		$key[$i] = $h{$key[$i]}[1];
	    }
	    if (check($key[$i])) {
		$cnt++;
	    }
	}
#	say "@key";
	last if ($cnt == scalar @key);
    }
} until ($cnt == scalar @key);
say "Took $stepnum steps. ";

sub check {return 1 if ($_[0] =~ /..Z/); 0} 

