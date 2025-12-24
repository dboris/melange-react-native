(** TouchableWithoutFeedback - wrapper for making views respond to touches without feedback *)

external make :
  ?onPress:(Event.pressEvent -> unit) ->
  ?onPressIn:(Event.pressEvent -> unit) ->
  ?onPressOut:(Event.pressEvent -> unit) ->
  ?onLongPress:(Event.pressEvent -> unit) ->
  ?delayLongPress:float ->
  ?delayPressIn:float ->
  ?delayPressOut:float ->
  ?disabled:bool ->
  ?testID:string ->
  ?accessible:bool ->
  ?accessibilityLabel:string ->
  ?children:React.element ->
  unit ->
  React.element = "TouchableWithoutFeedback"
[@@react.component] [@@mel.module "react-native"]
