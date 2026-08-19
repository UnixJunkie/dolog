# dolog

A minimalistic and lazy logger for console applications with optional colorization of log levels and user-defined prefixes for log messages.

## Quick start

You can install the `dolog` library using the [OPAM] package manager or any other method you prefer.
If you are using [Dune], add the `dolog` library to your dependencies.

Here is a simple example of how to use the `dolog` library:
```ocaml
module Log = Dolog.Make ()

let () =
  Log.set_allowed_level_and_above Dolog.Level.debug;

  Log.fatal "%s" "Look";
  Log.error "%s" "like";
  Log.warn "%s" "it is";
  Log.info "%s" "starting";
  Log.debug "%s" "to be useful ! (^-^) w/ colors"
```
```
2026-08-19 17:02:05.334 FATAL: Look
2026-08-19 17:02:05.334 ERR: like
2026-08-19 17:02:05.334 WARN: it is  3
2026-08-19 17:02:05.334 INFO: starting
2026-08-19 17:02:05.335 DEBUG: to be useful ! (^-^) w/ colors
```
By default, the output is automatically colored if the output is to a terminal or console.

For more details, see [API references](https://ocaml.org/p/dolog/latest/doc/index.html) and [`examples/`](./examples/) directory.

### Prefix building

If you want to customize the prefix of your logging messages, you should use the `Dolog.Prefix_builder` module, which contains an easy-to-use combinator for building your custom prefix.

An example:
```ocaml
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
Log.error "something went wrong..."
```
```
17:15:57.98 hello(err): something went wrong...
```

## License

The project is licensed under the [BSD-3-Clause](./LICENSE) license. Just use it and enjoy yourself without fear. We are always open to pull requests!


[OPAM]: https://opam.ocaml.org/
[Dune]: https://dune.build