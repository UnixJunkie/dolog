type t = {
  mutable color_enabled : bool;
  mutable allowed_level_and_above : Level.t;
  mutable application_name : string option;
}

let make ?color_enabled ?application_name
    ?(allowed_level_and_above = Level.Info) () =
  {
    color_enabled = Option.value ~default:Unix.(isatty stdout) color_enabled;
    allowed_level_and_above;
    application_name;
  }

let is_allowed_level_and_above { allowed_level_and_above; _ } level =
  match Level.compare level allowed_level_and_above with
  | 1 | 0 -> true
  | _ -> false
