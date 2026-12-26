use v5.38;
use List::Util ("uniq", "sum");

#my $line = "[9] [*9] [/2] [1->9] [oct] [bksp]";

my $line = "[0->9] [oct] [1->9] [*6] [7] [bksp] [5] [*9] [/2]";

my @cmd = split ' ', $line;

#my @list = (9);			# starting values
my @list = (9, 5, 7);

my $flag = 1;
while ($flag > 0) {
    $flag = 0;
    for my $tot (@list) {
	my @new_vals = proc($tot, @cmd);

	# if new_values are distinct, we add them
	my @distinct_vals;
	
	for my $val (@new_vals) {
	    if (!grep {$_ == $val} @list) {
		push @distinct_vals, $val;
	    }
	}

	if (@distinct_vals > 0 ) {
	    push @list, @distinct_vals;
	    $flag++;
	}
    }
    
}

my $output = 0;
$output += $_ for (@list);
say $output;

sub proc($old_val, @cmd){
    my @new_vals;
    for my $press (@cmd) {
	my $tot = $old_val;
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
	push @new_vals, $tot unless ($tot > 9999 || $tot == 0);
    }
#    say "@new_vals";
    return uniq @new_vals;
}
