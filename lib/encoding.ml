let encode payload = Base64.encode_string payload


let decode blob = Base64.decode blob |> Result.to_option
