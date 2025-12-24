(** AppState API - app foreground/background state *)

type t = [ `active | `background | `inactive | `unknown | `extension ]

(** Current app state *)
external currentState : t = "currentState"
[@@mel.scope "AppState"] [@@mel.module "react-native"]

type subscription

(** Add listener for state changes *)
external addEventListener : [ `change ] -> (t -> unit) -> subscription = "addEventListener"
[@@mel.scope "AppState"] [@@mel.module "react-native"]

(** Add listener for focus event (iOS) *)
external addFocusListener : [ `focus ] -> (unit -> unit) -> subscription = "addEventListener"
[@@mel.scope "AppState"] [@@mel.module "react-native"]

(** Add listener for blur event (iOS) *)
external addBlurListener : [ `blur ] -> (unit -> unit) -> subscription = "addEventListener"
[@@mel.scope "AppState"] [@@mel.module "react-native"]

(** Add listener for memory warning *)
external addMemoryWarningListener : [ `memoryWarning ] -> (unit -> unit) -> subscription = "addEventListener"
[@@mel.scope "AppState"] [@@mel.module "react-native"]

(** Remove subscription *)
external removeSubscription : subscription -> unit = "remove" [@@mel.send]
