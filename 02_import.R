library(aws.s3)

bucket_name <- "alexandrepg7"
file_path <- "diffusion/projet/input/loto_201911.zip"

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)

