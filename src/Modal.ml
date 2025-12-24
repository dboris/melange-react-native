(** Modal component - presents content above an enclosing view *)

include NativeElement

type animationType = [ `none | `slide | `fade ]

type presentationStyle =
  [ `fullScreen | `pageSheet | `formSheet | `overFullScreen ]

(** Use string values directly for orientations that need dashes:
    "landscape", "landscape-left", "landscape-right", "portrait", "portrait-upside-down" *)
type orientation = string

type orientationChangeEventPayload = {
  orientation: string;
}

type orientationChangeEvent = < nativeEvent: orientationChangeEventPayload > Js.t

external make :
  ?ref:NativeElement.ref ->
  ?visible:bool ->
  ?animationType:animationType ->
  ?transparent:bool ->
  ?presentationStyle:presentationStyle ->
  ?supportedOrientations:orientation array ->
  ?onRequestClose:(unit -> unit) ->
  ?onShow:(unit -> unit) ->
  ?onDismiss:(unit -> unit) ->
  ?onOrientationChange:(orientationChangeEvent -> unit) ->
  ?hardwareAccelerated:bool ->
  ?statusBarTranslucent:bool ->
  ?backdropColor:Color.t ->
  ?children:React.element ->
  unit ->
  React.element = "Modal"
[@@react.component] [@@mel.module "react-native"]

(** Orientation constants *)
let landscape = "landscape"
let landscapeLeft = "landscape-left"
let landscapeRight = "landscape-right"
let portrait = "portrait"
let portraitUpsideDown = "portrait-upside-down"
