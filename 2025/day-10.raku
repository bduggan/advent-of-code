#!/usr/bin/env raku

my $input = q:to/X/;
[.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
[...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}
[.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}
X

my $line = $input.lines[0];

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

say $line;

my ($target,@buttons) = $line.words;
my $joltages = @buttons.pop;
say $target;
my $length = $target.chars - 2;
say @buttons.raku;
my $t = target-to-binary($target);
@buttons .= map: *.comb(/\d+/).map(+*).List;
say @buttons.raku;
my @b = @buttons.map({ array-to-binary($_, $length) });
say @b.map: *.base(2);

say (@b[0] +^ @b[1] +^ @b[2]).base(2);
say $t.fmt('%04b');
#repl;
say (@b[0] +^ @b[1] +^ @b[2]) == $t;
