(** Settings - iOS NSUserDefaults / Android SharedPreferences *)

(** Get a value from settings *)
external get : string -> 'a Js.Nullable.t = "get"
[@@mel.module "react-native"] [@@mel.scope "Settings"]

(** Set values in settings. The object's keys will be used as setting keys *)
external set : < .. > Js.t -> unit = "set"
[@@mel.module "react-native"] [@@mel.scope "Settings"]

(** Register for change notifications. Returns subscription for removal *)
external watchKeys : string array -> (unit -> unit) -> int = "watchKeys"
[@@mel.module "react-native"] [@@mel.scope "Settings"]

(** Unregister a change subscription *)
external clearWatch : int -> unit = "clearWatch"
[@@mel.module "react-native"] [@@mel.scope "Settings"]
