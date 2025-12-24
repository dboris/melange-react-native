(** Clipboard API - read and write to system clipboard
    Note: This is deprecated in favor of @react-native-clipboard/clipboard *)

(** Get clipboard content *)
external getString : unit -> string Js.Promise.t = "getString"
[@@mel.module "react-native"] [@@mel.scope "Clipboard"]

(** Set clipboard content *)
external setString : string -> unit = "setString"
[@@mel.module "react-native"] [@@mel.scope "Clipboard"]

(** Check if clipboard has string content (iOS only) *)
external hasString : unit -> bool Js.Promise.t = "hasString"
[@@mel.module "react-native"] [@@mel.scope "Clipboard"]
