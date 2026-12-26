use v5.30.0;
use warnings;
open FH , "<" , "input" or die;
my @lines = <FH>;
close FH;
my $path = "";
my %dirs;	# contains array of strings. (files/dirs for each dir)
## $ cd / means : create a key for this path & update path string.
## $ ls means: lines until $ will contain files and dirnames.
## $ cd .. means: truncate tail of path.
my @dirlist;
my $flag_ls = 0;		# 1 if we're reading an ls command.
foreach my $line (@lines) {
    $flag_ls = 0 if ($line =~ m/^\$/);
    if ($flag_ls) {
    	$dirs{$path} .= "$line";
    } elsif ($line =~ m/cd \.\./) {
	my $x = rindex $path, "/";
	$path = substr $path, 0, $x;
    } elsif ($line =~ m/cd (\w+)/) {
	$path .= "/" . $1;
	push @dirlist, $1;
    } elsif ($line =~ m/^\$ ls/) {
	$flag_ls = 1;
    }
}

my %dirsum;			# sums for each directory
my %extra_dirs;			# subdirs for a given directory
my %verified; # equal 1 if no subdirs, or once their sum has been added
foreach my $key (keys %dirs) {
    my @entries = split("\n", $dirs{$key});
    my $sum = 0;
    my @local_dirs;
    for my $entry (@entries) {
	my @args = split(" ", $entry);

	if ($args[0] =~ m/(\d+)/) {
	    $sum += $1;
	} elsif ($args[0] =~ m/dir/) {
	    push @local_dirs, $key."/".$args[1];

	} else {
	    say "ACK"; exit;
	}
    }
    $dirsum{$key} = $sum;
    $verified{$key} = 1 unless (@local_dirs);
    $extra_dirs{$key} = \@local_dirs if (@local_dirs);
    
}

# on first pass, dirsum hash is inaccurate for any folders with subdirectories
# need to loop through all of the subdirs with extra dirs until they're all verified.
do {
  DIR:    foreach my $dir (keys %extra_dirs) {
	next if ($verified{$dir});
	my $sum;
	foreach my $subdir (@{$extra_dirs{$dir}}) {
	    if ($verified{$subdir}) {
		$sum += $dirsum{$subdir};

	    } else { # subdir has not been summed properly, contains unverified
		next DIR;
	    }
	}
	$dirsum{$dir} += $sum ;
	$verified{$dir} = 1;
    }
} while ( (scalar keys %verified) != (scalar keys %dirsum) );

# Part two wants you to find the directory closest in size to (thing) to free up some space.
say "System / uses ".$dirsum{''}." of the total 70000000.";
my $thing = (70_000_000 - $dirsum{''});
my $thang = 30_000_000 - $thing;
say "This leaves $thang needing to be free.";

foreach my $dir (keys %dirsum) {
    if ($dirsum{$dir} > $thang) {
	say "$dir : " . $dirsum{$dir};
    }
}

## Part one.
# my $tot = 0;
# for (keys %dirsum) {
#     $tot += $dirsum{$_} unless ($dirsum{$_} > 100000);
# }
# say "Tot: $tot";
