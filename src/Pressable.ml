(** Pressable component - modern touchable with interaction state *)

include NativeElement

type rippleConfig

external rippleConfig :
  ?borderless:bool ->
  ?color:Color.t ->
  ?foreground:bool ->
  ?radius:float ->
  unit ->
  rippleConfig = "" [@@mel.obj]

type interactionState = {
  pressed: bool;
  hovered: bool option;
  focused: bool option;
}

external make :
  ?ref:NativeElement.ref ->
  (* Pressable props *)
  ?android_disableSound:bool ->
  ?android_ripple:rippleConfig ->
  ?children:(interactionState -> React.element) ->
  ?delayLongPress:int ->
  ?disabled:bool ->
  ?hitSlop:View.edgeInsets ->
  ?onBlur:(Event.targetEvent -> unit) ->
  ?onFocus:(Event.targetEvent -> unit) ->
  ?onHoverIn:(React.Event.Mouse.t -> unit) ->
  ?onHoverOut:(React.Event.Mouse.t -> unit) ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?onLongPress:(Event.pressEvent -> unit) ->
  ?onPress:(Event.pressEvent -> unit) ->
  ?onPressIn:(Event.pressEvent -> unit) ->
  ?onPressOut:(Event.pressEvent -> unit) ->
  ?pressRetentionOffset:View.edgeInsets ->
  ?style:(interactionState -> Style.t) ->
  ?testID:string ->
  ?testOnly_pressed:bool ->
  ?unstable_pressDelay:int ->
  (* Accessibility props *)
  ?accessibilityActions:Accessibility.actionInfo array ->
  ?accessibilityElementsHidden:bool ->
  ?accessibilityHint:string ->
  ?accessibilityIgnoresInvertColors:bool ->
  ?accessibilityLabel:string ->
  ?accessibilityLiveRegion:Accessibility.liveRegion ->
  ?accessibilityRole:Accessibility.role ->
  ?accessibilityState:Accessibility.state ->
  ?accessibilityValue:Accessibility.value ->
  ?accessibilityViewIsModal:bool ->
  ?accessible:bool ->
  ?focusable:bool ->
  ?importantForAccessibility:([ `auto | `yes | `no | `noHideDescendants [@mel.as "no-hide-descendants"] ] [@mel.string]) ->
  unit ->
  React.element = "Pressable"
[@@react.component] [@@mel.module "react-native"]
