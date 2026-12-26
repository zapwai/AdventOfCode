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
    my @L = @{$list[$i]}; #list for ID i+1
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

my $tmp = $list[1680];
splice @list, 1680, 1;
$list[2025] = $tmp;

#say "2025: @$_" for ($list[2025]);

## Valid indices are 0 - 1679 and 2025

####

# # Has 1681 IDs
# # Compute distances to edges for every node.
# # (Center has maximal distance for all four directions.)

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

    ## ??? undef ref? how?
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
my @done = @edges;	# nodes whose distance has been completed

## Compute number of nodes per layer ##
my $layer = 0;		# Distance allowed (0, 1, 2, ...)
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
	say "NEW LAYER: Working on ", $layer+1;
    }
    for my $i (0 .. 1679, 2025) {
	# Go outside in: increment layer as you finish each interior square.
	next if (grep {$i+1 == $_} @done);
	my $d = dist($i+1,\@D, \@list, \@done, $layer);
	say $i+1, ":", $d unless ($d eq '?');
    }
    if ($current_done == $#done) {
	say "Nothing accomplished -- FAIL --";
	last;
    }
}

# # Final report
my $max = 0;
my $maxid = 0;
for my $i (0 .. 1679, 2025) {
    my $d = dist($i+1, \@D, \@list, \@done, 50);
    if ($max < $d) {
	$max = $d;
	$maxid = $i+1;
    }
}
say $max;
say "Center: $maxid";


# # #123456789
# # #012345678
# # #901234567
# # #890123456
# # #789012345
# # #678901234
# # #567890123
# # #456789012
# # #345678901

# # # With a side length of 41
# # # Anticipated number of nodes per distance layer
# # # Distance 0 : 160
# # # Distance 1 : 152
# # # Distance 2 : 144
# # # Distance 3 : 136
# # # Distance 4 : 128
# # # Distance 5 : 120
# # # etc.

# ## on 63 of 72 in layer 12
# ## There are 64 * 4 to go (256 nodes left, 1400 done so far)
# ## Looks like it stopped there...

# ## Is there a disconnected group??
# No, you spliced and shifted id # 2026 into slot 1681
