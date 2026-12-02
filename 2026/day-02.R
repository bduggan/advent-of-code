
prog <- readLines('input.real')[1]
progc  <-  strsplit(prog,'')[[1]]

nums <- factor(
   progc,
   ordered = T,
   levels = c('r','o','y','g','b','v')
)

p <- 1 # current
total_distance <- 0
for (i in as.integer(nums)) {
  message( sprintf("processing %d, at %d", i, p) )
  if ( i > p ) {
     dist <- i  - p
  } else {
    dist <- 6 - p + i
  }
  p <- i
  message( sprintf("distance is %d", dist ) )
  total_distance <- total_distance + dist
}
message( sprintf("total distance is %d", total_distance ) )
