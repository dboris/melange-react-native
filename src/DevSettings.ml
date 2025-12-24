(** DevSettings - Development settings API *)

(** Add a custom menu item to the dev menu (dev builds only) *)
external addMenuItem : string -> (unit -> unit) -> unit = "addMenuItem"
[@@mel.module "react-native"] [@@mel.scope "DevSettings"]

(** Reload the app (dev builds only) *)
external reload : unit -> unit = "reload"
[@@mel.module "react-native"] [@@mel.scope "DevSettings"]
