
nums <- readLines('input.real')
vals = head(sort( decreasing = T, table( factor(nums) ) ) , 3)
message( Reduce(`*`,as.numeric(names(vals))) )

# alternate:
# readLines('input.real')   |>
#        table()            |>
#        sort(decreasing=T) |>
#        head(3)            |>
#        names()            |>
#        as.numeric()       |>
#        prod()
