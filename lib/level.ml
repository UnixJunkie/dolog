type t = int * kind
and kind = ..

type kind += Fatal | Error | Warn | Info | Debug

let priority (priority, _) = priority
let kind (_, kind) = kind

let pp ppf (priority, kind) =
  match kind with
  | Fatal -> Format.fprintf ppf "Dolog.Level.Fatal(%d)" priority
  | Error -> Format.fprintf ppf "Dolog.Level.Error(%d)" priority
  | Warn -> Format.fprintf ppf "Dolog.Level.Warn(%d)" priority
  | Info -> Format.fprintf ppf "Dolog.Level.Info(%d)" priority
  | Debug -> Format.fprintf ppf "Dolog.Level.Debug(%d)" priority
  | _ -> Format.fprintf ppf "Dolog.Level.Custom(%d)" priority

let fatal = (100, Fatal)
and error = (90, Error)
and warn = (70, Warn)
and info = (20, Info)
and debug = (5, Debug)

let of_string string =
  match String.lowercase_ascii string with
  | "fatal" -> fatal
  | "error" -> error
  | "warn" | "warning" -> warn
  | "info" | "information" -> info
  | "debug" | "trace" -> debug
  | _ -> raise @@ Invalid_argument "illegal basic level string"
