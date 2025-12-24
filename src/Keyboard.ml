(** Keyboard API - keyboard visibility and events *)

type screenRect = {
  screenX: float;
  screenY: float;
  width: float;
  height: float;
}

type keyboardEvent = {
  duration: float;
  endCoordinates: screenRect;
  startCoordinates: screenRect;
}

type eventType =
  [ `keyboardWillShow
  | `keyboardDidShow
  | `keyboardWillHide
  | `keyboardDidHide
  | `keyboardWillChangeFrame
  | `keyboardDidChangeFrame ]

type subscription

(** Add keyboard event listener *)
external addListener : eventType -> (keyboardEvent -> unit) -> subscription = "addListener"
[@@mel.module "react-native"] [@@mel.scope "Keyboard"]

(** Remove all listeners for an event type *)
external removeAllListeners : eventType -> unit = "removeAllListeners"
[@@mel.module "react-native"] [@@mel.scope "Keyboard"]

(** Dismiss the keyboard *)
external dismiss : unit -> unit = "dismiss"
[@@mel.module "react-native"] [@@mel.scope "Keyboard"]

(** Check if keyboard is visible *)
external isVisible : unit -> bool = "isVisible"
[@@mel.module "react-native"] [@@mel.scope "Keyboard"]

(** Remove subscription *)
external removeSubscription : subscription -> unit = "remove" [@@mel.send]
