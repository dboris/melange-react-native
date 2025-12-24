(lang dune 3.9)

(name melange-react-native)

(using melange 0.1)

(generate_opam_files true)

(license MIT)

(authors "Boris D. <borisd@gmx.com>")

(maintainers "Boris D. <borisd@gmx.com>")

(homepage "https://github.com/dboris/melange-react-native")

(bug_reports "https://github.com/dboris/melange-react-native/issues")

(source (github dboris/melange-react-native))

(package
 (name melange-react-native)
 (synopsis "Melange bindings for React Native")
 (description "Bindings for React Native designed for use with MLX syntax")
 (depends
  (ocaml (>= 5.1))
  (melange (>= 4.0))
  (reason-react (>= 0.14))))

(dialect
 (name mlx)
 (implementation
  (extension mlx)
  (preprocess
   (run mlx-pp %{input-file}))))
