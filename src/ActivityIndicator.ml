(** ActivityIndicator component - loading spinner *)

include NativeElement

type size = [ `small | `large ]

external make :
  ?ref:NativeElement.ref ->
  ?animating:bool ->
  ?color:Color.t ->
  ?size:size ->
  ?hidesWhenStopped:bool ->
  (* View props *)
  ?accessibilityLabel:string ->
  ?accessible:bool ->
  ?nativeID:string ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?style:Style.t ->
  ?testID:string ->
  unit ->
  React.element = "ActivityIndicator"
[@@react.component] [@@mel.module "react-native"]
