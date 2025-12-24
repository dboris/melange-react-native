(** ScrollView component - scrollable container *)

include NativeElement

type contentOffset

external contentOffset : x:float -> y:float -> contentOffset = "" [@@mel.obj]

type contentInsetAdjustmentBehavior =
  [ `automatic | `scrollableAxes | `never | `always ]

type decelerationRate = [ `fast | `normal ]
type indicatorStyle = [ `default | `black | `white ]
type keyboardShouldPersistTaps = [ `always | `never | `handled ]
type overScrollMode = [ `always | `never | `auto ]
type snapToAlignment = [ `start | `center | `_end ]

external make :
  ?ref:NativeElement.ref ->
  (* ScrollView props *)
  ?alwaysBounceHorizontal:bool ->
  ?alwaysBounceVertical:bool ->
  ?automaticallyAdjustContentInsets:bool ->
  ?automaticallyAdjustKeyboardInsets:bool ->
  ?bounces:bool ->
  ?bouncesZoom:bool ->
  ?canCancelContentTouches:bool ->
  ?centerContent:bool ->
  ?contentContainerStyle:Style.t ->
  ?contentInset:View.edgeInsets ->
  ?contentInsetAdjustmentBehavior:contentInsetAdjustmentBehavior ->
  ?contentOffset:contentOffset ->
  ?decelerationRate:decelerationRate ->
  ?directionalLockEnabled:bool ->
  ?disableIntervalMomentum:bool ->
  ?disableScrollViewPanResponder:bool ->
  ?endFillColor:Color.t ->
  ?fadingEdgeLength:float ->
  ?horizontal:bool ->
  ?indicatorStyle:indicatorStyle ->
  ?invertStickyHeaders:bool ->
  ?keyboardDismissMode:([ `none | `interactive | `onDrag [@mel.as "on-drag"] ] [@mel.string]) ->
  ?keyboardShouldPersistTaps:keyboardShouldPersistTaps ->
  ?maximumZoomScale:float ->
  ?minimumZoomScale:float ->
  ?nestedScrollEnabled:bool ->
  ?onContentSizeChange:(float -> float -> unit) ->
  ?onMomentumScrollBegin:(Event.scrollEvent -> unit) ->
  ?onMomentumScrollEnd:(Event.scrollEvent -> unit) ->
  ?onScroll:(Event.scrollEvent -> unit) ->
  ?onScrollBeginDrag:(Event.scrollEvent -> unit) ->
  ?onScrollEndDrag:(Event.scrollEvent -> unit) ->
  ?onScrollToTop:(Event.scrollEvent -> unit) ->
  ?overScrollMode:overScrollMode ->
  ?pagingEnabled:bool ->
  ?persistentScrollbar:bool ->
  ?pinchGestureEnabled:bool ->
  ?refreshControl:React.element ->
  ?scrollEnabled:bool ->
  ?scrollEventThrottle:int ->
  ?scrollIndicatorInsets:View.edgeInsets ->
  ?scrollPerfTag:string ->
  ?scrollToOverflowEnabled:bool ->
  ?scrollsToTop:bool ->
  ?showsHorizontalScrollIndicator:bool ->
  ?showsVerticalScrollIndicator:bool ->
  ?snapToAlignment:([ `start | `center | `_end [@mel.as "end"] ] [@mel.string]) ->
  ?snapToEnd:bool ->
  ?snapToInterval:float ->
  ?snapToOffsets:float array ->
  ?snapToStart:bool ->
  ?stickyHeaderHiddenOnScroll:bool ->
  ?stickyHeaderIndices:int array ->
  ?zoomScale:float ->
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
  (* Common props *)
  ?hitSlop:View.edgeInsets ->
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
  unit ->
  React.element = "ScrollView"
[@@react.component] [@@mel.module "react-native"]
