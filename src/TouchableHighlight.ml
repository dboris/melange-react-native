(** TouchableHighlight - wrapper for making views respond to touches with highlight *)

external make :
  ?onPress:(Event.pressEvent -> unit) ->
  ?onPressIn:(Event.pressEvent -> unit) ->
  ?onPressOut:(Event.pressEvent -> unit) ->
  ?onLongPress:(Event.pressEvent -> unit) ->
  ?delayLongPress:float ->
  ?delayPressIn:float ->
  ?delayPressOut:float ->
  ?disabled:bool ->
  ?activeOpacity:float ->
  ?underlayColor:Color.t ->
  ?onShowUnderlay:(unit -> unit) ->
  ?onHideUnderlay:(unit -> unit) ->
  ?style:Style.t ->
  ?testID:string ->
  ?accessible:bool ->
  ?accessibilityLabel:string ->
  ?children:React.element ->
  unit ->
  React.element = "TouchableHighlight"
[@@react.component] [@@mel.module "react-native"]
