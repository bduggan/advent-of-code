#!/usr/bin/env raku

unit sub MAIN($file = 'input');

my @pairs = $file.IO.slurp.lines.map: { [ .split(',') ] }

my @grid;
sub fill-in-grid($a,$b) {
  for ($a[0] ... $b[0]) -> $x {
    for ($a[1] ... $b[1]) -> $y {
      # say "filling in $x,$y";
      @grid[$x;$y] = True;
    }
  }
}

for @pairs.rotor(2 => -1).kv -> $k, ($from,$to) { say "$k of { @pairs.elems * (@pairs.elems - 1) / 2 }"; fill-in-grid($from,$to) }

fill-in-grid(@pairs[*-1],@pairs[0]);

sub flood-fill(@grid, :$x = 0, :$y = 0) {
  return if @grid[$x;$y];
  return unless 0 < $y < @grid.elems;
  return unless 0 < $x < @grid[0].elems;
  @grid[$x;$y] = True;
  flood-fill($x + 1, $y );
  flood-fill($x - 1, $y );
  flood-fill($x, $y - 1 );
  flood-fill($x, $y + 1 );
}

flood-fill @grid;
for @grid -> $row {
  say join '', $row.map: { $_ ?? "X" !! "." }
}

sub count-filled($a,$b) {
  my $count = 0;
  for ($a[0] ... $b[0]) -> $x {
    for ($a[1] ... $b[1]) -> $y {
      $count++ if @grid[$x;$y];
    }
  }
  $count;
}

say "counting";
my @best = @pairs.combinations(2).max: by => -> ($a,$b) {
  count-filled($a,$b)
}

say @best;

with @best[0] -> ($a,$b) {
  say $a;
  say $b;
  say abs ($a[0] - $b[0] + 1 ) * ($a[1] - $b[1] + 1 )
}

