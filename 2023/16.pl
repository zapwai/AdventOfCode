use v5.30; no warnings;
my $no = substr $0, 0, 2;
my $input_file = ($ARGV[0]) ? "input$no" : "ex$no";
open my $fh, "<", $input_file;
my @line = <$fh>; close $fh; chomp @line;
my @A; push @A, [split "", $_] for (@line);
use experimental 'switch';
my %h;
my $CAP = ($ARGV[0]) ? 110 : 10;

# Part one 
#pursue(0,0,"E");

# Part two
my $max = 0;
my $str;

for my $i (0, $CAP - 1) {
    for my $j (0 .. $CAP - 1) {
	%h = ();
	my $dir = ($i == 0) ? "S" : "N";
	pursue($i, $j, $dir);
	my $e = scalar keys %h;
	if ($max < $e) {
	    $max = $e;
	    $str = "$i $j $dir";
	}
    }
}
for my $j (0, $CAP - 1) {
    for my $i (0 .. $CAP - 1) {
	%h = ();
	my $dir = ($j == 0) ? "E" : "W";
	pursue($i, $j, $dir);
	my $e = scalar keys %h;
	if ($max < $e) {
	    $max = $e;
	    $str = "$i $j $dir";
	}
    }
}
say "$max at $str";

#say "There are ".(scalar keys %h)." energized locations.";

# Add new location to hash and process new location.
sub pursue {
    my ($i, $j, $dir) = @_;
    return if ( ($i < 0) or ($j < 0) or ($i >= $CAP) or ($j >= $CAP) );
    unless ($h{"$i $j"} eq $dir) {
	$h{"$i $j"} = $dir;
	given ($A[$i][$j]) {
	    when (".") { move($i, $j, $dir); }
	    when ("|") { proc_bar($i, $j, $dir); }
	    when ("-") { proc_dash($i, $j, $dir); }
	    when ("\\") { proc_back($i, $j, $dir); }
	    when ("/") { proc_forw($i, $j, $dir); }
	}
    }
}

# process a \
sub proc_back {
    my ($i, $j, $dir) = @_;
    given ($dir) {    
	when ("E") { move($i,$j,"S"); }
	when ("W") { move($i,$j,"N"); }
	when ("N") { move($i,$j,"W"); }
	when ("S") { move($i,$j,"E"); }
    }    
}
# process a /
sub proc_forw {
    my ($i, $j, $dir) = @_;
    given ($dir) {
	when ("E") { move($i,$j,"N"); }
	when ("W") { move($i,$j,"S"); }
	when ("N") { move($i,$j,"E"); }
	when ("S") { move($i,$j,"W"); }
    }
}
# process a -
sub proc_dash {
    my ($i, $j, $dir) = @_;
    if (($dir eq "N") || ($dir eq "S")) {
	move($i,$j,"E");
	move($i,$j,"W");		
    } else {
	move($i, $j, $dir);
    }
}
# process a |
sub proc_bar {
    my ($i, $j, $dir) = @_;
    if (($dir eq "E") || ($dir eq "W")) {
	move($i,$j,"N");
	move($i,$j,"S");	
    } else {
	move($i, $j, $dir);
    }    
}
# Move to the next location, given a direction and current location.
sub move {
    my ($i, $j, $dir) = @_;
    given ($dir) {
	when ("E") { $j++; }
	when ("W") { $j--; }
	when ("N") { $i--; }
	when ("S") { $i++; }
    }
    pursue($i,$j,$dir);
}

# Make a hash keyed to grid locations (then count # of keys)
# Have it hold a direction NWSE from which the laser was coming.
# e.g. h{0 0} = E
# When you encounter a new location, check its direction.
# If it's already the same direction you're adding, stop this pursuit.
# (and stop if it's out of bounds.)
# Pursue an additional path for every | or -.
# (i,j) is row, col starting at 0.
