module Log = Dolog.Make ()

let main () =
  Log.context.allowed_level_and_above <- Dolog.Level.debug;

  Log.fatal "%s" " ===== PRINTF-LIKE MESSAGES ===== ";

  Log.fatal "%s" "Look";
  Log.error "%s" "like";
  Log.warn "%s" "it is";
  Log.info "%s" "starting";
  Log.context.color_enabled <- true;
  Log.debug "%s" "to be useful ! (^-^)";

  Log.set_prefix_string " DAFT ";

  Log.fatal "%s" "hello";
  Log.error "%s" "hello";
  Log.warn "%s" "hello";

  Log.set_prefix_string "";
  Log.info "%s" "hello";
  Log.debug "%s" "hello"

let () = main ()
