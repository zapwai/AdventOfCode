use v5.30.0;
no warnings;
use List::Util qw( min );

open FH , "<" , "input5" or die;
#open FH , "<" , "ex5" or die;
my @cmd = <FH>; close FH; chomp @cmd;

# Seeds include s to s+r-1 for each entry in the seed array.
my @seed_s;
my @seed_r;
# parameters for each map
my (@sts_d, @stf_d, @ftw_d, @wtl_d, @ltt_d, @tth_d, @htl_d);
my (@sts_s, @stf_s, @ftw_s, @wtl_s, @ltt_s, @tth_s, @htl_s);
my (@sts_r, @stf_r, @ftw_r, @wtl_r, @ltt_r, @tth_r, @htl_r);
proc_input();	# sets seeds and maps

# Too slow for millions of seeds. Fine for part one though.
#my @T;
#my @T = map { traverse($_) } @seeds;

my $s = $seed_s[7];
my $r = $seed_r[7];

my $min = 5_000_000_000;

say scalar @seed_s;
# for my $seed_val ($s .. $s + $r - 1) {
#     print $seed_val;
#     my $t = traverse($seed_val);
#     print ":$t\n";
#     if ($min > $t) {
# 	$min = $t;
# 	say "Seed $seed_val: min $min";
#     }
# }

# for my $i (0 .. $#seed_s) {
#     for my $j (0 .. $seed_r[$i] - 1) {
# 	my $t = traverse($seed_s[$i] + $j);
# 	if ($min > $t) {
# 	    $min = $t;
# 	    say $min;
# 	}
#     }
# }

say "Min: $min";


# say "Seed starts: @seed_s";
# say "Seed ranges: @seed_r";

# input seed, output location
sub traverse {
    my $seed = shift;
    my $soilnum = sts($seed);
    my $fertnum = stf($soilnum);
    my $watnum = ftw($fertnum);
    my $litnum = wtl($watnum);
    my $tempnum = ltt($litnum);
    my $humnum = tth($tempnum);
    my $locnum = htl($humnum); 
    return $locnum;
}

# I could have just made three hashes instead of 21 arrays... but meh.  e.g.
# sub lookup {     my ($name,$input) = @_; }

sub sts {
    my $input = shift;
    
    my $L = $#sts_s;
    for my $i (0 .. $L) {
	if ( ($sts_s[$i] <= $input) && ($input <= $sts_r[$i] - 1 + $sts_s[$i]) ) {
	    return ($input - $sts_s[$i]) + $sts_d[$i];
	}
    }
    return $input;
}

sub stf {
    my $input = shift;
    
    my $L = $#stf_s;
    for my $i (0 .. $L) {
	if ( ($stf_s[$i] <= $input) && ($input <= $stf_r[$i] - 1 + $stf_s[$i]) ) {
	    return ($input - $stf_s[$i]) + $stf_d[$i];
	}
    }
    return $input;
}

sub ftw {
    my $input = shift;
    
    my $L = $#ftw_s;
    for my $i (0 .. $L) {
	if ( ($ftw_s[$i] <= $input) && ($input <= $ftw_r[$i] - 1 + $ftw_s[$i]) ) {
	    return ($input - $ftw_s[$i]) + $ftw_d[$i];
	}
    }
    return $input;
}

sub wtl {
    my $input = shift;
    
    my $L = $#wtl_s;
    for my $i (0 .. $L) {
	if ( ($wtl_s[$i] <= $input) && ($input <= $wtl_r[$i] - 1 + $wtl_s[$i]) ) {
	    return ($input - $wtl_s[$i]) + $wtl_d[$i];
	}
    }
    return $input;
}

sub ltt {
    my $input = shift;
    
    my $L = $#ltt_s;
    for my $i (0 .. $L) {
	if ( ($ltt_s[$i] <= $input) && ($input <= $ltt_r[$i] - 1 + $ltt_s[$i]) ) {
	    return ($input - $ltt_s[$i]) + $ltt_d[$i];
	}
    }
    return $input;
}

sub tth {
    my $input = shift;
    
    my $L = $#tth_s;
    for my $i (0 .. $L) {
	if ( ($tth_s[$i] <= $input) && ($input <= $tth_r[$i] - 1 + $tth_s[$i]) ) {
	    return ($input - $tth_s[$i]) + $tth_d[$i];
	}
    }
    return $input;
}

sub htl {
    my $input = shift;
    
    my $L = $#htl_s;
    for my $i (0 .. $L) {
	if ( ($htl_s[$i] <= $input) && ($input <= $htl_r[$i] - 1 + $htl_s[$i]) ) {
	    return ($input - $htl_s[$i]) + $htl_d[$i];
	}
    }
    return $input;
}


# Create 3 lists for each map.
sub mod_map {
    my ($name,$dest,$source,$range) = @_;
    given($name) {
	when ('sts') { push @sts_d, $dest; push @sts_s, $source; push @sts_r, $range; }
	when ('stf') { push @stf_d, $dest; push @stf_s, $source; push @stf_r, $range; }
	when ('ftw') { push @ftw_d, $dest; push @ftw_s, $source; push @ftw_r, $range; }
	when ('wtl') { push @wtl_d, $dest; push @wtl_s, $source; push @wtl_r, $range; }
	when ('ltt') { push @ltt_d, $dest; push @ltt_s, $source; push @ltt_r, $range; }
	when ('tth') { push @tth_d, $dest; push @tth_s, $source; push @tth_r, $range; }
	when ('htl') { push @htl_d, $dest; push @htl_s, $source; push @htl_r, $range; }		
    }
}

sub proc_input {
    my $name;
    my @sds;
    foreach (@cmd) {
	next unless ($_);
	if (/(\w*)-to-(\w*)/) {
	    my $first_letter1 = substr $1, 0, 1;
	    my $first_letter2 = substr $2, 0, 1;
	    $name = $first_letter1."t".$first_letter2;
	} elsif (/seeds/) {
	    my ($junk, $firstline) = split(":", $_);
	    @sds = split(" ",$firstline);
	    
	} else {
	    my ($dest, $source, $range) = split(" ", $_);
	    mod_map($name,$dest,$source,$range);
	}
    }
    # Parsing seed ranges into start (s) and range (r)
    for my $i (0 .. $#sds/2) {
	my ($s, $r) = ($sds[2*$i], $sds[2*$i+1]);
	push @seed_s, $s;
	push @seed_r, $r;
    }

}

# lower
# Try to minimize each range of values instead of one at a time.
# Or do in parallel... still too slow I think 
