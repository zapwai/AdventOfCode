use v5.38;

open my $fh, "<", "input.txt";
chomp(my @lines = <$fh>);
my $str;
$str .= $_ for (@lines);
my @s = split '', $str;
proc($str);

sub check_length($s, $n) {
    my $key = substr $s, 0, $n;
    my @k = split '', $key;
    my $len = length($s);
    for my $i ( 0 .. $len - 1 ) {
	next if ($s[$i] eq '?' || $k[$i % $n] eq '?');
	return undef if ($s[$i] ne $k[$i % $n]);
    }
    return 1;
}

sub proc($s) {
    # Find length of instruction-key
    my $LENGTH = 0;
    for my $len (1 .. 10000) {
	if (check_length($s, $len)) {
	    $LENGTH = $len;
	    last;
	}
    }
    say $LENGTH;
}

