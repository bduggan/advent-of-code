#!/usr/bin/env raku

sub has-period(@l, $p) {
  my @pieces = @l.rotor($p, :partial);
  for ^$p -> $i {
    my @compare = @pieces»[$i];
    return False if @compare.grep({ ($_ // '?') ne '?' }).unique > 1;
  }
  return True;
}

my $sum = sum
'inputs-4/input.real'.IO.lines.map: -> $l  {
   (1..$l.chars).first: { has-period($l.comb, $^period) }
}

note "sum is $sum";
