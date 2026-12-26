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

#   x              y
# A = 10606 or A = 13707, e.g. (A is at 10606, 13707 means...)
# [1 0 0 0 0 0 ] = [10606]

# B is +17,-161 from A
# B - A = 17 (or B-A = -161)
# [-1 1 0 0 0 0 0 ] = [-17]

# D is between E and B (D = (E+B)/2)
# 2D - E - B = 0
# [0 -1 0 2 -1 0 0 0 ] = [0]

# Get matrix, invert, multiply

#   i) list vars
#  ii) convert lines to eqns (or not)
# iii) convert eqns to rows
#  iv) invert, multiply   (Use PDL?)

my @xcon;			# constants
my @ycon;
my @row;			# row of coefficients

my @vars;
foreach my $line (@lines) {
    if ($line =~ m/(\w+) is at \w*/) {
	push @vars, $1 unless (grep {$_ eq $1} @vars);
    } elsif ($line =~ m/(\w+) is (.?\d+,.?\d+) from (\w+)/) {
	push @vars, $1 unless (grep {$_ eq $1} @vars);
	push @vars, $3 unless (grep {$_ eq $3} @vars);
    } elsif ($line =~ m/(\w+) is between (\w+) and (\w+)/) {
	push @vars, $1 unless (grep {$_ eq $1} @vars);
	push @vars, $2 unless (grep {$_ eq $2} @vars);
	push @vars, $3 unless (grep {$_ eq $3} @vars);
    }
}

@vars = sort @vars;

my %ind;			# index of each variable
$ind{$vars[$_]} = $_ for (0 .. $#vars);
my $rowlen = scalar @vars;

foreach my $line (@lines) {
    if ($line =~ m/. is at \w*/) {
	my ($key, $c) = split " is at ", $line;
	my ($x, $y) = split ',', $c;
	push @xcon, $x;
	push @ycon, $y;
	my @R = (0) x $rowlen;
	$R[$ind{$key}] = 1;
	push @row, \@R;
    } elsif ($line =~ m/(\w+) is (.?\d+,.?\d+) from (\w+)/) {
	my ($n1, $n2) = split ',', $2;
	my $s1 = substr $n1, 0, 1; # + or - symbol
	my $s2 = substr $n2, 0, 1;
	my ($x,$y);
	$x = ($s1 eq "+") ? substr $n1, 1 : $n1;
	$y = ($s2 eq "+") ? substr $n2, 1 : $n2;
	push @xcon, $x;
	push @ycon, $y;
	my @R = (0) x $rowlen;
	$R[$ind{$1}] = 1;
	$R[$ind{$3}] = -1;
	push @row, \@R;
    } elsif ($line =~ m/(\w+) is between (\w+) and (\w+)/) {
	push @xcon, 0;
	push @ycon, 0;
	my @R = (0) x $rowlen;
	$R[$ind{$1}] = 2;
	$R[$ind{$2}] = -1;
	$R[$ind{$3}] = -1;
	push @row, \@R;
    }
}


use PDL;
use PDL::LinearAlgebra;

# 908 vars
my $A = pdl [@row];		# 804 rows

my $xcon = (pdl [@xcon])->transpose;
my $ycon = (pdl [@ycon])->transpose;

my $x = mlls($A,$xcon);
my $y = mlls($A,$ycon);

my @X = $x->list;
my @Y = $y->list;

say $X[$ind{"X"}];
say $Y[$ind{"X"}];

## ## ## ## ## ## ## ## ## ## ## ## ## ## 

# # my @k = keys %posx;
# # say "@k";

# say $posx{X};
