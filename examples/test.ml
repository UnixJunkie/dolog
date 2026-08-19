module Log = Dolog.Make ()

let () =
  Log.context.allowed_level_and_above <- Dolog.Level.debug;

  Log.fatal "%s" "Look";
  Log.error "%s" "like";
  Log.warn "%s" "it is";
  Log.info "%s" "starting";
  Log.debug "%s" "to be useful ! (^-^) w/ colors";

  Log.context.color_enabled <- false;

  Log.fatal "%s" "Look";
  Log.error "%s" "like";
  Log.warn "%s" "it is";
  Log.info "%s" "starting";
  Log.debug "%s" "to be useful ! (^-^) black and white";
  Log.context.color_enabled <- true;

  Log.fatal "%s" "Look";
  Log.error "%s" "like";
  Log.warn "%s" "it is";
  Log.info "%s" "starting";
  Log.debug "%s" "to be useful ! (^-^) short w/ colors";
  Log.context.color_enabled <- true;

  Log.fatal "%s" "Look";
  Log.error "%s" "like";
  Log.warn "%s" "it is";
  Log.info "%s" "starting";
  Log.debug "%s" "to be useful ! (^-^) short black and white";
  Unix.sleepf 0.1;
  Log.debug "%s" "0.1s later"
