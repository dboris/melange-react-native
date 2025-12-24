(** StatusBar component - control the app status bar *)

(** Use "default", "light-content", or "dark-content" *)
type barStyle = string

type showHideTransition = [ `fade | `none | `slide ]

external make :
  ?animated:bool ->
  ?barStyle:barStyle ->
  ?hidden:bool ->
  ?backgroundColor:string ->
  ?translucent:bool ->
  ?networkActivityIndicatorVisible:bool ->
  ?showHideTransition:showHideTransition ->
  unit ->
  React.element = "StatusBar"
[@@react.component] [@@mel.module "react-native"]

(** Bar style constants *)
let barStyleDefault = "default"
let barStyleLightContent = "light-content"
let barStyleDarkContent = "dark-content"

(** Imperative API *)

external setHidden : bool -> showHideTransition -> unit = "setHidden"
[@@mel.module "react-native"] [@@mel.scope "StatusBar"]

external setBarStyle : barStyle -> bool -> unit = "setBarStyle"
[@@mel.module "react-native"] [@@mel.scope "StatusBar"]

external setNetworkActivityIndicatorVisible : bool -> unit = "setNetworkActivityIndicatorVisible"
[@@mel.module "react-native"] [@@mel.scope "StatusBar"]

external setBackgroundColor : Color.t -> bool -> unit = "setBackgroundColor"
[@@mel.module "react-native"] [@@mel.scope "StatusBar"]

external setTranslucent : bool -> unit = "setTranslucent"
[@@mel.module "react-native"] [@@mel.scope "StatusBar"]

(** Android only: current status bar height *)
external currentHeight : float Js.Nullable.t = "currentHeight"
[@@mel.module "react-native"] [@@mel.scope "StatusBar"]
