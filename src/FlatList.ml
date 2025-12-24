(** FlatList component - performant list rendering *)

include NativeElement

type 'item renderItemInfo = {
  item: 'item;
  index: int;
}

type 'item separatorComponentProps = {
  highlighted: bool;
  leadingItem: 'item option;
}

type itemLayout = {
  length: float;
  offset: float;
  index: int;
}

type 'item viewableItem = {
  item: 'item;
  key: string;
  index: int option;
  isViewable: bool;
}

type 'item viewableItemsChanged = {
  viewableItems: 'item viewableItem array;
  changed: 'item viewableItem array;
}

type viewabilityConfig = {
  minimumViewTime: float option;
  viewAreaCoveragePercentThreshold: float option;
  itemVisiblePercentThreshold: float option;
  waitForInteraction: bool option;
}

type onEndReachedInfo = {
  distanceFromEnd: float;
}

external make :
  ?ref:NativeElement.ref ->
  data:'item array ->
  renderItem:('item renderItemInfo -> React.element) ->
  keyExtractor:('item -> int -> string) ->
  ?getItemLayout:('item array -> int -> itemLayout) ->
  ?numColumns:int ->
  ?columnWrapperStyle:Style.t ->
  ?extraData:'extraData ->
  ?initialNumToRender:int ->
  ?initialScrollIndex:int ->
  ?inverted:bool ->
  ?onEndReached:(onEndReachedInfo -> unit) ->
  ?onEndReachedThreshold:float ->
  ?onRefresh:(unit -> unit) ->
  ?onViewableItemsChanged:('item viewableItemsChanged -> unit) ->
  ?refreshing:bool ->
  ?removeClippedSubviews:bool ->
  ?viewabilityConfig:viewabilityConfig ->
  ?windowSize:int ->
  ?maxToRenderPerBatch:int ->
  ?updateCellsBatchingPeriod:float ->
  ?debug:bool ->
  (* List components *)
  ?_ItemSeparatorComponent:('item separatorComponentProps -> React.element) ->
  ?_ListEmptyComponent:React.element ->
  ?_ListFooterComponent:React.element ->
  ?_ListHeaderComponent:React.element ->
  ?_ListFooterComponentStyle:Style.t ->
  ?_ListHeaderComponentStyle:Style.t ->
  (* ScrollView props *)
  ?contentContainerStyle:Style.t ->
  ?horizontal:bool ->
  ?onScroll:(Event.scrollEvent -> unit) ->
  ?onMomentumScrollBegin:(Event.scrollEvent -> unit) ->
  ?onMomentumScrollEnd:(Event.scrollEvent -> unit) ->
  ?onScrollBeginDrag:(Event.scrollEvent -> unit) ->
  ?onScrollEndDrag:(Event.scrollEvent -> unit) ->
  ?scrollEnabled:bool ->
  ?scrollEventThrottle:int ->
  ?showsHorizontalScrollIndicator:bool ->
  ?showsVerticalScrollIndicator:bool ->
  ?bounces:bool ->
  ?alwaysBounceVertical:bool ->
  ?alwaysBounceHorizontal:bool ->
  ?pagingEnabled:bool ->
  ?keyboardDismissMode:[ `none | `interactive | `onDrag [@mel.as "on-drag"] ] ->
  ?keyboardShouldPersistTaps:[ `always | `never | `handled ] ->
  ?nestedScrollEnabled:bool ->
  ?refreshControl:React.element ->
  ?progressViewOffset:float ->
  ?stickyHeaderIndices:int array ->
  ?style:Style.t ->
  ?testID:string ->
  ?accessibilityLabel:string ->
  unit ->
  React.element = "FlatList"
[@@react.component] [@@mel.module "react-native"]
