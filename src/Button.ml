(** Button component - basic button *)

include NativeElement

external make :
  ?ref:NativeElement.ref ->
  title:string ->
  onPress:(Event.pressEvent -> unit) ->
  ?accessibilityActions:Accessibility.actionInfo array ->
  ?accessibilityLabel:string ->
  ?accessibilityState:Accessibility.state ->
  ?accessible:bool ->
  ?color:Color.t ->
  ?disabled:bool ->
  ?hasTVPreferredFocus:bool ->
  ?nextFocusDown:int ->
  ?nextFocusForward:int ->
  ?nextFocusLeft:int ->
  ?nextFocusRight:int ->
  ?nextFocusUp:int ->
  ?onAccessibilityAction:(Accessibility.actionEvent -> unit) ->
  ?testID:string ->
  ?touchSoundDisabled:bool ->
  unit ->
  React.element = "Button"
[@@react.component] [@@mel.module "react-native"]
