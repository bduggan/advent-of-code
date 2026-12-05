my @btns = 'input.real'.IO.slurp.words;

sub press($btn, $n) {
  my ($a,$b) = $btn.comb(/\d+/);
  given $btn {
    when /'[' \d         ']'/ { return $n ~ $a }
    when /'[' '*' \d     ']'/ { return $n * $a }
    when /'[' '/' \d     ']'/ { return $n div $a }
    when /'[' \d '->' \d ']'/ { return $n.subst(:g, $a, $b) }
    when /'[' oct ']'       / { return (+$n).base(8) }
    when /'[' bksp ']'      / {
      return 0 unless $n.chars > 0;
      return substr($n,0,$n.chars - 1)
    }
    default { die "unknown btn $btn" }
  }
}

my %reached = set();
for  @btns X @btns X @btns -> @seq {
  my $n = 0;
  for @seq -> $b {
    $n = press($b,$n)
  }
  %reached{ +$n } = 1;
  say @seq ~ " -> $n";
}

say sum keys %reached;
