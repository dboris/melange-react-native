(** DrawerLayoutAndroid - Android drawer navigation *)

type drawerPosition = [ `left | `right ]
(** Use "unlocked", "locked-closed", or "locked-open" *)
type drawerLockMode = string

let lockModeUnlocked = "unlocked"
let lockModeLockedClosed = "locked-closed"
let lockModeLockedOpen = "locked-open"

type drawerSlideEvent = {
  offset: float;
}

external make :
  renderNavigationView:(unit -> React.element) ->
  ?drawerWidth:float ->
  ?drawerPosition:drawerPosition ->
  ?drawerLockMode:drawerLockMode ->
  ?drawerBackgroundColor:Color.t ->
  ?keyboardDismissMode:[ `none | `onDrag [@mel.as "on-drag"] ] ->
  ?onDrawerClose:(unit -> unit) ->
  ?onDrawerOpen:(unit -> unit) ->
  ?onDrawerSlide:(drawerSlideEvent -> unit) ->
  ?onDrawerStateChanged:(string -> unit) ->
  ?statusBarBackgroundColor:Color.t ->
  ?children:React.element ->
  unit ->
  React.element = "DrawerLayoutAndroid"
[@@react.component] [@@mel.module "react-native"]
