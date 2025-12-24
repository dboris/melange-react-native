(** VirtualizedList - Base virtualized list component *)

(** Render item info passed to renderItem callback *)
type 'item renderItemInfo = {
  item: 'item;
  index: int;
}

(** Render item callback type *)
type 'item renderItemCallback = 'item renderItemInfo -> React.element

(** Item layout info for getItemLayout *)
type itemLayout = {
  length: float;
  offset: float;
  index: int;
}

(** Params for onEndReached callback *)
type onEndReachedParams = {
  distanceFromEnd: float;
}

(** Params for onStartReached callback *)
type onStartReachedParams = {
  distanceFromStart: float;
}

(** Params for onScrollToIndexFailed callback *)
type onScrollToIndexFailedParams = {
  index: int;
  highestMeasuredFrameIndex: int;
  averageItemLength: float;
}

(** Viewable item info *)
type 'item viewableItem = {
  item: 'item;
  key: string;
  index: int Js.Nullable.t;
  isViewable: bool;
}

(** Viewable items changed callback info *)
type 'item viewableItemsChanged = {
  viewableItems: 'item viewableItem array;
  changed: 'item viewableItem array;
}

(** Viewability config *)
type viewabilityConfig = {
  minimumViewTime: float option;
  viewAreaCoveragePercentThreshold: float option;
  itemVisiblePercentThreshold: float option;
  waitForInteraction: bool option;
}

external viewabilityConfig :
  ?minimumViewTime:float ->
  ?viewAreaCoveragePercentThreshold:float ->
  ?itemVisiblePercentThreshold:float ->
  ?waitForInteraction:bool ->
  unit ->
  viewabilityConfig = "" [@@mel.obj]

(** Separator component props *)
type 'item separatorComponentProps = {
  highlighted: bool;
  leadingItem: 'item option;
}

external make :
  data:'data ->
  renderItem:'item renderItemCallback ->
  getItem:('data -> int -> 'item) ->
  getItemCount:('data -> int) ->
  keyExtractor:('item -> int -> string) ->
  ?debug:bool ->
  ?extraData:'extraData ->
  ?getItemLayout:('data -> int -> itemLayout) ->
  ?horizontal:bool ->
  ?initialNumToRender:int ->
  ?initialScrollIndex:int ->
  ?inverted:bool ->
  ?listKey:string ->
  ?maxToRenderPerBatch:int ->
  ?onEndReached:(onEndReachedParams -> unit) ->
  ?onEndReachedThreshold:float ->
  ?onStartReached:(onStartReachedParams -> unit) ->
  ?onStartReachedThreshold:float ->
  ?onRefresh:(unit -> unit) ->
  ?onScrollToIndexFailed:(onScrollToIndexFailedParams -> unit) ->
  ?onViewableItemsChanged:('item viewableItemsChanged -> unit) ->
  ?progressViewOffset:float ->
  ?refreshing:bool ->
  ?removeClippedSubviews:bool ->
  ?updateCellsBatchingPeriod:float ->
  ?viewabilityConfig:viewabilityConfig ->
  ?windowSize:int ->
  (* ScrollView props *)
  ?style:Style.t ->
  ?contentContainerStyle:Style.t ->
  ?showsHorizontalScrollIndicator:bool ->
  ?showsVerticalScrollIndicator:bool ->
  ?bounces:bool ->
  ?scrollEnabled:bool ->
  ?pagingEnabled:bool ->
  ?scrollEventThrottle:int ->
  ?onScroll:(Event.scrollEvent -> unit) ->
  ?onMomentumScrollBegin:(Event.scrollEvent -> unit) ->
  ?onMomentumScrollEnd:(Event.scrollEvent -> unit) ->
  ?onScrollBeginDrag:(Event.scrollEvent -> unit) ->
  ?onScrollEndDrag:(Event.scrollEvent -> unit) ->
  ?keyboardDismissMode:[ `none | `onDrag [@mel.as "on-drag"] | `interactive ] ->
  ?keyboardShouldPersistTaps:[ `always | `never | `handled ] ->
  ?testID:string ->
  ?accessibilityLabel:string ->
  unit ->
  React.element = "VirtualizedList"
[@@react.component] [@@mel.module "react-native"]
