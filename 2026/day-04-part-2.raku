#!/usr/bin/env raku

sub has-period(@l, $p) {
  my @pieces = @l.rotor($p, :partial);
  for 0..^$p -> $i {
    my @compare = @pieces.map: -> $piece { $piece[$i] }
    if @compare.grep({ ($_ // '?') ne '?' }).unique > 1 {
      return False
    }
  }
  return True;
}

my $sum = 0;

my $in = 'input.real'.IO.lines.join;

for ($in) -> $l  {
  my @c = $l.comb;
  my $p = @c.elems;
  for 1..@c -> $period {
    if has-period(@c, $period) {
      $p = $period;
      last
    }
  }
  note "-> period $p";
  $sum += $p;
}

note "sum is $sum";

