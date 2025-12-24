(** LayoutAnimation API - automatically animate layout changes *)

type animationType = [ `spring | `linear | `easeInEaseOut | `easeIn | `easeOut | `keyboard ]

type property = [ `opacity | `scaleX | `scaleXY | `scaleY ]

type animConfig

external animConfig :
  ?duration:float ->
  ?delay:float ->
  ?springDamping:float ->
  ?initialVelocity:float ->
  ?type_:animationType ->
  ?property:property ->
  unit ->
  animConfig = "" [@@mel.obj]

type config

external config :
  duration:float ->
  ?create:animConfig ->
  ?update:animConfig ->
  ?delete:animConfig ->
  unit ->
  config = "" [@@mel.obj]

(** Configure the next layout change to be animated *)
external configureNext : config -> unit = "configureNext"
[@@mel.module "react-native"] [@@mel.scope "LayoutAnimation"]

external configureNextWithCallback : config -> (unit -> unit) -> unit = "configureNext"
[@@mel.module "react-native"] [@@mel.scope "LayoutAnimation"]

(** Preset configurations *)
module Presets = struct
  external easeInEaseOut : config = "easeInEaseOut"
  [@@mel.module "react-native"] [@@mel.scope "LayoutAnimation", "Presets"]

  external linear : config = "linear"
  [@@mel.module "react-native"] [@@mel.scope "LayoutAnimation", "Presets"]

  external spring : config = "spring"
  [@@mel.module "react-native"] [@@mel.scope "LayoutAnimation", "Presets"]
end
