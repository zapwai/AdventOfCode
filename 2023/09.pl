use v5.30;
open my $fh, "<", "input9";
say "";
#open my $fh, "<", "ex9";
my @line = <$fh>;
close $fh;
chomp @line;
my %h;
my $sum = 0;
my $sum2 = 0;
foreach my $line (@line) {
    my @ent = split " ", $line ;
    $h{0} = \@ent;
    my @A = @ent;
    my @diff;
    my @first_vals;
    my @last_vals;
    unshift @first_vals, $ent[0];
    unshift @last_vals, $ent[$#ent];
    my $lvl = 1;
    my $count = 0;
    do {
	@diff = map { $A[$_ + 1] - $A[$_] } (0 .. $#A - 1);
	@A = @diff;
	unshift @first_vals, $A[0];	
	unshift @last_vals, $A[$#A];
	my @B = @A;
	$h{$lvl} = \@B;
	$lvl++;
	$count = 0;
	for (0 .. $#diff) {
	    $count++ if ($diff[$_] == 0);
	}
    } until ($count == @diff);
    for (0 .. $lvl - 1) {
	say "@{$h{$_}}";
    }
    shift @first_vals;
    shift @last_vals;
    for my $i (1 .. $#last_vals) {
	my $new_first_val = $first_vals[$i] - $first_vals[$i - 1];
	$first_vals[$i] = $new_first_val;
	my $new_last_val = $last_vals[$i] + $last_vals[$i - 1];
	$last_vals[$i] = $new_last_val;
    }
    say "  R:".$last_vals[$#last_vals];
    say "  L:".$first_vals[$#last_vals];
    $sum += $last_vals[$#last_vals];
    $sum2 += $first_vals[$#last_vals];
}

say "Right Sum:$sum";
say "Left Sum:$sum2\n";
