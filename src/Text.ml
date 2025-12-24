(** Text component - for displaying text *)

include NativeElement

type ellipsizeMode = [ `clip | `head | `middle | `tail ]
type textBreakStrategy = [ `simple | `highQuality | `balanced ]
type android_hyphenationFrequency = [ `normal | `none | `full | `high | `balanced ]
type dataDetectorType = [ `phoneNumber | `link | `address | `calendarEvent | `none | `all ]
type lineBreakStrategyIOS =
  [ `none
  | `standard
  | `hangulWord
  | `pushOut ]

(** Line break strategy constants for iOS - use with lineBreakStrategyIOS *)
let lineBreakHangulWord = "hangul-word"
let lineBreakPushOut = "push-out"

external make :
  ?ref:NativeElement.ref ->
  (* Accessibility props *)
  ?accessibilityActions:Accessibility.actionInfo array ->
  ?accessibilityHint:string ->
  ?accessibilityLabel:string ->
  ?accessibilityLanguage:string ->
  ?accessibilityRole:Accessibility.role ->
  ?accessibilityState:Accessibility.state ->
  ?accessible:bool ->
  ?role:Role.t ->
  ?onAccessibilityAction:(Accessibility.actionEvent -> unit) ->
  (* Text-specific props *)
  ?adjustsFontSizeToFit:bool ->
  ?allowFontScaling:bool ->
  ?android_hyphenationFrequency:android_hyphenationFrequency ->
  ?ariaLevel:int ->
  ?dataDetectorTypes:dataDetectorType array ->
  ?disabled:bool ->
  ?ellipsizeMode:ellipsizeMode ->
  ?lineBreakStrategyIOS:lineBreakStrategyIOS ->
  ?maxFontSizeMultiplier:int ->
  ?minimumFontScale:float ->
  ?nativeID:string ->
  ?numberOfLines:int ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?onLongPress:(Event.pressEvent -> unit) ->
  ?onPress:(Event.pressEvent -> unit) ->
  ?onPressIn:(Event.pressEvent -> unit) ->
  ?onPressOut:(Event.pressEvent -> unit) ->
  ?onTextLayout:(Event.textLayoutEvent -> unit) ->
  ?pressRetentionOffset:View.edgeInsets ->
  ?selectable:bool ->
  ?selectionColor:string ->
  ?style:Style.t ->
  ?suppressHighlighting:bool ->
  ?testID:string ->
  ?textBreakStrategy:textBreakStrategy ->
  ?userSelect:[ `auto | `none | `text | `contain | `all ] ->
  ?value:string ->
  ?children:React.element ->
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
  (* React Native Web props *)
  ?href:string ->
  ?onMouseDown:(React.Event.Mouse.t -> unit) ->
  ?onMouseEnter:(React.Event.Mouse.t -> unit) ->
  ?onMouseLeave:(React.Event.Mouse.t -> unit) ->
  ?onMouseMove:(React.Event.Mouse.t -> unit) ->
  ?onMouseOver:(React.Event.Mouse.t -> unit) ->
  ?onMouseOut:(React.Event.Mouse.t -> unit) ->
  ?onMouseUp:(React.Event.Mouse.t -> unit) ->
  unit ->
  React.element = "Text"
[@@react.component] [@@mel.module "react-native"]
