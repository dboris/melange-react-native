(** TouchableNativeFeedback - Android native touch feedback *)

type background

module Background = struct
  external selectableBackground : unit -> background = "SelectableBackground"
  [@@mel.module "react-native"] [@@mel.scope "TouchableNativeFeedback"]

  external selectableBackgroundBorderless : unit -> background = "SelectableBackgroundBorderless"
  [@@mel.module "react-native"] [@@mel.scope "TouchableNativeFeedback"]

  external ripple : string -> bool -> background = "Ripple"
  [@@mel.module "react-native"] [@@mel.scope "TouchableNativeFeedback"]

  external canUseNativeForeground : unit -> bool = "canUseNativeForeground"
  [@@mel.module "react-native"] [@@mel.scope "TouchableNativeFeedback"]
end

external make :
  ?onPress:(Event.pressEvent -> unit) ->
  ?onPressIn:(Event.pressEvent -> unit) ->
  ?onPressOut:(Event.pressEvent -> unit) ->
  ?onLongPress:(Event.pressEvent -> unit) ->
  ?delayLongPress:float ->
  ?delayPressIn:float ->
  ?delayPressOut:float ->
  ?disabled:bool ->
  ?background:background ->
  ?useForeground:bool ->
  ?testID:string ->
  ?accessible:bool ->
  ?accessibilityLabel:string ->
  ?children:React.element ->
  unit ->
  React.element = "TouchableNativeFeedback"
[@@react.component] [@@mel.module "react-native"]
