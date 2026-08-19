(** ANSI terminal colors for UNIX. *)

type t =
  | Black
  | Red
  | Green
  | Yellow
  | Blue
  | Magenta
  | Cyan
  | White
  | Default

val pp : Format.formatter -> t -> unit
val pp_reset : Format.formatter -> unit -> unit
