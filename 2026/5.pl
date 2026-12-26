use v5.38;
use List::Util ("uniq", "sum");

#### my $line = "[9] [*9] [/2] [1->9] [oct] [bksp]";

my $line = "[0->9] [oct] [1->9] [*6] [7] [bksp] [5] [*9] [/2]";
my @cmd = split ' ', $line;

my @a = (0 .. scalar @cmd);
my @list = @a;
for my $N (1 .. 2) {
    for (1 .. @a**$N) {
	my $init = shift @list;
	push @list, $init . $_ for (@a);
    }
}

my @inst;

for (@list) {			# list contains integers, length 3
    my $step = 1;
    my $s = "";
    for my $i (split '', $_) {
	if ($step == 1) {
	    last if (($cmd[$i] eq "[*9]") ||
		     ($cmd[$i] eq "[*6]") ||
		     ($cmd[$i] eq "[/2]") ||
		     ($cmd[$i] eq "[1->9]") ||
		     ($cmd[$i] eq "[oct]") ||
		     ($cmd[$i] eq "[bksp]")
		 );
	}
	$step++;
	$s .= $cmd[$i]." ";
    }
    unless ($step == 1) {
	push @inst, $s;
    }
}

@inst = uniq @inst;


# I have 20 but I should have 16...
# It looks like he didn't use any that looked like
# [9] [1->9]
# not sure why
# probably because it does nothing so it's equivalent to [9]
# and is thus not a different result.
# I'll include them and then use uniq when we're done.

# Then you want one for [9]
# and 4 for length two
# These can probably be done by hand

# My length ones:
push @inst, "[5]";
push @inst, "[7]";
push @inst, "[0->9]";

# My length twos:
push @inst, "[5] [oct]";
push @inst, "[5] [*6]";
push @inst, "[5] [7]";
push @inst, "[5] [5]";
push @inst, "[5] [*9]";
push @inst, "[5] [/2]";

push @inst, "[7] [oct]";
push @inst, "[7] [*6]";
push @inst, "[7] [7]";
push @inst, "[7] [5]";
push @inst, "[7] [*9]";
push @inst, "[7] [/2]";

push @inst, "[0->9] [oct]";
push @inst, "[0->9] [*6]";
push @inst, "[0->9] [7]";
push @inst, "[0->9] [5]";
push @inst, "[0->9] [*9]";
push @inst, "[0->9] [/2]";

# process commands

my @out;
for my $inst (@inst) {
    my $tot = 0;
    my @c = split ' ', $inst;
    for my $press (@c) {
	my $button = substr $press, 1, -1;
	my $L = length($button);
	if ($L == 1) {		# append digit
	    $tot = ($tot == 0) ? $button : $tot . $button;
	} elsif ($L == 2) {	# * or /
	    my ($op, $num) = split '', $button;
	    if ($op eq "*") {
		$tot *= $num;
	    } else {
		$tot = int($tot/2);
	    }
	} elsif ($L == 3) {	# oct
	    $tot = sprintf("%o", $tot);
	} else {		# bksp or 1->9
	    if ($button eq "bksp") {
		$tot = substr($tot, 0, -1);
		$tot = 0 if ($tot eq "");
	    } else {
		my $n1 = substr($button, 0, 1);
		my $n2 = substr($button, -1);
		$tot =~ s/$n1/$n2/g;
	    }
	}
    }
    push @out, $tot;
}

for my $i (0 .. $#inst) {
    say "$out[$i]: $inst[$i]";
}

@out = uniq @out;
say sum(@out);
