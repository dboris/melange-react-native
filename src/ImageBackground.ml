(** ImageBackground - background image container *)

external make :
  source:Image.Source.t ->
  ?style:Style.t ->
  ?imageStyle:Style.t ->
  ?blurRadius:float ->
  ?resizeMode:[ `cover | `contain | `stretch | `repeat | `center ] ->
  ?children:React.element ->
  unit ->
  React.element = "ImageBackground"
[@@react.component] [@@mel.module "react-native"]
