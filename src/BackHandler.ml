(** BackHandler API - detect hardware back button press on Android *)

type subscription

(** Add a listener for back button press. Return true to prevent default behavior. *)
external addEventListener : string -> (unit -> bool) -> subscription = "addEventListener"
[@@mel.module "react-native"] [@@mel.scope "BackHandler"]

(** Remove event listener *)
external removeEventListener : string -> (unit -> bool) -> unit = "removeEventListener"
[@@mel.module "react-native"] [@@mel.scope "BackHandler"]

(** Remove subscription *)
external remove : subscription -> unit = "remove" [@@mel.send]

(** Exit the app *)
external exitApp : unit -> unit = "exitApp"
[@@mel.module "react-native"] [@@mel.scope "BackHandler"]

(** Convenience function to add hardwareBackPress listener *)
let addBackPressListener callback = addEventListener "hardwareBackPress" callback
