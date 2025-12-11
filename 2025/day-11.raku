#!/usr/bin/env raku

unit sub MAIN($file = 'input-11');

my %edges;
for 'input-11'.IO.lines {
  my ($src,$dsts) = .split(':');
  my @dsts = $dsts.words;
  for @dsts {
    %edges{$src}{$_} = True;
  }
}

my $looping = 0;

sub ends-at-out(@path) {
  my $tail := @path.tail;
  return 1 if $tail eq 'out';
  my %seen = set @path;
  my $sum = 0;
  return 0 unless %edges{ $tail }.keys;
  for %edges{ $tail }.keys -> $next {
    next if %seen{ $next };
    say "trying $tail";
    $sum += ends-at-out( [ |@path, $next ] );
  }
  $sum;
}

say ends-at-out(['you',]);

