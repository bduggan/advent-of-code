l = readLines('input-6')
m <- matrix(
      sapply(
        strsplit(l,''),
        function(f) as.factor(f) 
      ),
      ncol = length(l)
   )
m <- t(m)
print(m)
n <- length(l)
squares <- 0

for (r in 1:nrow(m)) {
  for (c in 1:ncol(m)) {
    if ( m[r,c] != '#' ) next
    message(  sprintf( "row %d col %d is %s", r, c, m[r,c] ) )
    if ( c == n ) next

    for (u in r:n) {        # u is new row
      for (t in ( c+1 ):n) {   # t is inew col
        message( sprintf( "check u,t (%d,%d)",u,t) )
        if ( m[u,t] != '#' ) next
        dx <- t - c
        dy <- u - r
        message( sprintf( 'maybe testing from point 2: row %d, col %d against dx/dy = %d,%d', u, t, dx, dy ) )
        if ( u + dx > nrow(m) ) next
        if ( c - dy < 1 ) next
        if ( t - dy < 1 ) next
        message( sprintf("point 3 is %d, %d which has [[%s]]", r + dx, c - dy, m[r+dx, c-dy]) )
        message( sprintf("point 4 is %d, %d which has [[%s]]", u + dx, t - dy, m[u+dx,t-dy]) )
        point3 <- m[r+dx, c-dy]
        point4 <- m[u+dx, t-dy]
        # check the other two coords now
        if ( point3 == '#' && point4 == '#') {
          message( sprintf("found a square" ) )
          squares <- squares + 1
        }
      }
    }
  }
}

message( sprintf('squares found: %d', squares ) )
