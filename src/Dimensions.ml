(** Dimensions module - get screen and window dimensions *)

type displayMetrics = {
  width: float;
  height: float;
  scale: float;
  fontScale: float;
}

type handler = {
  screen: displayMetrics;
  window: displayMetrics;
}

(** Get dimensions for window or screen *)
external get : [ `window | `screen ] -> displayMetrics = "get"
[@@mel.module "react-native"] [@@mel.scope "Dimensions"]

type subscription

(** Add event listener for dimension changes *)
external addEventListener : [ `change ] -> (handler -> unit) -> subscription = "addEventListener"
[@@mel.module "react-native"] [@@mel.scope "Dimensions"]

(** Remove event subscription *)
external removeSubscription : subscription -> unit = "remove" [@@mel.send]

(** Hook to get window dimensions reactively *)
external useWindowDimensions : unit -> displayMetrics = "useWindowDimensions"
[@@mel.module "react-native"]
