use v5.38;
use List::Util "max", "min";

open my $fh, "<", "input.txt";
my %h;
while (<$fh>) {
    chomp $_;
    $h{$_}++;
}

my ($min1, $min2, $min3);
my ($max1, $max2, $max3);
my ($key1, $key2, $key3);

#$max1 = max(values %h);
$min1 = min(values %h);

for my $key (keys %h) {
    $key1 = $key if ($h{$key} == $min1 && !defined($key1));
    $key2 = $key if ($h{$key} == $min1 && defined($key1));
    say "key1: $key" if ($h{$key} == $min1);
}
delete $h{$key1};
delete $h{$key2};

say $key1;
say $key2;

$min3 = min(values %h);
for my $key (keys %h) {
    $key3 = $key if ($h{$key} == $min3);
    say "key3: $key" if ($h{$key} == $min3);
}
say $key3;
##############################
# $max2 = max(values %h);

# for my $key (keys %h) {
#     if ($h{$key} == $max2 && !defined($key2)) {
# 	$key2 = $key;
#     } else {
# 	$key3 = $key if ($h{$key} == $max2);
#     }
#     say "key2: $key" if ($h{$key} == $max2);
# }

# say $key1;
# say $key2;
# say $key3;

say "Prod: ", $key1*$key2*$key3;
