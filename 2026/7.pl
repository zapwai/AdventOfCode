use v5.38;

open my $fh, "<", "input.txt";
chomp(my @lines = <$fh>);

# my $data = <<END;
# A is at 10606,13707
# B is +17,-161 from A
# C is -91,+60 from D
# E is at 10379,13888
# G is +0,-0 from H
# SHOVEL is between F and C
# F is at 9960,13817
# D is between E and B
# END

# chomp $data;
# my @lines = split '\n', $data;

## ## ## ## ## ## ## ## ## ##

my %posx;
my %posy;

foreach my $line (@lines) {
    if ($line =~ m/. is at \w*/) {
	my ($key, $c) = split " is at ", $line;
	my ($x, $y) = split ',', $c;
	$posx{$key} = $x;
	$posy{$key} = $y;
    }
}

my $cnt = 1;
while ($cnt != 0) {
    $cnt = 0;
    foreach my $line (@lines) {
	if ($line =~ m/(\w+) is (.?\d+,.?\d+) from (\w+)/) {
	    if (defined($posx{$1}) && defined($posx{$3})) {
		next;
	    } elsif (defined $posx{$3}) {
		my ($n1, $n2) = split ',', $2;
		my $s1 = substr $n1, 0, 1; # + or - symbol
		my $s2 = substr $n2, 0, 1;
		my $x = substr $n1, 1;
		my $y = substr $n2, 1;
		$posx{$1} = $posx{$3} + $x*(($s1 eq '+') ? 1 : -1);
		$posy{$1} = $posy{$3} + $y*(($s2 eq '+') ? 1 : -1);
		$cnt++;
	    }
	}
    }

    foreach my $line (@lines) {
	if ($line =~ m/(\w+) is between (\w+) and (\w+)/) {
	    unless ($posx{$1}) {
		if (defined($posx{$3}) && defined($posx{$2})) {
		    $posx{$1} = ($posx{$2} + $posx{$3}) / 2;
		    $posy{$1} = ($posy{$2} + $posy{$3}) / 2;
		    $cnt++;
		}
	    }
	}
    }
}


if ($posx{"SHOVEL"}) {
    print "Shovel: (";
    print $posx{"SHOVEL"}.", ";
    say $posy{"SHOVEL"}.")";
}
