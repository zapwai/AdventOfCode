use v5.38;

open my $fh, "<", "input.txt";
chomp(my @lines = <$fh>);
my $tot = 0;
$tot += proc($_) for (@lines);
say $tot;

sub patterns($len, @l) {
    my @words = @l;
    my $curr_len = 1;
    my $sl = scalar @l;
    while ($curr_len < $len) {
	for (1 .. $sl**$curr_len) {
	    my $pre = shift @words;
	    for my $i (0 .. $#l) {
		push @words, $pre . $l[$i];
	    }
	}
	$curr_len++;
    }
    my @uniq_words;
    for my $i (0 .. $#words) {
	my $word = $words[$i];
	my @w = split '', $word;
	my %f;
	$f{$_}++ for (@w);
	my $count = scalar keys %f;
	# remove useless patterns
	push @uniq_words, $word unless ($count < scalar @l); 
	
    }
    return @uniq_words;
}

sub are_eq($s, $t) {
    my @S = split '', $s;
    my @T = split '', $t;
    for my $i (0 .. $#S) {
	next if ($T[$i] eq '?');
	return undef if ($S[$i] ne $T[$i]);
    }
    return 1;
}

sub pattern_check($pattern, $line) {
    my $len = length($line);
    my $p = $pattern;
    $p .= $pattern while (length($p) < $len);
    my $z = length($p) - $len;
    my $trunc_p = ($z != 0) ? substr $p, 0, -$z : $p;
    return (are_eq($trunc_p, $line));
}

sub pattern_make($line) {
    my @l;			# letters
    my @d = split '', $line;
    for my $d (@d) {
	next if ($d eq '?');
	push @l, $d unless (grep {$_ eq $d} @l);
    }
    push @l, 'r' if (@l == 0);
    my $linelen = length($line);
    my $sl = scalar @l;
    for my $len (1 .. $linelen) {
	next if ($len < $sl);
	# generate all patterns of length len
	for my $pattern (patterns($len, @l)) {
	    say $pattern;
	    return $len if (pattern_check($pattern, $line));
	}
    }
    return -1;
}

sub proc($s) {
    say $s;
    my $output = pattern_make($s);
    if ($output == -1) {
	say "FAIL";
	exit;
    } else {
	return $output;
    }
}

