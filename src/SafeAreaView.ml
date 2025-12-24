(** SafeAreaView component - renders content within safe area boundaries *)

include NativeElement

external make :
  ?ref:NativeElement.ref ->
  (* View props *)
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
  ?hitSlop:View.edgeInsets ->
  ?importantForAccessibility:([ `auto | `yes | `no | `noHideDescendants [@mel.as "no-hide-descendants"] ] [@mel.string]) ->
  ?nativeID:string ->
  ?onAccessibilityAction:(Accessibility.actionEvent -> unit) ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?pointerEvents:([ `auto | `none | `boxNone [@mel.as "box-none"] | `boxOnly [@mel.as "box-only"] ] [@mel.string]) ->
  ?style:Style.t ->
  ?testID:string ->
  ?children:React.element ->
  unit ->
  React.element = "SafeAreaView"
[@@react.component] [@@mel.module "react-native"]
