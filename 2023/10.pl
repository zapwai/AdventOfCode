use v5.30;
use experimental "switch";
use experimental "signatures";
open my $fh, "<", "input10";
#open my $fh, "<", "ex10";
my @line = <$fh>;
close $fh;
chomp @line;
my @path;
my @A = map { [split "", $_] } @line;

# 36, 108 is starting position in real data. [36,107,W] [37,108,S]
# 2, 0 is start in the example [3,0,S] [2,1,E]
# 
my %h;
my $count = 1;
#pursue(3,0,'S');
pursue(36,107,'W');
my %a = %h;
%h = ();
$count = 1;
#pursue(2,1,'E');
pursue(37,108,'S');
my %b = %h;

for my $s (keys %b) {
    next if ($s eq "2 0");
    if ($b{$s} eq $a{$s}) {    
	say "Position $s" ;
	say "Steps: $a{$s}";
    }
}

sub pursue ($i, $j, $dir) {
    $h{"$i $j"} = $count;
    if ($A[$i][$j] eq "S") {
	$h{"$i $j"} = 0;
    } else {
	$h{"$i $j"} = $count;
	$count++;
	given ($A[$i][$j]) {
	    when ("|") {move($i, $j, $dir);}
	    when ("-") {move($i, $j, $dir);}
	    when ("L") {dl($i, $j, $dir);}
	    when ("J") {dj($i, $j, $dir);}
	    when ("F") {df($i, $j, $dir);}
	    when ("7") {d7($i, $j, $dir);}
	}
    }
}

sub dl ($i, $j, $dir) {
    given ($dir) {
	when ("S") { move($i,$j,"E"); }
	when ("W") { move($i,$j,"N"); }
    }
}
sub dj ($i, $j, $dir) {
    given ($dir) {
	when ("S") { move($i,$j,"W"); }
	when ("E") { move($i,$j,"N"); }
    }
}
sub df ($i, $j, $dir) {
    given ($dir) {
	when ("W") { move($i,$j,"S"); }
	when ("N") { move($i,$j,"E"); }
    }
}
sub d7 ($i, $j, $dir) {
    given ($dir) {
	when ("E") { move($i,$j,"S"); }
	when ("N") { move($i,$j,"W"); }
    }
}
   

sub move($i, $j, $dir) {
    given ($dir) {
	when ("E") { $j++; }
	when ("W") { $j--; }
	when ("N") { $i--; }
	when ("S") { $i++; }
    }
    pursue($i,$j,$dir);
}

# Initially, head south, or east.
# For later steps you can just look in one location and add coords to hash.
# Make two hashes, north and south.
# the keys are "x y" coords, the value is the # of steps to S
# compare the two hashes at the end, report the key that agrees on value.
