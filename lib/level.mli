type t = int * kind

and kind = ..
(** The level type contains an integer priority and a kind type. *)

type kind += Fatal | Error | Warn | Info | Debug

(** {2 Constructed basic levels} *)

val fatal : t
(** Fatal level with priority 100. *)

val error : t
(** Error level with priority 90. *)

val warn : t
(** Warning level with priority 70. *)

val info : t
(** Information level with priority 20. *)

val debug : t
(** Debug level with priority 5. *)

(** {2 Helpers} *)

val priority : t -> int
val kind : t -> kind

(** {2 To/of functions} *)

val of_string : string -> t

(** {2 Pretty print} *)

val pp : Format.formatter -> int * kind -> unit [@@ocaml.toplevel_printer]
