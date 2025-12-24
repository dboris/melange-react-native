(** SectionList - performant interface for rendering sectioned lists *)

type ('item, 'sectionData) section = {
  data: 'item array;
  key: string option;
  renderItem: ('item -> int -> React.element) option;
}

type ('item, 'sectionData) renderItemInfo = {
  item: 'item;
  index: int;
  section: ('item, 'sectionData) section;
  separators: < highlight: unit -> unit; unhighlight: unit -> unit > Js.t;
}

type ('item, 'sectionData) renderSectionHeaderInfo = {
  section: ('item, 'sectionData) section;
}

external make :
  sections:('item, 'sectionData) section array ->
  renderItem:(('item, 'sectionData) renderItemInfo -> React.element) ->
  ?keyExtractor:('item -> int -> string) ->
  ?renderSectionHeader:(('item, 'sectionData) renderSectionHeaderInfo -> React.element) ->
  ?renderSectionFooter:(('item, 'sectionData) renderSectionHeaderInfo -> React.element) ->
  ?itemSeparatorComponent:React.element ->
  ?sectionSeparatorComponent:React.element ->
  ?listEmptyComponent:React.element ->
  ?listFooterComponent:React.element ->
  ?listHeaderComponent:React.element ->
  ?stickySectionHeadersEnabled:bool ->
  ?onEndReached:(< distanceFromEnd: float > Js.t -> unit) ->
  ?onEndReachedThreshold:float ->
  ?onRefresh:(unit -> unit) ->
  ?refreshing:bool ->
  ?initialNumToRender:int ->
  ?maxToRenderPerBatch:int ->
  ?windowSize:int ->
  ?getItemLayout:('item array -> int -> < length: float; offset: float; index: int > Js.t) ->
  ?extraData:'a ->
  ?inverted:bool ->
  ?style:Style.t ->
  ?contentContainerStyle:Style.t ->
  unit ->
  React.element = "SectionList"
[@@react.component] [@@mel.module "react-native"]
