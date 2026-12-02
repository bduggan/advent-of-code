
prog <- readLines('input.real')[1]
progc  <-  strsplit(prog,'')[[1]]

nums <- factor(
   progc,
   ordered = T,
   levels = c('r','o','y','g','b','v')
)

c <- 1 # current
total_distance <- 0
inums = as.integer(nums)

dist = function(current_pos, num) {
  if ( num > current_pos ) {
    num  - current_pos
  } else {
    6 - current_pos + num
  }
}

while ( length(inums) > 0 ) {
  dists = Map( \(x) dist(current_pos = c, num = x) , unique(inums) )
  max_dist = max(as.numeric(dists))
  i = which( dists == max_dist )[1]
  total_distance <- total_distance + max_dist
  inums <- inums[ -i ]
  c <- ( c + max_dist ) %% 6
}

message( sprintf('total distance is %d', total_distance ) )

