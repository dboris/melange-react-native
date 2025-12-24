(** PanResponder API - handle gesture recognition *)

type gestureState = {
  stateID: float;
  moveX: float;
  moveY: float;
  x0: float;
  y0: float;
  dx: float;
  dy: float;
  vx: float;
  vy: float;
  numberActiveTouches: int;
}

type t

type panHandlers

(** Config for PanResponder.create *)
type config

external config :
  ?onStartShouldSetPanResponder:(Event.pressEvent -> gestureState -> bool) ->
  ?onStartShouldSetPanResponderCapture:(Event.pressEvent -> gestureState -> bool) ->
  ?onMoveShouldSetPanResponder:(Event.pressEvent -> gestureState -> bool) ->
  ?onMoveShouldSetPanResponderCapture:(Event.pressEvent -> gestureState -> bool) ->
  ?onPanResponderGrant:(Event.pressEvent -> gestureState -> unit) ->
  ?onPanResponderStart:(Event.pressEvent -> gestureState -> unit) ->
  ?onPanResponderMove:(Event.pressEvent -> gestureState -> unit) ->
  ?onPanResponderEnd:(Event.pressEvent -> gestureState -> unit) ->
  ?onPanResponderRelease:(Event.pressEvent -> gestureState -> unit) ->
  ?onPanResponderReject:(Event.pressEvent -> gestureState -> unit) ->
  ?onPanResponderTerminate:(Event.pressEvent -> gestureState -> unit) ->
  ?onPanResponderTerminationRequest:(Event.pressEvent -> gestureState -> bool) ->
  ?onShouldBlockNativeResponder:(Event.pressEvent -> gestureState -> bool) ->
  unit ->
  config = "" [@@mel.obj]

external create : config -> t = "create"
[@@mel.module "react-native"] [@@mel.scope "PanResponder"]

external panHandlers : t -> panHandlers = "panHandlers" [@@mel.get]

(** Spread pan handlers onto a View *)
external spread : panHandlers -> 'a = "%identity"
