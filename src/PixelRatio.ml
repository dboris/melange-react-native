(** PixelRatio API - access device pixel density *)

(** The device pixel ratio *)
external get : unit -> float = "get"
[@@mel.module "react-native"] [@@mel.scope "PixelRatio"]

(** The font scale (user's preferred text size) *)
external getFontScale : unit -> float = "getFontScale"
[@@mel.module "react-native"] [@@mel.scope "PixelRatio"]

(** Convert layout size to pixel size *)
external getPixelSizeForLayoutSize : float -> float = "getPixelSizeForLayoutSize"
[@@mel.module "react-native"] [@@mel.scope "PixelRatio"]

(** Round layout size to nearest pixel boundary *)
external roundToNearestPixel : float -> float = "roundToNearestPixel"
[@@mel.module "react-native"] [@@mel.scope "PixelRatio"]
