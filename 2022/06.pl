use v5.30.0;
use warnings;
open FH , "<" , "input" or die;
$\ = "";
my $line = <FH>;
chomp $line;
say $line;
my $N = length $line;
for (0 .. $N - 14) {
    my $chunk = substr $line, $_, 14;
    my $cnt=0;
    $cnt++    if ($chunk !~ /(\w)\1/);
    $cnt++    if ($chunk !~ /(\w)\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\w\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\w\w\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\w\w\w\w\w\w\1/);
    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\w\w\w\w\w\w\w\1/);
#    $cnt++    if ($chunk !~ /(\w)\w\w\w\w\w\w\w\w\w\w\w\w\w\1/);

    if ($cnt == 13) {
	say 14+$_;
#	last;
    }
}
