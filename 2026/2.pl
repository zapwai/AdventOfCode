use v5.38;
open my $fh, "<", "input.txt";
my $line = <$fh>;
chomp $line;
my @d = split '', $line;

# my $dist = 0;
# my $x = "roygbv";
# my $path = $x x length($line);
# my $pos = 0;
# for my $d (@d) {
#     my $ind = index($path, $d, $pos+1);
#     $dist += ($ind - $pos);
#     $pos = $ind;
#     say $pos;
# }
# say "Dist: $dist";

my $dist = 0;
### rvbgyo ###  ROYGBV
my %h;	# freq of letters
for my $d (@d) {
    $h{$d}++;
}
$dist += 6*$h{r}
    + 5 + 6*($h{v}-1)
    + 5 + 6*($h{b}-1)
    + 4 + 6*($h{y}-1)
    + 5 + 6*($h{o}-1);
say $dist;
