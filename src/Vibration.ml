(** Vibration API - control device vibration *)

(** Vibrate for the default duration *)
external vibrate : unit -> unit = "vibrate"
[@@mel.module "react-native"] [@@mel.scope "Vibration"]

(** Vibrate with a pattern. On iOS, pass just duration. On Android, pass array of [wait, vibrate, wait, vibrate...] *)
external vibrateWithPattern : float array -> ?repeat:bool -> unit -> unit = "vibrate"
[@@mel.module "react-native"] [@@mel.scope "Vibration"]

(** Cancel any ongoing vibration *)
external cancel : unit -> unit = "cancel"
[@@mel.module "react-native"] [@@mel.scope "Vibration"]
