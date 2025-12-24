(** View component - the fundamental building block for UI *)

include NativeElement

(** Edge insets for hit slop *)
type edgeInsets

external edgeInsets :
  ?left:float ->
  ?right:float ->
  ?top:float ->
  ?bottom:float ->
  unit ->
  edgeInsets = "" [@@mel.obj]

type importantForAccessibility =
  [ `auto
  | `yes
  | `no
  | `noHideDescendants ]

type pointerEvents =
  [ `auto
  | `none
  | `boxNone
  | `boxOnly ]

external make :
  ?ref:NativeElement.ref ->
  (* Accessibility props *)
  ?accessibilityActions:Accessibility.actionInfo array ->
  ?accessibilityElementsHidden:bool ->
  ?accessibilityHint:string ->
  ?accessibilityIgnoresInvertColors:bool ->
  ?accessibilityLabel:string ->
  ?accessibilityLabelledBy:string array ->
  ?accessibilityLanguage:string ->
  ?accessibilityLiveRegion:Accessibility.liveRegion ->
  ?accessibilityRole:Accessibility.role ->
  ?accessibilityState:Accessibility.state ->
  ?accessibilityValue:Accessibility.value ->
  ?accessibilityViewIsModal:bool ->
  ?accessible:bool ->
  ?role:Role.t ->
  (* Android props *)
  ?collapsable:bool ->
  ?focusable:bool ->
  ?renderToHardwareTextureAndroid:bool ->
  (* iOS props *)
  ?shouldRasterizeIOS:bool ->
  (* Common props *)
  ?hitSlop:edgeInsets ->
  ?importantForAccessibility:([ `auto | `yes | `no | `noHideDescendants [@mel.as "no-hide-descendants"] ] [@mel.string]) ->
  ?nativeID:string ->
  ?needsOffscreenAlphaCompositing:bool ->
  ?onAccessibilityAction:(Accessibility.actionEvent -> unit) ->
  ?onAccessibilityEscape:(unit -> unit) ->
  ?onAccessibilityTap:(unit -> unit) ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?onMagicTap:(unit -> unit) ->
  (* Gesture Responder props *)
  ?onMoveShouldSetResponder:(Event.pressEvent -> bool) ->
  ?onMoveShouldSetResponderCapture:(Event.pressEvent -> bool) ->
  ?onResponderEnd:(Event.pressEvent -> unit) ->
  ?onResponderGrant:(Event.pressEvent -> unit) ->
  ?onResponderMove:(Event.pressEvent -> unit) ->
  ?onResponderReject:(Event.pressEvent -> unit) ->
  ?onResponderRelease:(Event.pressEvent -> unit) ->
  ?onResponderStart:(Event.pressEvent -> unit) ->
  ?onResponderTerminate:(Event.pressEvent -> unit) ->
  ?onResponderTerminationRequest:(Event.pressEvent -> bool) ->
  ?onStartShouldSetResponder:(Event.pressEvent -> bool) ->
  ?onStartShouldSetResponderCapture:(Event.pressEvent -> bool) ->
  ?pointerEvents:([ `auto | `none | `boxNone [@mel.as "box-none"] | `boxOnly [@mel.as "box-only"] ] [@mel.string]) ->
  ?removeClippedSubviews:bool ->
  ?style:Style.t ->
  ?testID:string ->
  ?children:React.element ->
  (* React Native Web props *)
  ?href:string ->
  ?hrefAttrs:Web.hrefAttrs ->
  ?onClick:(React.Event.Mouse.t -> unit) ->
  ?onClickCapture:(React.Event.Mouse.t -> unit) ->
  ?onContextMenu:(React.Event.Mouse.t -> unit) ->
  ?onFocus:(React.Event.Focus.t -> unit) ->
  ?onBlur:(React.Event.Focus.t -> unit) ->
  ?onKeyDown:(React.Event.Keyboard.t -> unit) ->
  ?onKeyDownCapture:(React.Event.Keyboard.t -> unit) ->
  ?onKeyUp:(React.Event.Keyboard.t -> unit) ->
  ?onKeyUpCapture:(React.Event.Keyboard.t -> unit) ->
  ?onMouseDown:(React.Event.Mouse.t -> unit) ->
  ?onMouseEnter:(React.Event.Mouse.t -> unit) ->
  ?onMouseLeave:(React.Event.Mouse.t -> unit) ->
  ?onMouseMove:(React.Event.Mouse.t -> unit) ->
  ?onMouseOver:(React.Event.Mouse.t -> unit) ->
  ?onMouseOut:(React.Event.Mouse.t -> unit) ->
  ?onMouseUp:(React.Event.Mouse.t -> unit) ->
  ?tabIndex:int ->
  unit ->
  React.element = "View"
[@@react.component] [@@mel.module "react-native"]
