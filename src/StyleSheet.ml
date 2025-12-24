(** StyleSheet module - utilities for creating stylesheets *)

(** Thinnest line possible on the device *)
external hairlineWidth : float = "hairlineWidth"
[@@mel.module "react-native"] [@@mel.scope "StyleSheet"]

(** Absolute positioning style that fills the parent *)
external absoluteFill : Style.t = "absoluteFill"
[@@mel.module "react-native"] [@@mel.scope "StyleSheet"]

(** Same as absoluteFill but as an object *)
external absoluteFillObject : Style.t = "absoluteFillObject"
[@@mel.module "react-native"] [@@mel.scope "StyleSheet"]

(** Create an optimized stylesheet. Returns the same object for
    use with style props. *)
external create : 'a -> 'a = "create"
[@@mel.module "react-native"] [@@mel.scope "StyleSheet"]

(** Flatten an array of styles into one *)
external flatten : Style.t array -> Style.t = "flatten"
[@@mel.module "react-native"] [@@mel.scope "StyleSheet"]

(** Compose two styles into one *)
external compose : Style.t -> Style.t -> Style.t = "compose"
[@@mel.module "react-native"] [@@mel.scope "StyleSheet"]
