use v5.30; use warnings; use strict;
my $no = substr $0, 0, 2;
my $input_file = ($ARGV[0]) ? "input$no" : "ex$no";
open my $fh, "<", $input_file;
my @line = <$fh>; close $fh; chomp @line;
my @A; push @A, [split "", $_] for (@line);
######################################################
use experimental 'switch';
my $w = length $line[0];
my $h = @line;
my %h;

for my $i (1 .. $w) {
    my @r;
    my @p;
    for my $j (1 .. $h) {
	my $x = $A[$j - 1][$i - 1];
	given ($x) {
	    when ("O") {push @r, $j;}
	    when ("#") {push @p, $j;}
	}
    }
    $h{$i} = [\@r, \@p];
}
for (1 .. $w) {
    # list the boulders
    say "@{$h{$_}[0]}" ;
    # list the pillars
    say "@{$h{$_}[1]}";
    say "-" x 5;
}

my %b; 				# boulder locations
for ( 1 .. 1000000) {
    tilt();
    say $_;
}
my $string;
say load();
say $string;
sub tilt {
    for my $i (1 .. $w) {
	my $lvl = 1; 		# stack height or pillar
	my @loc;
	my @bould = @{$h{$i}[0]};
	my @pillar = @{$h{$i}[1]};
	if (scalar @pillar == 0) {
	    @loc = (1 .. scalar @bould);
	} else {
	    # Count before first pillar
	    my $num_first_boulders = 0;
	    for my $bld (@bould) {
		if ($bld < $pillar[0]) {
		    $num_first_boulders++ ;
		} else {
		    last;
		}
	    }
	    @loc = (1 .. $num_first_boulders);

	    # Check between each pillar
	    for my $j (0 .. $#pillar - 1) {
		my $bld_cnt = 0;

		for my $bld (@bould) {
		    if ( ($bld < $pillar[$j + 1]) && ($bld > $pillar[$j]) ) {
			$bld_cnt++ ;
		    } 
		}
		my @current = (1 .. $bld_cnt);
		@current = map { $pillar[$j] + $_ } @current;
		push @loc, @current;
	    }

	    # Check after last pillar
	    my $last_cnt = 0;
	    for my $bld (@bould) {
		if ($bld > $pillar[$#pillar]) {
		    $last_cnt++;
		} 
	    }
	    my @current = (1 .. $last_cnt);
	    @current = map { $pillar[$#pillar] + $_ } @current;
	    push @loc, @current;	    

	}
	say "$i: @loc";
	$b{$i} = \@loc;
    }
}

sub load {
    my $sum = 0;
    for my $key (keys %b) {
	my @b = map { 1 + $h - $_ } @{$b{$key}};
	$sum += sum(@b);
	$string .= sum(@b)." ";
    }
    $sum
}

sub sum {
    my $s = 0;    $s += $_ foreach (@_);    $s
}
# worked first try!
