type t = Fatal | Error | Warn | Info | Debug

let of_string string =
  match String.lowercase_ascii string with
  | "fatal" -> Fatal
  | "error" -> Error
  | "warn" | "warning" -> Warn
  | "info" | "information" -> Info
  | "debug" | "trace" -> Debug
  | _ -> raise @@ Invalid_argument "illegal basic level string"

let to_int = function
  | Fatal -> 4
  | Error -> 3
  | Warn -> 2
  | Info -> 1
  | Debug -> 0

let compare la lb = compare (to_int la) (to_int lb)
