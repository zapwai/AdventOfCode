use v5.30.0;
use warnings;
open FH , "<" , "input" or die;
my @lines = <FH>;
chomp @lines;
my $sum = 0;
foreach my $line (@lines) {
    my @elf = split ',', $line;
    say $elf[0];

    my ($a1, $b1) = split "-", $elf[0];
    my ($a2, $b2) = split "-", $elf[1];	

    $sum++ if (
	( ($a1 > $b2) or ($b1 < $a2) ) );
    ##### (part one)
    # $sum++ if (
    # 	( ($a1 >= $a2) && ($b1 <= $b2) )
    # 	or
    # 	( ($a2 >= $a1) && ($b2 <= $b1) )
    # );
}
say "sum: $sum";
say "ans: " . (1000 - $sum);
