module Log = Dolog.Make ()

let main () =
  Log.context.allowed_level_and_above <- Dolog.Level.debug;

  let pp_prefix =
    let open Dolog.Prefix_builder in
    make
      Combinator.
        [
          short_timestamp;
          string " ";
          application_name;
          string "(";
          level ~case:`Lower ();
          string "): ";
        ]
  in

  Log.set_application_name "hello";
  Log.set_prefix_builder pp_prefix;
  (* ... *)
  Log.error "something went wrong...";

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
