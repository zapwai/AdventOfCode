use v5.30.0;
no warnings qw/ experimental /;
open FH , "<" , "input" or die;
#open FH , "<" , "inp" or die;
my @cmd = <FH>;
close FH;
chomp @cmd;
# Starting position is (1,1) at the bottom left. idk why not.
my ($hx, $hy) = (1,1);		     # head pos
my ($tx, $ty) = (1,1);		     # tail position
my %tail_positions = ( "(1,1)", 1 ); # hash containing keys (i,j) for the tail.
my @tailx = ( 1 ) x 8;
my @taily = ( 1	) x 8; # contains positions of 8 pieces (middle tails).

foreach my $cmd (@cmd) {
    my @arg = split(" ", $cmd);	# e.g. R 4
    for (1 .. $arg[1]) {
	given ($arg[0]) {
	    when ('U') { move_h($hx + 1, $hy);
		     }
	    when ('R') { move_h($hx, $hy + 1);
		     }
	    when ('D') { move_h($hx - 1, $hy);
		     }
	    when ('L') { move_h($hx, $hy - 1);
		     }
	}
    }
}

say scalar keys %tail_positions;

draw_tails();

# returns new coords, the proper way, given old tail and new head coords.
sub new_coords {
    my ($mx, $my, $headx, $heady) = @_;
    my ($nx, $ny);
    my $dx = $headx - $mx;
    my $dy = $heady - $my;
    if ( $dx == 0 ) {
	$nx = $mx;
	($dy > 0) ? { $ny = $my + 1 } : { $ny = $my - 1 }
    } elsif ( $dy == 0 ) {
	$ny = $my;
	($dx > 0) ? { $nx = $mx + 1 } : { $nx = $mx - 1 }	
    } else {
	($dy > 0) ? { $ny = $my + 1 } : { $ny = $my - 1 };
	($dx > 0) ? { $nx = $mx + 1 } : { $nx = $mx - 1 };	
    }
    return ($nx, $ny);
}

sub move_h {
    my ($i,$j) = @_;
    my ($hx_prev, $hy_prev) = ($hx, $hy);
    ($hx, $hy) = ($i,$j);

    # my @tailprevx;
    # my @tailprevy;    
    
    my $dx = $hx - $tailx[0];
    my $dy = $hy - $taily[0];
    if ((abs($dx) > 1) or (abs($dy) > 1)) {
	# push @tailprevx, $tailx[0];
	# push @tailprevy, $taily[0];
	# $tailx[0] = $hx_prev;
	# $taily[0] = $hy_prev;
	($tailx[0],$taily[0]) = new_coords($tailx[0],$taily[0],$hx,$hy);
    }

    my $tail_needs_check=0;
    for (1 .. 7) {
	$dx = $tailx[$_ - 1] - $tailx[$_];
	$dy = $taily[$_ - 1] - $taily[$_];
	last unless ((abs($dx) > 1) or (abs($dy) > 1));
	# push @tailprevx, $tailx[$_];
	# push @tailprevy, $taily[$_];
	# $tailx[$_] = $tailprevx[$_ - 1];
	# $taily[$_] = $tailprevy[$_ - 1];
	($tailx[$_],$taily[$_]) = new_coords($tailx[$_],$taily[$_],$tailx[$_ - 1],$taily[$_ - 1]);	
	$tail_needs_check = 1 if ($_ == 7);
    }

    return unless ($tail_needs_check);
    # Move tail if you made it this far.
    $dx = $tailx[7] - $tx;
    $dy = $taily[7] - $ty;
    if ((abs($dx) > 1) or (abs($dy) > 1)) {
	my ($newtx, $newty) = new_coords($tx, $ty, $tailx[7], $taily[7]);
	move_t($newtx, $newty);
    }

}

sub move_t {
    ($tx, $ty) = @_;
    $tail_positions{"($tx,$ty)"} = 1;
}

# (First version)
# return 0 if T needs to move closer to H
sub t_near_h {
    my $dx = $hx - $tx;
    my $dy = $hy - $ty;
    return 0 if ((abs($dx) > 1) or (abs($dy) > 1));
    1
}

# drawing for small cases.
sub draw {
    my $size = 20;
    for my $i (-1*$size .. $size) {
	for my $j (-1*$size .. $size) {
	    if ( ($hx == $size + 1 - $i) and ($hy == $j) ) {
		print "H";
	    } elsif ( ($tx == $size + 1 - $i) and ($ty == $j) ) {
		print "T";
	    } else {
		print ".";
	    }
	    print "\n" if ($j == $size);
	}
    }
}

sub draw_tails {
    my $size = 30;
    for my $i (-1*$size .. $size) {
	for my $j (-1*$size .. $size) {
	    if ( $tail_positions{"($i,$j)"} == 1 ) {
		print "#";
	    } else {
		print ".";
	    }
	    print "\n" if ($j == $size);
	}
    }

}

# # First version
# sub move_h {
#     my ($i,$j) = @_;
#     ($hx_prev, $hy_prev) = ($hx, $hy);
#     ($hx, $hy) = ($i,$j);
#     unless (t_near_h()) {
# 	move_t($hx_prev, $hy_prev);
#     }
# }

# is too high...
