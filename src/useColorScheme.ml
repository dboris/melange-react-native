(** useColorScheme hook - detect light/dark mode *)

type colorScheme = [ `light | `dark ]

(** Hook that returns the current color scheme.
    Returns null if the color scheme could not be determined. *)
external useColorScheme : unit -> colorScheme Js.Nullable.t = "useColorScheme"
[@@mel.module "react-native"]
