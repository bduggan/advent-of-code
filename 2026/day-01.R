
nums <- readLines('input.real')
vals = head(sort( decreasing = T, table( factor(nums) ) ) , 3)
message( Reduce(`*`,as.numeric(names(vals))) )

