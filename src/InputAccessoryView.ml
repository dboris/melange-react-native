(** InputAccessoryView - iOS keyboard accessory view *)

type backgroundColor = Color.t

external make :
  ?nativeID:string ->
  ?backgroundColor:backgroundColor ->
  ?style:Style.t ->
  ?children:React.element ->
  unit ->
  React.element = "InputAccessoryView"
[@@react.component] [@@mel.module "react-native"]
