use v5.38;
use List::Util "max", "min";
open my $fh, "<", "input2.txt";
chomp (my @lines = <$fh>);

my @init_id;
my @init_list;

for my $line (@lines) {
    my ($node, $list) = split '-', $line;
    my @l = split ',', $list;
    push @init_id, $node;
    push @init_list, \@l;
}

## Add missing IDs and sort ##
my @id = @init_id;
my @list = @init_list;

# 2026 is our largest ID number
for my $i (1 .. 2026) {
    if (!grep {$_ == $i} @init_id) {
	push @id, $i;
	push @list, [];
    }
}

my $f = 1;
while ($f == 1) {
    $f = 0;
    for my $i (0 .. $#id - 1) {
	if ($id[$i] > $id[$i+1]) {
	    $f = 1;
	    my $tmp = $id[$i+1];
	    $id[$i+1] = $id[$i];
	    $id[$i] = $tmp;
	    my $ref = $list[$i+1];
	    $list[$i+1] = $list[$i];
	    $list[$i] = $ref;
	}
    }
}

####

## Complete list ##
for my $i (0 .. $#list) {	# e.g. ID: 1 - 9
    my @L = @{$list[$i]};	#list for ID i+1
    for my $val (@L) {
	# Add i each ID in L (add i to the list for val - 1)
	push @{$list[$val - 1]}, $i + 1 unless (grep {$_ == $i+1} @{$list[$val - 1]});
    }
}

## Remove nodes that connect to nothing (e.g. between 1600 and 2026)
my @empty_nodes;
for my $i (0 .. $#list) {
    my @L = @{$list[$i]};
    push @empty_nodes, $i+1 unless (scalar @L > 0);
}

for (reverse @empty_nodes) {
    splice @list, $_ - 1, 1;
}

# Correct for that ID 2026 being the 1681st node
my $tmp = $list[1680];
splice @list, 1680, 1;
$list[2025] = $tmp;

#say "2025: @$_" for ($list[2025]);
## Valid indices are 0 - 1679 and 2025
####

my @corners;

# To loop through the IDs, do it in this manner:
for my $i (0 .. 1679, 2025) {
    my $length = scalar @{$list[$i]};
    # nodes on a corner have 2 neighbors
    push @corners, $i+1 if ($length == 2);
}

## Populate distance function

my @edges;	       
for my $i (0 .. 1679, 2025) {
    my $length = scalar @{$list[$i]};
    # nodes on edge / corner, have 2 or 3 neighbors
    push @edges, $i+1 if ($length == 3 || $length == 2);
}

# # Make a "distance to edge" function for each node.
my @D;		 # Distance of node to edge (i.e. D[0] = dist for ID1)
for (@edges) {
    $D[$_ - 1] = 0;
}

# # pass node ID, reference to distance array D, ref to list of neighbors, ref to computed nodes
sub dist($id, $D, $L, $done, $layer) {
    my $val = $$D[$id-1];
    return $val if (defined($val));

    if (!$$L[$id-1]) {
	say "undefined? $id";
    }
    
    # If distance is unknown, we attempt to Compute
    my @nbhd = @{$$L[$id-1]};	# neighbor nodes
    my @nbd;
    for my $item (@nbhd) {
	push @nbd, $item if (grep {$_ == $item} @$done);
    }
    return '?' if (@nbd == 0);
    my @Dnbd;
    #    say "nbd: @nbd";
    for my $item (@nbd) {
	my $d = dist($item, $D, $L, $done, $layer);
	push @Dnbd, $d unless ($d > $layer);
    }
    return '?' if (@Dnbd == 0);
    my $m = 1 + min(@Dnbd);
    $$D[$id-1] = $m;
    push @$done, $id;
    return $m;
}

# We add IDs to the done array
# The size of this array indicates whether we've finished a layer
# (We're computing distance from the outside inward.)
my @done = @edges;	     # nodes whose distance has been completed

## Compute number of nodes per layer ##
my $layer = 0;			# Distance allowed (0, 1, 2, ...)
my @layer_length;
my $sum = 0;
my $side_length = 41;
my $top = 4*($side_length-1);
for (1 .. 20) {
    $sum += $top;
    push @layer_length, $top;
    $top -= 8;
}
my @cutoff;
for my $i (0 .. $#layer_length) {
    my $tot = 0;
    for my $j (0 .. $i) {
	$tot += $layer_length[$j];
    }
    push @cutoff, $tot;
}
#say "@cutoff";

## ## ## ## ## ##

while ($#done != 1680) {
    my $current_done = $#done;
    if (@done == $cutoff[$layer + 1]) {
	$layer++;
	#say "NEW LAYER: Working on ", $layer+1;
    }
    for my $i (0 .. 1679, 2025) {
	# Go outside in: increment layer as you finish each interior square.
	next if (grep {$i+1 == $_} @done);
	my $d = dist($i+1,\@D, \@list, \@done, $layer);
	#say $i+1, ":", $d unless ($d eq '?');
    }
    if ($current_done == $#done) {
	say "Nothing accomplished -- FAIL --";
	last;
    }
}

## ## ## ## ## ## ## ##

## ## Delta (using layer lengths to determine relative position of each node)
# use @layer_length to tell where you are in the spiral
# ( .. side_length move right, # .. 2*side_length move down, # .. 3*side_length move left, # .. 4*sl move up)
# Side lengths go from 2 to 4 to 8  etc
# gap = 19 - layer
# gap tells you how many nodes at beginning and end will move right (beginning at 3)
# for layer 19, the 8th node is top left corner (gap 0)
# e.g. layer 18: 3 is right of 2, but 4, 5, 6, and 7 are all moving down
# then 8, 9, 10, 11 move left, 12, 13, 14, 15 move up, 16 is to the right of 15
# 15 16 1 2 3 (is top edge)
# for layer 18 we have 16 nodes: 15 is the corner (first and last 1 node moves right - gap 1)
# for layer 17 we have 24 nodes: 30 in corner, last 2 move right (gap 2)... 23, 24, 1, 2, 3, 4 (side length is 6)
# 5 through 10 should move down, 11 through 16 move left, 17 through 22 move up, 23 and 24 move right

sub delta($c, $layer, $curr_index, @layer_length) {
    my $side_length = $layer_length[$layer] / 4;
    my $gap = 19 - $layer;
    if (3 + $gap <= $curr_index && $curr_index < 3 + $gap + $side_length) { # move down
	return ($c eq "x") ? 1 : 0;
    } elsif (3 + $gap + $side_length <= $curr_index && $curr_index < 3 + $gap + 2*$side_length) { # move left
	return ($c eq "x") ? 0 : -1;
    } elsif (3 + $gap + 2*$side_length <= $curr_index && $curr_index < 3 + $gap + 3*$side_length) { # move up
	return ($c eq "x") ? -1 : 0;
    } else {			# move right
	return ($c eq "x") ? 0 : 1;
    }
    return "ERROR";
}

## ## ## ## ## ## ## ##

## Initialize position arrays

# x is down, y is right
my @posx;
my @posy;

## ID 1487 is the center. Make top left the origin 0,0, so center is (20,20)
# my @nbd = @{$list[1486]};
# say "nbd: @nbd";
$posx[1486] = 20;
$posy[1486] = 20;

## Center has a neighbor, we'll make this one north. (19,20)
## ID 978 will be referred to as N, is one step closer to the top 
$posx[977] = 19;
$posy[977] = 20;

## N has two neighbors equal distance (19) away from edge.
## Pick one to be NE (19,21)
$posx[220] = 19;
$posy[220] = 21;

## Orientation is now fixed. We move in a clockwise spiral, assigning positions.

# First two (of 8) nodes are N and NE in our initialization.
# 6 left to label in layer 19
my $curr_index = 3;		# e.g. second of 8
# When curr_index reaches layer_length we decrease layer value

my $N = 978;			# ID of node N in layer 19
$layer = 19;

my $prev = $N;
my $node = 221;			# NE of layer 19

# hash containing node ID at particular location
my %loc;
$loc{"(20,20)"} = 1487;		# Center
$loc{"(19,20)"} = 978;		# N
$loc{"(19,21)"} = 221;		# NE

# Set N, set NE, then spiral clockwise.
# Then move north from N to enter layer 18
# Then move NE
# Then spiral around the current layer

#say "978: @{$list[977]}";

say "Beginning coordinate assignments...";

my $end = 0;
while ($end == 0) {
    my @nbd = @{$list[$node-1]};
    
    #say "$node: @nbd";
    for my $nb (@nbd) {
	my $d = $D[$nb-1];
	next if ($d != $layer);
	next if ($nb == $prev);
	# assign position to next node and update node ID
	$posx[$nb-1] = $posx[$node-1] + delta('x', $layer, $curr_index, @layer_length);
	$posy[$nb-1] = $posy[$node-1] + delta('y', $layer, $curr_index, @layer_length);

	# Add position to a hash, so you can find ID by position
	$loc{"($posx[$nb-1],$posy[$nb-1])"} = $nb;

	# TESTING
	# print "node:$nb pos:";
	# say $posx[$nb-1].",".$posy[$nb-1];
	
	# Update prev and node and repeat
	$prev = $node;
	$node = $nb;
	$curr_index++;
	last;
    }

    if ($curr_index == $layer_length[$layer] + 1) { # increase layer, change N
	$curr_index = 3;
	$layer--;
	unless ($layer < 0) {
	    @nbd = @{$list[$N-1]};
	    for my $nb (@nbd) {
		my $d = $D[$nb-1];
		next if ($d != $layer);
		$N = $nb;
		# Update N position (decrease x)
		$posx[$N-1] = $layer;
		$posy[$N-1] = 20;
		$loc{"($layer,20)"} = $N;
		# Find NE (neighbor at (x+1,y+1) wrt N, of correct dist layer)
		my $NE;
	
		my @Nnbd = @{$list[$N-1]};
		for my $Nnb (@Nnbd) {
		    my $Nd = $D[$Nnb-1];
		    next if ($Nd != $layer);
		    # Want neighbor to node at (layer + 1, 21)
		    my $ptlay = $layer+1;
		    my $ptID = $loc{"($ptlay,21)"};
		    my @Pnbd = @{$list[$ptID-1]};
		    next unless (grep { $Nnb == $_ } @Pnbd);
		    $NE = $Nnb;
		    last;
		}

		# update NE position
		$posx[$NE-1] = $layer;
		$posy[$NE-1] = 21;
		$loc{"($layer,21)"} = $NE;

		# TESTING
		# say "N: ($layer, 20)";
		# say $posx[$N-1].",".$posy[$N-1];
		# say "NE: ($layer, 21)";
		# say $posx[$NE-1].",".$posy[$NE-1];
		
		# set prev to N, and node to NE
		$prev = $N;
		$node = $NE;
	
		last;
	    }
	}
    }
    $end = 1 if ($layer < 0);
}

say "Position of 2025 in my coordinates: ". $posx[2025].",".$posy[2025];

say "Position of 1: ".$posx[0].",".$posy[0] . "--> (47,30)";
say "Position of 2: ".$posx[1].",".$posy[1] . "--> (29,59)";
say "Position of 3: ".$posx[2].",".$posy[2] . "--> (56,35)";


## Example of the algorithm

# 978, 305 are dist 19, and are orthog. to 1487
# 155, 573 are also dist 19, and orthog.

# assign (19,20) to one of them. e.g. 978 (N)
# get 978's nbd, and of the ones that are dist 19,
# select one of those two to be (19, 21). (ID:221)
# this fixes the other as (19,19) (ID: 28)

# Find (19,21)'s neighbor of distance 19, who is not N (978).
# This is location (20,21) (E)
# Find E's neighbor of dist 19, who is not 1486 (center) and not corner (19,21).
# This location is (21,21) (SE).
# etc.
# Store ID number of N so that when you hit him again,
# you know to move out to dist 18.

# Move north of N. Find the neighbor of N who has distance 18 (call this NN)
# NN has a neighbor of dist 18 that shares nbd with NE at (19,21).
# This location is (18,21) NNE
# NNE has a neighbor of dist 18 that is not NN.
# This location is (18,22) NNEE

# NNEE has a neighbor of dist 18 that is not NNE
# This location is (19,22)

# Corrected positions
my @cposx = @posy;		# add 20
my @cposy = @posx;		# add 26
for my $i (0 .. 1679, 2025) {
    $cposx[$i] += 20;
    $cposy[$i] += 26;
}

say "-" x 20;
say "Corrected positions:";
say "-" x 20;
say "Position of 1: ".$cposx[0].",".$cposy[0] . "--> (47,30)";
say "Position of 2: ".$cposx[1].",".$cposy[1] . "--> (29,59)";
say "Position of 3: ".$cposx[2].",".$cposy[2] . "--> (56,35)";
say "-" x 20;
say "Position of light 2026: $cposx[2025], $cposy[2025]";
