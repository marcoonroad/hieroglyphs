open Mirage_crypto.Cipher_block.AES.ECB
module Option = Core.Option

let encrypt msg ~pass =
  let key = of_secret (Hash.mine pass ~difficulty:6) in
  let result = encrypt ~key (Utils.pad ~basis:16 msg) in
  result |> Cstruct.to_string |> Base64.encode_string


let decrypt cipher ~pass =
  let key = of_secret (Hash.mine pass ~difficulty:6) in
  let open Option in
  cipher |> Base64.decode |> Result.to_option
  >>= fun msg ->
  Cstruct.of_string msg |> decrypt ~key |> Cstruct.to_string |> Utils.unpad |> some
