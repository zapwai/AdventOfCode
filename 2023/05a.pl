use v5.30.0;
no warnings;
use List::Util qw( min );

my $t0 = time;
#open FH , "<" , "input" or die;
open FH , "<" , "ex5" or die;
my @cmd = <FH>; close FH; chomp @cmd;

my @seeds;
my @key = qw( sts stf ftw wtl ltt tth htl );
my %h;
#my $CAP = 1_000_000_000;			# Largest plot number
#init_hash($_) foreach (@key);	# sets h
proc_input();			# sets seeds and maps

my @T = map { traverse($_) } @seeds;

say min(@T);

my $s = time - $t0;
my $m = int $s / 60;
$s = $s - $m*60;
say "Time: $m min, $s sec to run.";

# input seed, output location
sub traverse {
    my $seed = shift;
    my $soilnum = $h{sts}{$seed} // $seed;
    my $fertnum = $h{stf}{$soilnum} // $soilnum;
    my $watnum = $h{ftw}{$fertnum} // $fertnum;
    my $litnum = $h{wtl}{$watnum} // $watnum;
    my $tempnum = $h{ltt}{$litnum} // $litnum;
    my $humnum = $h{tth}{$tempnum} // $tempnum;
    my $locnum = $h{htl}{$humnum} // $humnum;
    return $locnum;
}

sub mod_hash {
    my ($name,$dest,$source,$range) = @_;
    for my $i (0 .. $range - 1) {
	$h{$name}{$source + $i} = $dest + $i;
    }
}

sub proc_input {
    my $name;    
    foreach (@cmd) {
	next unless ($_);
	if (/(\w*)-to-(\w*)/) {
	    my $first_letter1 = substr $1, 0, 1;
	    my $first_letter2 = substr $2, 0, 1;
	    $name = $first_letter1."t".$first_letter2;
#	    say "\t$1 to $2 ($name) map:";
	} elsif (/seeds/) {
	    my ($junk, $firstline) = split(":", $_);
	    @seeds = split(" ",$firstline);
	} else {
	    my ($dest, $source, $range) = split(" ", $_);
#	    say "D$dest, S$source, R$range";
	    mod_hash($name,$dest,$source,$range);
	}
    }
    say "Beginning seed traversal.";
    my $el = time - $t0;
    my $min = int $el / 60;
    my $s = $el - $min*60;
    say "$min min, $s sec elapsed.";
}

# sub init_hash {
#     my $name = shift;

#     my %m;
#     for (0 .. $CAP) {
# 	$m{$_} = $_;
#     }
#     $h{$name} = \%m;
# }


# given ($name) {
# 	when("sts") { say "sts"; }
# 	default { say "argh"; }
# }

