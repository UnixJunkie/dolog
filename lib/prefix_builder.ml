type printer = Context.t -> Format.formatter -> Level.t -> unit

let pp_level_kind_to_short ppf level =
  Format.pp_print_char ppf
  @@
  match level with
  | Level.Fatal -> 'F'
  | Level.Error -> 'E'
  | Level.Warn -> 'W'
  | Level.Info -> 'I'
  | Level.Debug -> 'D'
  | _ -> raise @@ Invalid_argument "illegal level kind"

let pp_level_kind ~case ppf level =
  Format.pp_print_string ppf @@ case
  @@
  match level with
  | Level.Fatal -> "FATAL"
  | Level.Error -> "ERR"
  | Level.Warn -> "WARN"
  | Level.Info -> "INFO"
  | Level.Debug -> "DEBUG"
  | _ -> raise @@ Invalid_argument "illegal level kind"

let color_of_level_kind = function
  | Level.Fatal -> Color.Magenta
  | Level.Error -> Color.Red
  | Level.Warn -> Color.Yellow
  | Level.Info -> Color.Default
  | Level.Debug -> Color.Cyan
  | _ -> raise @@ Invalid_argument ""

module Combinator = struct
  type t = Context.t -> Format.formatter -> Level.t -> unit

  let level ~case () ctx ppf level =
    if ctx.Context.color_enabled then
      Format.fprintf ppf "%a%a%a" Color.pp
        (color_of_level_kind @@ Level.kind level)
        (pp_level_kind
           ~case:
             (match case with
             | `Upper -> Fun.id
             | `Lower -> String.lowercase_ascii))
        Level.(kind level)
        Color.pp_reset ()
    else pp_level_kind_to_short ppf Level.(kind level)

  let short_level ctx ppf level =
    if ctx.Context.color_enabled then
      Format.fprintf ppf "%a%a%a" Color.pp
        (color_of_level_kind @@ Level.kind level)
        pp_level_kind_to_short
        Level.(kind level)
        Color.pp_reset ()
    else pp_level_kind_to_short ppf Level.(kind level)

  let string text _ ppf _ = Format.pp_print_string ppf text

  let color color cmbs ctx ppf level =
    if ctx.Context.color_enabled then Color.pp ppf color;
    List.iter (fun f -> f ctx ppf level) cmbs;
    if ctx.Context.color_enabled then Color.pp_reset ppf ()

  let timestamp _ ppf _ =
    let ts = Unix.gettimeofday () in
    let tm = Unix.localtime ts in
    let us, _s = modf ts in
    (* example: "2012-01-13 18:26:52.091" *)
    Format.fprintf ppf "%04d-%02d-%02d %02d:%02d:%02d.%03d"
      (1900 + tm.Unix.tm_year) (1 + tm.Unix.tm_mon) tm.Unix.tm_mday
      tm.Unix.tm_hour tm.Unix.tm_min tm.Unix.tm_sec
      (int_of_float (1_000. *. us))

  let short_timestamp _ ppf _ =
    let ts = Unix.gettimeofday () in
    let tm = Unix.localtime ts in
    let us, _s = modf ts in
    Format.fprintf ppf "%02d:%02d:%02d.%02d" tm.Unix.tm_hour tm.Unix.tm_min
      tm.Unix.tm_sec
      (int_of_float (100. *. us))

  let application_name ctx ppf _ =
    Option.iter (Format.pp_print_string ppf) ctx.Context.application_name
end

let make cmbs ctx ppf (level : Level.t) =
  List.iter (fun f -> f ctx ppf level) cmbs

let default =
  make Combinator.[ timestamp; string " "; level ~case:`Upper (); string ": " ]
