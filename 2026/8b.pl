use v5.38;

my @paste_index = map {8 + $_*($_+1)/2} (1 .. 15_000_000); # produces indices over 1T
say $paste_index[$#paste_index];

#my @paste_index = map {5 + $_*($_+1)/2} (1 .. 100); # test case, up to index 5055
#say "\t\t\t\t@paste_index[0..10]";

# One plus the index in this array gives us the bin length.
# e.g. we know that at the location 1T the length of the last flip is roughly 1.415M
# e.g. we know that location 5055 is the first character of a length 101 flip
# e.g. location 5 is the first char of a length 1 flip

# As an example, suppose I want the 8-length string that begins at position 60
# 60 is the first char of a length 11 flip.
# Those 8 chars are the last 8 of the 11 chars that begin at position 11
# i.e. they are the reverse image of positions 14 through 21
# 20 and 21 come from the last two chars of a length 6 flip (begun at 6) -> dc
# 15 through 19 come from a length 5 flip (at 5) -> eacbe
# 14 is the last char of a length 4 flip (at 4) -> d
# dceacbed

# abcde (bin 0)
# a (char 6, position 5 in  bin 1)
# cb (chars 7, 8; position 6,7 in bin 2)

# First compute which section (bin) our character belongs to
# Then find its location within that section

# e.g. We want 10th character. (X = 10)
# 10 falls between 8 and 11, in bin #2 (blen = 3)
# char_loc is 10 - 8 + 1 = 3, meaning this is the second character in the substring of length 3 
# the new char that we want belongs to string at index 2 (blen 3), and is the 2nd char after that (3)
# except that it's reversed...
# So we would start at index 2 and add (3-2 = 1)... giving us index 3, or character 4.

# e.g. We want 21st char (X = 21)
# 21 falls between 20 and 26, this is bin #5 (blen = 6)
# char_loc is 21 - 20 + 1 = 2 (SECOND char in the flipped substring)
# new char we want begins at index 5 and is the last char in the substring of length 6
# last meaning 6 - 1 = 5 (we should add this amount to the starting index)

my @X = (1344 .. 1359);
for my $i (0 .. $#X) {
    $X[$i] += 100_000_000_000_000;
}
my $o;
for my $X (@X) {
    my $x = $X;
    while ($x > 8) {
#	say "Computing character $x";
	my $bin;
	for my $i (0 .. $#paste_index) {
	    if ($x <= $paste_index[$i]) {
		$bin = $i;
		last;
	    }
	}
	my $char_loc = ($x == 9) ? 1 : $x - ($paste_index[$bin - 1]); # character location within the section
#	print "bin: $bin\t";
#	print "char location within bin: $char_loc\t";
	my $blen = $bin + 1; # length of section is one plus its value (it also begins at that index)
#	say "bin length: $blen";

	$x = $bin + ($blen - $char_loc) + 1;
#	say "\tx:$x";
    }
    #say "\tCharacter $x of abcde is: ", substr("abcde", $x-1, 1);
    #$o .= substr("abcde", $x-1, 1);
    $o .= substr("pwbtjcvn", $x-1, 1);
}


say $o;

# ## ## ## Testing below ## ## ##

# my $seed = "abcde";
# my $pwstart = 60;
# my $pwlength = 8;

# my $steps = int(sqrt(2*($pwstart+$pwlength) - length($seed) + 0.25) - 0.5);

# my $s = $seed;
# my $N = 1;

# while ($N <= $steps + 1) {
#     my $sub = substr($s, $N-1, $N);
#     $s .= reverse($sub);
#     $N++;
# }

# say "\t\t\t Actual: ", substr $s, $X-1, 1;
#say "$s";


## not the answer
# edebcaac
