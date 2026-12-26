use v5.30; use warnings; use strict;
my $no = substr $0, 0, 2;
my $input_file = ($ARGV[0]) ? "input$no" : "ex$no";
open my $fh, "<", $input_file;
my $string = <$fh>; chomp $string;
close $fh;
#say $string;
my @chunk = split(",",$string);
my %bin;		# keys 0 to 255, holds arrays of strings
for my $op (@chunk) {
    if ($op =~ /(\w+)=(\d+)/) {
	fill(hash($1), $1, $2);
    } elsif ($op =~ /(\w+)-/) {
	pull(hash($1),$1);
    }
}
my $total = 0;

$total += focus($_) foreach (keys %bin);    

say "Ans: $total";
sub focus {
    my $i = shift;
#    say "$i: @{$bin{$i}}";
    my $sum = 0;
    for my $j (0 .. $#{$bin{$i}}) {
	my @B = split "=", $bin{$i}[$j];
	my $lvl = $B[1];
	$sum += ($i+1) * ($j+1) * $lvl;
    }
    $sum
}

sub pull {
    my ($i, $lab) = @_;
    my @a;
    @a = @{$bin{$i}} if ($bin{$i});
    for my $j (0 .. $#a) {
	if ($a[$j] =~ /$lab/) {
	    splice @{$bin{$i}}, $j, 1;
	    return;
	}
    }
}

sub fill {
    my ($i, $lab, $val) = @_;		# bin num, label, lens value
    my @a;
    @a = @{$bin{$i}} if ($bin{$i});
    for my $j (0 .. $#a) {
	if ($a[$j] =~ /$lab=/) {
	    $bin{$i}[$j] = "$lab=$val";
	    return;
	}
    }
    push @{$bin{$i}}, "$lab=$val";
}

sub hash {
    my $str = shift;
    my $sum = 0;
    my $cur_val = 0;
    my @c = split "", $str;
    foreach my $c (@c) {
	$cur_val += ord($c);
	$cur_val *= 17;
	$cur_val %= 256;
    }
    return $cur_val;
}

# I came in rank 27793. Finished it at 10pm (I didn't start until noon).
