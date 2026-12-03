l = readLines('input.real')
m = matrix(
      sapply(
        strsplit(l,''),
        function(f) as.factor(f) 
      ),
      ncol = length(l)
   )
nc <- length(l)
squares <- 0

for (r in 1:nrow(m)) {
  for (c in 1:ncol(m)) {
    if ( m[r,c] != '#' ) next
    message(  sprintf( "row %d col %d is %s", r, c, m[r,c] ) )
    if ( c == nc ) next
    for (t in ( c+1 ):nc) {
      if ( m[r,t] != '#' ) next
      side_length <- t - c
      if ( r + side_length > nrow(m) ) next
      message( sprintf( 'testing against col %d, side length %d', t, side_length ) )
      if ( m[r + side_length,c] == '#' && m[r + side_length, t ] == '#') {
        message( sprintf('found a square of length %d from row %d col %d', side_length, r, c) )
        squares <- squares + 1
      }
    }
  }
}

message( sprintf('squares found: %d', squares ) )
