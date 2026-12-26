use v5.30;
use warnings;
use strict;
use List::Util qw( min );

#27742 worked, nice job.
open my $fh, "<", "input13";
#open my $fh, "<", "ex13";
my %h;
my $set = 0;
my @A;
while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /\S/) {
	push @A, $line;
    } else {
	my @B = @A;
	$h{$set} = \@B;
	$set++;
	@A = ();
    }
}
close $fh;

my (@H, @V);
proc($_) for (keys %h);

# 1x H + 100x V.
my $sum = 0;
$sum += $_ foreach (@H);
$sum += 100*$_ foreach (@V);
say "\nSum: $sum";

sub proc {
    my $ind = shift;
    my @A = @{$h{$ind}};
    my $w = length $A[0];
    my $l = @A;
#    say $_ foreach (@A);
    push @H, sym(\@A, $w, $l, 'h');
    push @V, sym(\@A, $w, $l, 'v');	
}

# Check if the given col/rows are equal.
# ref, i, j, width (or length)
sub v {
    my ($r, $i, $j, $w) = @_;
    my @a = @$r;
    for my $k (0 .. $w - 1) {
	return 0 if (${$a[$i]}[$k] ne ${$a[$j]}[$k]);
    }
    1
}

sub h {
    my ($r, $i, $j, $l) = @_;
    my @a = @$r;
    for my $k (0 .. $l - 1) {
	return 0 if (${$a[$k]}[$j] ne ${$a[$k]}[$i]);
    }
    1
}

# Return the indices that have symmetry. Input is
# ref to main array, width/length, v/h flag
sub sym {
    my ($r, $w, $l, $flag) = @_;
    my @ind;
    my @a = map { [split "", $_] } @$r;
    my $L = ($flag eq 'v') ? $l : $w;
  X:     for my $x (1 .. $L - 1) {
	my $cap = min ($x, $L - $x);
	my $n = 0;
	for (1 .. $cap) {
	    my $i = $x - 1 - $n;
	    my $j = $x + $n;
#	    print "$i-$j ";
	    if ($flag eq 'v') {
		next X unless (v(\@a, $i, $j, $w));
	    } else {
		next X unless (h(\@a, $i, $j, $l));
	    }
	    $n++;
	}
	push @ind, $x;
#	print "\n";
    }
    return @ind;
}
