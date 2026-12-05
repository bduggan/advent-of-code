has_period = function(l,p) {
  v = c( l, rep.int('?', p - length(l) %% p ) ) # pad with ?
  m = matrix( v , nrow = p)
  r = apply( m, 1, function(f) length( unique(f[f!='?']) ) )
  r |> max() <= 1
}

tot <- 0
for (line in readLines('inputs-4/input')) {
  l = unlist(strsplit(line,''))
  for (i in 1:length(l)) {
    p <- i
    if (has_period(l,p = i)) break
  }
  tot <- tot + p
}
message('total is ', tot )
