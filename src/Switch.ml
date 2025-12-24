(** Switch component - toggle switch *)

type trackColor

external trackColor :
  ?true_:Color.t ->
  ?false_:Color.t ->
  unit ->
  trackColor = "" [@@mel.obj]

external make :
  ?value:bool ->
  ?onValueChange:(bool -> unit) ->
  ?disabled:bool ->
  ?trackColor:trackColor ->
  ?thumbColor:Color.t ->
  ?ios_backgroundColor:Color.t ->
  (* View props *)
  ?accessibilityLabel:string ->
  ?accessible:bool ->
  ?nativeID:string ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?style:Style.t ->
  ?testID:string ->
  unit ->
  React.element = "Switch"
[@@react.component] [@@mel.module "react-native"]
