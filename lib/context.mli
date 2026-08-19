(** A logger state options. *)

type t = {
  mutable color_enabled : bool;
  mutable allowed_level_and_above : Level.t;
  mutable application_name : string option;
}

val make :
  ?color_enabled:bool ->
  ?application_name:string ->
  ?allowed_level_and_above:Level.t ->
  unit ->
  t

val is_allowed_level_and_above : t -> Level.t -> bool
