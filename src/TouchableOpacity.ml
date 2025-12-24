(** TouchableOpacity component - touch with opacity feedback *)

include NativeElement

external make :
  ?ref:NativeElement.ref ->
  (* TouchableOpacity specific props *)
  ?activeOpacity:float ->
  ?focusedOpacity:float ->
  ?hasTVPreferredFocus:bool ->
  (* TouchableWithoutFeedback props *)
  ?accessible:bool ->
  ?accessibilityElementsHidden:bool ->
  ?accessibilityHint:string ->
  ?accessibilityIgnoresInvertColors:bool ->
  ?accessibilityLabel:string ->
  ?accessibilityLiveRegion:Accessibility.liveRegion ->
  ?accessibilityRole:Accessibility.role ->
  ?accessibilityState:Accessibility.state ->
  ?accessibilityValue:Accessibility.value ->
  ?accessibilityViewIsModal:bool ->
  ?delayLongPress:int ->
  ?delayPressIn:int ->
  ?delayPressOut:int ->
  ?disabled:bool ->
  ?hitSlop:View.edgeInsets ->
  ?importantForAccessibility:([ `auto | `yes | `no | `noHideDescendants [@mel.as "no-hide-descendants"] ] [@mel.string]) ->
  ?onBlur:(Event.targetEvent -> unit) ->
  ?onFocus:(Event.targetEvent -> unit) ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?onLongPress:(Event.pressEvent -> unit) ->
  ?onPress:(Event.pressEvent -> unit) ->
  ?onPressIn:(Event.pressEvent -> unit) ->
  ?onPressOut:(Event.pressEvent -> unit) ->
  ?pressRetentionOffset:View.edgeInsets ->
  ?style:Style.t ->
  ?testID:string ->
  ?touchSoundDisabled:bool ->
  ?children:React.element ->
  unit ->
  React.element = "TouchableOpacity"
[@@react.component] [@@mel.module "react-native"]
