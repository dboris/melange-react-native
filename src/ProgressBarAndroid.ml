(** ProgressBarAndroid - Android progress bar *)

external make :
  ?animating:bool ->
  ?color:Color.t ->
  ?indeterminate:bool ->
  ?progress:float ->
  ?styleAttr:[ `Horizontal | `Normal | `Small | `Large | `Inverse | `SmallInverse | `LargeInverse ] ->
  ?testID:string ->
  ?style:Style.t ->
  ?accessibilityLabel:string ->
  unit ->
  React.element = "ProgressBarAndroid"
[@@react.component] [@@mel.module "react-native"]
