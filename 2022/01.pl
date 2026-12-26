use v5.30.0;
use List::Util qw( sum );
$/ = "\n\n";
open fh, "<", "file.txt";
my @elf = <fh>;
chomp @elf;
my $sum = 0;
my ($max, $ind) = find_max(\@elf);

# remove max entry and repeat.
splice @elf, $ind, 1;

$ind++;
say "Elf #$ind has \$$max";
$sum += $max;

my ($max, $ind) = find_max(\@elf);

splice @elf, $ind, 1;

$sum += $max;
$ind++;
say "Elf #$ind has \$$max";

my ($max3, $ind3) = find_max(\@elf);
splice @elf, $ind3, 1;
$sum += $max3;
$ind3++;
say "Elf #$ind3 has \$$max3";

say "Sum is $sum";

sub find_max {
    my $max;
    my $ind;
    my $ref = shift;
    my @array = @$ref;
    foreach (0 .. $#array) {
	my @list = split("\n",$array[$_]);
	if ($max < sum @list) {
	    $max = sum @list;
	    $ind = $_;
	}
    }
    return ($max, $ind);
}
# I had used the word 'elf' for the main array and also in the subroutine
# couldnt figure out what was going on for a while


# Part one

# use v5.30.0;
# use List::Util qw( sum );
# $/ = "\n\n";
# open fh, "<", "file.txt";
# my @elf = <fh>;
# chomp @elf;
# my $max = 0;
# my $ind = 10;
# foreach (0 .. $#elf) {
#     my @list = split("\n",$elf[$_]);
#     if ($max < sum @list) { $max = sum @list; $ind = $_;}
# }
# $ind++;
# say "Elf #$ind has \$$max";

