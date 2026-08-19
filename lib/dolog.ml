module Level = Level
module Prefix_builder = Prefix_builder
module Context = Context
module Color = Color

module Make () = struct
  let context = Context.make ()
  let pp_prefix : Prefix_builder.printer ref = ref Prefix_builder.default
  let sink_formatter = ref Format.std_formatter

  let set_prefix_builder builder = pp_prefix := builder

  and set_prefix_string prefix =
    pp_prefix := fun _ ppf _ -> Format.pp_print_string ppf prefix

  and set_output_formatter fmt = sink_formatter := fmt
  and set_color enable = context.color_enabled <- enable

  and set_allowed_level_and_above level =
    context.allowed_level_and_above <- level

  and set_application_name name = context.application_name <- Some name

  let log level fmt =
    if Context.is_allowed_level_and_above context level then (
      !pp_prefix context !sink_formatter level;
      Format.fprintf !sink_formatter (fmt ^^ "\n%!"))
    else Format.ifprintf !sink_formatter (fmt ^^ "\n%!")

  let fatal fmt = log Level.fatal fmt
  let error fmt = log Level.error fmt
  let warn fmt = log Level.warn fmt
  let info fmt = log Level.info fmt
  let debug fmt = log Level.debug fmt
end
