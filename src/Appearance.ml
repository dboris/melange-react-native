(** Appearance API - detect user's preferred color scheme *)

type colorScheme = [ `light | `dark ]

(** Get the current color scheme *)
external getColorScheme : unit -> colorScheme Js.Nullable.t = "getColorScheme"
[@@mel.module "react-native"] [@@mel.scope "Appearance"]

type subscription

type preferences = {
  colorScheme: colorScheme Js.Nullable.t;
}

(** Add listener for appearance changes *)
external addChangeListener : (preferences -> unit) -> subscription = "addChangeListener"
[@@mel.module "react-native"] [@@mel.scope "Appearance"]

(** Remove subscription *)
external remove : subscription -> unit = "remove" [@@mel.send]

(** Hook to get color scheme *)
external useColorScheme : unit -> colorScheme Js.Nullable.t = "useColorScheme"
[@@mel.module "react-native"]
