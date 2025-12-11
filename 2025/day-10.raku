#!/usr/bin/env raku

my $sum;
for 'input.real'.IO.lines -> $line {
  say "LINE " ~ ++$;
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
  say "buttons text " ~ @buttons.raku;
  my @b = @buttons.map({ array-to-binary($_, $length) });
  say "buttons {@b}";
  say "buttons bin: " ~ @b.map: *.fmt('%04b');

  # for 0..3 X, 0..3 X, 0..3 X, 0..3 -> @v {
  my $min = Inf;
  my $i = 0;
  my $total = 2 ** @b.elems;
  my $founds = 0;
  for [X,] (0..1) xx @b.elems -> @v {
    print "\r" ~ $i ~ " out of $total [ { ($i*100/$total).fmt('%0.1f percent') } ]" if $i %% 10000;
    $i++;
    if ( [+^] (@b >>*>> @v) ) == $t {
      # next if @v.sum > $min;
      say "\rfound one: " ~ @v ~ " buttons: " ~ (@v.sum);
      $min min= @v.sum;
      last if $min == 1;
    }
    last if $min == 1;
  }
  $min;
}
