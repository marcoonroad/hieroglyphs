open Mirage_crypto.Cipher_block.AES.CBC
module Option = Core.Option

let __digest cstruct =
  Cstruct.of_hex @@ Hash.digest @@ Cstruct.to_string cstruct


let __compute_iv cstruct =
  let digest = __digest cstruct in
  (* split 64 bytes into a pair of 32 *)
  let blob1, blob2 = Cstruct.split digest 32 in
  (* then split 32 bytes into a pair of 16 *)
  let blob3, blob4 = Cstruct.split blob1 16 in
  let blob5, blob6 = Cstruct.split blob2 16 in
  let blob7 = Utils.cxor blob3 blob4 in
  let blob8 = Utils.cxor blob5 blob6 in
  Utils.cxor blob7 blob8


let encrypt msg ~pass =
  let proof = Hash.mine pass ~difficulty:Constants._KEY_DIFFICULTY in
  let key = of_secret proof in
  let iv = __compute_iv proof in
  let blob = Utils.pad ~basis:16 msg in
  let result = encrypt ~iv ~key blob in
  result |> Cstruct.to_string |> Base64.encode_string


let decrypt cipher ~pass =
  let proof = Hash.mine pass ~difficulty:Constants._KEY_DIFFICULTY in
  let key = of_secret proof in
  let iv = __compute_iv proof in
  let open Option in
  Base64.decode cipher |> Result.to_option
  >>= fun msg ->
  let blob = Cstruct.of_string msg in
  some (blob |> decrypt ~iv ~key |> Utils.unpad)
