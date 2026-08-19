(** The module combines various functions to create a prefix printer.

    {b Example}

    {[
    let pp_prefix =
      let open Dolog.Prefix_builder in
      make Combinator.[string "dolog:"; short_level; string ": "]
    in
    (* dolog:I: Hello from Dolog! *)
    ]} *)

type printer = Context.t -> Format.formatter -> Level.t -> unit

(** {2 Combinator} *)

module Combinator : sig
  type t = Context.t -> Format.formatter -> Level.t -> unit

  (** {3 Levels} *)

  val level' : pp_level:(Format.formatter -> Level.t -> unit) -> t
  val level : t
  val level_lower : t
  val short_level : t

  (** {3 Application options} *)

  val application_name : t

  (** {3 Strings and colors} *)

  val string : string -> t
  val color : Color.t -> t list -> t

  (** {3 Time} *)

  (** localtime is used to date events, _not_ GMT, BEWARE SCIENTIST *)

  val timestamp : t
  val short_timestamp : t
end

(** {2 Construction} *)

val make : Combinator.t list -> printer
val default : printer

(** {2 Utility printers} *)

val pp_level_short : Format.formatter -> Level.t -> unit
val pp_level : Format.formatter -> Level.t -> unit
val pp_level_lower : Format.formatter -> Level.t -> unit
val color_of_level_kind : Level.t -> Color.t
