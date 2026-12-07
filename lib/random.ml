let _MIN_RANDOM = "1" ^ Core.String.init 511 ~f:(Core.const '0')

let _MAX_RANDOM = Core.String.init 512 ~f:(Core.const '1')

let _min_random = Z.of_string_base 2 _MIN_RANDOM

let _max_random = Z.of_string_base 2 _MAX_RANDOM

let generate512 () =
  let number = Mirage_crypto_pk.Z_extra.gen_r _min_random _max_random in
  Cstruct.to_bytes @@ Mirage_crypto_pk.Z_extra.to_cstruct_be number


let _ = Mirage_crypto_rng_unix.initialize ()
