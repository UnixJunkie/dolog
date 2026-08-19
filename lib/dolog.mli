(** A minimalistic and lazy logger for console applications with optional
    colorization of log levels and user-defined prefixes for log messages.

    {b Example}

    {[
    module Log = Dolog.Make ()

    let () = Log.info "Hello from Dolog!"
    ]} *)

module Level = Level

(** {2 Construct a logger state} *)

module Make : () -> sig
  val context : Context.t
  val log : Level.t -> ('a, Format.formatter, unit) format -> 'a
  val fatal : ('a, Format.formatter, unit) format -> 'a
  val error : ('a, Format.formatter, unit) format -> 'a
  val warn : ('a, Format.formatter, unit) format -> 'a
  val info : ('a, Format.formatter, unit) format -> 'a
  val debug : ('a, Format.formatter, unit) format -> 'a

  (** {2 Change the logger state settings} *)

  val set_prefix_builder : Prefix_builder.printer -> unit
  val set_prefix_string : string -> unit
  val set_output_formatter : Format.formatter -> unit
  val set_color : bool -> unit
  val set_allowed_level_and_above : Level.t -> unit
  val set_application_name : string -> unit
end

(** {2 Prefix builder's modules} *)

module Prefix_builder = Prefix_builder
module Context = Context
module Color = Color
