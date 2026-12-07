let generate ( ) =
  Int64.logand
    (Cstruct.BE.get_uint64 (Mirage_crypto_rng_unix.getrandom 8) 0)
    Int64.max_int

let _ =
  Mirage_crypto_rng_unix.initialize ( )
