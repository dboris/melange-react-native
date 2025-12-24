(** Animated API - performant animations *)

(** Animation result *)
module Animation = struct
  type t
  type endResult = { finished: bool }
  type endCallback = endResult -> unit

  external start : t -> ?endCallback:endCallback -> unit -> unit = "start" [@@mel.send]
  external stop : t -> unit = "stop" [@@mel.send]
  external reset : t -> unit = "reset" [@@mel.send]
end

(** Animated Value - scalar animated value *)
module Value = struct
  type t

  external create : float -> t = "Value"
  [@@mel.new] [@@mel.scope "Animated"] [@@mel.module "react-native"]

  external setValue : t -> float -> unit = "setValue" [@@mel.send]
  external setOffset : t -> float -> unit = "setOffset" [@@mel.send]
  external flattenOffset : t -> unit = "flattenOffset" [@@mel.send]
  external extractOffset : t -> unit = "extractOffset" [@@mel.send]

  external addListener : t -> (< value: float > Js.t -> unit) -> string = "addListener" [@@mel.send]
  external removeListener : t -> string -> unit = "removeListener" [@@mel.send]
  external removeAllListeners : t -> unit = "removeAllListeners" [@@mel.send]

  external stopAnimation : t -> ?callback:(float -> unit) -> unit -> unit = "stopAnimation" [@@mel.send]
  external resetAnimation : t -> ?callback:(float -> unit) -> unit -> unit = "resetAnimation" [@@mel.send]
end

(** Animated ValueXY - 2D animated value *)
module ValueXY = struct
  type t
  type xy = < x: float; y: float > Js.t

  external create : xy -> t = "ValueXY"
  [@@mel.new] [@@mel.scope "Animated"] [@@mel.module "react-native"]

  external x : t -> Value.t = "x" [@@mel.get]
  external y : t -> Value.t = "y" [@@mel.get]

  external setValue : t -> xy -> unit = "setValue" [@@mel.send]
  external setOffset : t -> xy -> unit = "setOffset" [@@mel.send]
  external flattenOffset : t -> unit = "flattenOffset" [@@mel.send]
  external extractOffset : t -> unit = "extractOffset" [@@mel.send]

  external addListener : t -> (xy -> unit) -> string = "addListener" [@@mel.send]
  external removeListener : t -> string -> unit = "removeListener" [@@mel.send]
  external removeAllListeners : t -> unit = "removeAllListeners" [@@mel.send]

  external stopAnimation : t -> ?callback:(xy -> unit) -> unit -> unit = "stopAnimation" [@@mel.send]
  external resetAnimation : t -> ?callback:(xy -> unit) -> unit -> unit = "resetAnimation" [@@mel.send]

  external getLayout : t -> < left: Value.t; top: Value.t > Js.t = "getLayout" [@@mel.send]
  external getTranslateTransform : t -> Js.Json.t array = "getTranslateTransform" [@@mel.send]
end

(** Timing animation config *)
type timingConfig

external timingConfig :
  toValue:float ->
  ?duration:float ->
  ?delay:float ->
  ?easing:Easing.t ->
  ?useNativeDriver:bool ->
  unit ->
  timingConfig = "" [@@mel.obj]

external timing : Value.t -> timingConfig -> Animation.t = "timing"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

(** Spring animation config *)
type springConfig

external springConfig :
  toValue:float ->
  ?useNativeDriver:bool ->
  ?friction:float ->
  ?tension:float ->
  ?speed:float ->
  ?bounciness:float ->
  ?stiffness:float ->
  ?damping:float ->
  ?mass:float ->
  ?delay:float ->
  ?overshootClamping:bool ->
  ?restDisplacementThreshold:float ->
  ?restSpeedThreshold:float ->
  unit ->
  springConfig = "" [@@mel.obj]

external spring : Value.t -> springConfig -> Animation.t = "spring"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

(** Decay animation config *)
type decayConfig

external decayConfig :
  velocity:float ->
  ?useNativeDriver:bool ->
  ?deceleration:float ->
  unit ->
  decayConfig = "" [@@mel.obj]

external decay : Value.t -> decayConfig -> Animation.t = "decay"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

(** Composition *)
external delay : float -> Animation.t = "delay"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external sequence : Animation.t array -> Animation.t = "sequence"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external parallel : Animation.t array -> Animation.t = "parallel"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external stagger : float -> Animation.t array -> Animation.t = "stagger"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external loop : Animation.t -> Animation.t = "loop"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

type loopConfig

external loopConfig :
  ?iterations:int ->
  ?resetBeforeIteration:bool ->
  unit ->
  loopConfig = "" [@@mel.obj]

external loopWithConfig : Animation.t -> loopConfig -> Animation.t = "loop"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

(** Interpolation *)
type interpolationConfig

external interpolationConfig :
  inputRange:float array ->
  outputRange:float array ->
  ?extrapolate:[ `extend | `clamp | `identity ] ->
  ?extrapolateLeft:[ `extend | `clamp | `identity ] ->
  ?extrapolateRight:[ `extend | `clamp | `identity ] ->
  unit ->
  interpolationConfig = "" [@@mel.obj]

external interpolate : Value.t -> interpolationConfig -> Value.t = "interpolate" [@@mel.send]

(** Operations *)
external add : Value.t -> Value.t -> Value.t = "add"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external subtract : Value.t -> Value.t -> Value.t = "subtract"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external multiply : Value.t -> Value.t -> Value.t = "multiply"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external divide : Value.t -> Value.t -> Value.t = "divide"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external modulo : Value.t -> float -> Value.t = "modulo"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

external diffClamp : Value.t -> float -> float -> Value.t = "diffClamp"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

(** Animated components *)
module View = struct
  external make :
    ?style:Style.t ->
    ?children:React.element ->
    unit ->
    React.element = "View"
  [@@react.component] [@@mel.module "react-native"] [@@mel.scope "Animated"]
end

module Text = struct
  external make :
    ?style:Style.t ->
    ?children:React.element ->
    unit ->
    React.element = "Text"
  [@@react.component] [@@mel.module "react-native"] [@@mel.scope "Animated"]
end

module Image = struct
  external make :
    source:Image.Source.t ->
    ?style:Style.t ->
    ?resizeMode:[ `cover | `contain | `stretch | `repeat | `center ] ->
    unit ->
    React.element = "Image"
  [@@react.component] [@@mel.module "react-native"] [@@mel.scope "Animated"]
end

module ScrollView = struct
  external make :
    ?style:Style.t ->
    ?contentContainerStyle:Style.t ->
    ?onScroll:(Event.scrollEvent -> unit) ->
    ?scrollEventThrottle:int ->
    ?children:React.element ->
    unit ->
    React.element = "ScrollView"
  [@@react.component] [@@mel.module "react-native"] [@@mel.scope "Animated"]
end

(** Create custom animated component *)
external createAnimatedComponent :
  'props React.component -> 'props React.component = "createAnimatedComponent"
[@@mel.module "react-native"] [@@mel.scope "Animated"]

(** Hook to create animated value *)
external useAnimatedValue : float -> Value.t = "useAnimatedValue"
[@@mel.module "react-native"]

(** Style prop conversion - use these to pass animated values to style props *)
module StyleProp = struct
  external float : Value.t -> float = "%identity"
  external size : Value.t -> Style.size = "%identity"
  external margin : Value.t -> Style.margin = "%identity"
  external color : Value.t -> Color.t = "%identity"
end

(** Convenience function to start an animation *)
let start ?endCallback anim = Animation.start anim ?endCallback ()
let stop = Animation.stop
let reset = Animation.reset
