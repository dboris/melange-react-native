(** ToastAndroid - Android-only toast notifications *)

(** Duration constants *)
type duration

external short : duration = "SHORT"
[@@mel.module "react-native"] [@@mel.scope "ToastAndroid"]

external long : duration = "LONG"
[@@mel.module "react-native"] [@@mel.scope "ToastAndroid"]

(** Gravity constants *)
type gravity

external top : gravity = "TOP"
[@@mel.module "react-native"] [@@mel.scope "ToastAndroid"]

external bottom : gravity = "BOTTOM"
[@@mel.module "react-native"] [@@mel.scope "ToastAndroid"]

external center : gravity = "CENTER"
[@@mel.module "react-native"] [@@mel.scope "ToastAndroid"]

(** Show a toast message *)
external show : string -> duration -> unit = "show"
[@@mel.module "react-native"] [@@mel.scope "ToastAndroid"]

(** Show a toast message with gravity *)
external showWithGravity : string -> duration -> gravity -> unit = "showWithGravity"
[@@mel.module "react-native"] [@@mel.scope "ToastAndroid"]

(** Show a toast message with gravity and offset *)
external showWithGravityAndOffset :
  string -> duration -> gravity -> xOffset:float -> yOffset:float -> unit = "showWithGravityAndOffset"
[@@mel.module "react-native"] [@@mel.scope "ToastAndroid"]
