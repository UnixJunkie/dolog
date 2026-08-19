(lang dune 3.6)

(name dolog)

(version 7.0.0)

(generate_opam_files true)

(source
 (github UnixJunkie/dolog))

(authors "Francois Berenger <unixjunkie@sdf.org>")

(maintainers "Francois Berenger <unixjunkie@sdf.org>")

(license BSD-3-Clause)

(package
 (name dolog)
 (synopsis "A dumb OCaml logger")
 (description "Very simple lazy logging library with optional colors")
 (depends
  (ocaml
   (>= 4.14))))
