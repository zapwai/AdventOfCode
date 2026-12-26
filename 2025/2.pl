use v5.38;
use List::Util "sum";

my $fh;
open $fh, "<", "input";
my @chunk;
for my $line (<$fh>) {
    chomp $line;
    @chunk = split ',', $line;
}

my @invalids;

# # Part one
# for (@chunk) {
#     my ($a, $b) = split '-', $_;
#     for my $num ($a .. $b) {
# 	next if (length($num) % 2 != 0);
# 	my $l = length($num)/2;
# 	my ($f, $g) = (substr($num, 0, $l), substr($num, $l));
# 	if ($f eq $g) {
# 	    push @invalids, $num;
# 	}
#     }
# }

# Part two
for (@chunk) {
    my ($a, $b) = split '-', $_;
    for my $num ($a .. $b) {
	
    }
}

my $x = sum(@invalids);
say $x;

## 2*3*5 = 30
# Do a prime factorization of the number, then check each pairing.


# Numbers range up to about 3 billion, so that's some big primes
