(** Accessibility types for React Native *)

type liveRegion = [ `none | `polite | `assertive ]

type role =
  [ `adjustable
  | `alert
  | `button
  | `checkbox
  | `combobox
  | `header
  | `image
  | `imagebutton
  | `keyboardkey
  | `link
  | `menu
  | `menubar
  | `menuitem
  | `none
  | `progressbar
  | `radio
  | `radiogroup
  | `scrollbar
  | `search
  | `spinbutton
  | `summary
  | `switch_
  | `tab
  | `tablist
  | `text
  | `timer
  | `toolbar ]

type state = {
  disabled: bool option;
  selected: bool option;
  checked: [ `bool of bool | `mixed ] option;
  busy: bool option;
  expanded: bool option;
}

type value = {
  min: float option;
  max: float option;
  now: float option;
  text: string option;
}

type actionInfo = {
  name: string;
  label: string option;
}

type actionEvent = {
  nativeEvent: < actionName: string > Js.t
}
