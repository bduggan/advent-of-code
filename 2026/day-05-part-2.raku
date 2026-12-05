my @btns = 'input'.IO.slurp.words;

sub press($btn, $n) {
  # say "pressing $btn with $n";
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
sub press-more($n,$btn) {
  my $sum = %reached.keys.map({+$_}).sum;
  # say "($n,$btn) numbers reached: " ~ %reached.keys.elems ~ " sum is " ~ $sum;
  my $max = %reached.keys.map({+$_}).max;
  say "numbers reached: " ~ %reached.keys.elems.fmt("%10d") ~ " sum is $sum.fmt('%10d') max is $max";
  die "too big" if $sum > 35332647;
  my $x = press($btn,$n);
  $x = $n if $x.chars > 4;
  return if %reached{ +$x };
  %reached{ +$x } = 1;
  # say "going to press more now from $x";
  press-more($x,$_) for @btns;
}
press-more(0,$_) for @btns;
say %reached.keys.map({+$_}).sum;
