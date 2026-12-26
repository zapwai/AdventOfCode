use v5.30.0;
use warnings;
open FH , "<" , "input" or die;
my @lines = <FH>;
chomp @lines;
my @A;
foreach (0 .. $#lines) {
    my @B = split ("", $lines[$_]);
    $A[$_] = \@B;
}

# for (0 .. 8) {
#     say @{$A[$_]};
# }
# say "=" x 35;

my $str;
for my $j (0 .. 34) {
    next if ($j == 0);
    next unless (($j-1) % 4 == 0);
    for my $i (0 .. 7) {
	$str .= join("",$A[$i][$j]);
    }
    $str .= ",";
}
my @stack = split ",", $str;
for (0 .. 8) {
    $stack[$_] =~ (/(\w)/);
    my $m = index $stack[$_], "$1";
    $stack[$_] = substr $stack[$_], $m; 
}


my @C;
foreach (0 .. 8) {
    my @p = split("",$stack[$_]);
    @p = reverse @p;
    $C[$_] = \@p;
}

# for my $i (0 .. 8) {
#     print 1+$i . ": ";
#     for my $j (0 .. $#{$C[$i]}) {
# 	print $C[$i][$j];
#     }
#     print "\n";
# }

for (10 .. 511) {
    $lines[$_] =~ /move (\d+) from (\d+) to (\d+)/;
    # $1 is now the # of crates to move
    # ($2 is from col and $3 is to column.)
#    say "moving $1 from $2 to $3";
    my $from = $2 - 1;
    my $to = $3 - 1;

	# part one we did a pop/push. (looping from 1 to $1)
	#	push @{$C[$to]}, pop @{$C[$from]};
	# part two we do a splice.
    push @{$C[$to]}, (splice @{$C[$from]}, -$1);

}
    
# say "";
# for my $i (0 .. 8) {
#     print 1+$i . ": ";
#     for my $j (0 .. $#{$C[$i]}) {
# 	print $C[$i][$j];
#     }
#     print "\n";
# }

print "\nAns: ";
for (0 .. 8) {
    print  $C[$_][$#{$C[$_]}];
}
print "\n";

## Nice.
#
# ${$A[$i]}[$j]
# identical to
# $A[$i][$j]
