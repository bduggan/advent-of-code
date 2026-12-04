l = readLines('input.real')
m <- matrix( unlist( strsplit(l,'') ), ncol = length(l), byrow=T )
n <- length(l)
squares <- 0

for (r in 1:n) {
  for (c in 1:(n-1)) {
    if ( m[r,c] != '#' ) next

    for (u in r:n) {           # u is new row
      for (t in ( c+1 ):n) {   # t is new col
        if ( m[u,t] != '#' ) next
        dx <- t - c
        dy <- u - r
        if ( u + dx > n || c - dy < 1 ) next
        if ( m[r+dx, c-dy] == '#' && m[u+dx, t-dy] == '#' ) squares <- squares + 1
      }
    }
  }
}

message( sprintf('squares found: %d', squares ) )
