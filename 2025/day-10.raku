#!/usr/bin/env raku

my $sum;
for 'input'.IO.lines -> $line {
  my $min = min-for-line $line;
  say "min for $line is $min";
  $sum += $min;
}
say "sum is $sum";

sub array-to-binary(@x, $length) {
  my @out;
  @out[$length - 1] = Nil;
  for @x {
    @out[ $_ ] = 1;
  }
  my $word = @out.map({ $_ // 0 }).join;
  $word.parse-base(2);
}

sub target-to-binary($t) {
  my $exp = 1;
  my @out;
  for $t.comb -> $l {
    next unless $l eq '.' | '#';
    @out.push: +($l eq '#');
  }
  my $word = @out.join;
  $word.parse-base(2);
}

sub min-for-line($line) {
  my ($target,@buttons) = $line.words;
  my $joltages = @buttons.pop;
  my $length = $target.chars - 2;
  my $t = target-to-binary($target);
  @buttons .= map: *.comb(/\d+/).map(+*).List;
  my @b = @buttons.map({ array-to-binary($_, $length) });

  # for 0..3 X, 0..3 X, 0..3 X, 0..3 -> @v {
  say "buttons {@b}";
  my $min = Inf;
  for [X,] (0..3) xx @b.elems -> @v {
    if ( [+^] (@b >>*>> @v) ) == $t {
      next if @v.sum > $min;
      say "found one: " ~ @v ~ " buttons: " ~ (@v.sum);
      $min min= @v.sum;
    }
  }
  $min;
}
