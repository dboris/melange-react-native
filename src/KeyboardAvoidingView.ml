(** KeyboardAvoidingView component - automatically adjust view when keyboard appears *)

type behavior = [ `height | `position | `padding ]

external make :
  ?behavior:behavior ->
  ?contentContainerStyle:Style.t ->
  ?enabled:bool ->
  ?keyboardVerticalOffset:float ->
  (* View props *)
  ?accessibilityLabel:string ->
  ?accessible:bool ->
  ?hitSlop:View.edgeInsets ->
  ?nativeID:string ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?pointerEvents:([ `auto | `none | `boxNone [@mel.as "box-none"] | `boxOnly [@mel.as "box-only"] ] [@mel.string]) ->
  ?style:Style.t ->
  ?testID:string ->
  ?children:React.element ->
  unit ->
  React.element = "KeyboardAvoidingView"
[@@react.component] [@@mel.module "react-native"]
