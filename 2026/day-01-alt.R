
'input.real'       |>
readLines()        |>
table()            |>
sort(decreasing=T) |>
head(3)            |>
names()            |>
as.numeric()       |>
prod()
