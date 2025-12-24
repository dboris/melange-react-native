(** TextInput component - for user text input *)

include NativeElement

(** Selection range *)
type selection

external selection : start:int -> end_:int -> selection = "" [@@mel.obj]

(** Change event *)
type changeEventPayload = {
  eventCount: int;
  target: int;
  text: string;
}

type changeEvent = < nativeEvent: changeEventPayload > Js.t

(** Editing event *)
type editingEventPayload = {
  text: string;
  eventCount: int;
  target: int;
}

type editingEvent = < nativeEvent: editingEventPayload > Js.t

(** Content size change event *)
type contentSize = {
  width: float;
  height: float;
}

type contentSizeChangeEventPayload = {
  target: int;
  contentSize: contentSize;
}

type contentSizeChangeEvent = < nativeEvent: contentSizeChangeEventPayload > Js.t

(** Selection change event *)
type selectionChangeEventPayload = {
  selection: selection;
  target: int;
}

type selectionChangeEvent = < nativeEvent: selectionChangeEventPayload > Js.t

(** Key press event *)
type keyPressEventPayload = {
  key: string;
}

type keyPressEvent = < nativeEvent: keyPressEventPayload > Js.t

type autoCapitalize = [ `characters | `words | `sentences | `none ]
type keyboardAppearance = [ `default | `light | `dark ]
type inputMode = [ `none | `text | `decimal | `numeric | `tel | `search | `email | `url ]
type submitBehavior = [ `submit | `blurAndSubmit | `newline ]

external make :
  ?ref:NativeElement.ref ->
  (* TextInput props *)
  ?allowFontScaling:bool ->
  ?autoCapitalize:autoCapitalize ->
  ?autoComplete:([ `off | `username | `password | `email | `name | `tel | `gender
    | `streetAddress [@mel.as "street-address"]
    | `postalCode [@mel.as "postal-code"]
    | `postalAddress [@mel.as "postal-address"]
    | `postalAddressCountry [@mel.as "postal-address-country"]
    | `postalAddressExtended [@mel.as "postal-address-extended"]
    | `postalAddressLocality [@mel.as "postal-address-locality"]
    | `postalAddressRegion [@mel.as "postal-address-region"]
    | `ccNumber [@mel.as "cc-number"]
    | `ccCsc [@mel.as "cc-csc"]
    | `ccExp [@mel.as "cc-exp"]
    | `ccExpDay [@mel.as "cc-exp-day"]
    | `ccExpMonth [@mel.as "cc-exp-month"]
    | `ccExpYear [@mel.as "cc-exp-year"]
    | `birthdateDay [@mel.as "birthdate-day"]
    | `birthdateFull [@mel.as "birthdate-full"]
    | `birthdateMonth [@mel.as "birthdate-month"]
    | `birthdateYear [@mel.as "birthdate-year"]
    | `nameFamily [@mel.as "name-family"]
    | `nameGiven [@mel.as "name-given"]
    | `nameMiddle [@mel.as "name-middle"]
    | `nameMiddleInitial [@mel.as "name-middle-initial"]
    | `namePrefix [@mel.as "name-prefix"]
    | `nameSuffix [@mel.as "name-suffix"]
    | `passwordNew [@mel.as "password-new"]
    | `usernameNew [@mel.as "username-new"]
    | `telCountryCode [@mel.as "tel-country-code"]
    | `telDevice [@mel.as "tel-device"]
    | `telNational [@mel.as "tel-national"]
    | `smsOtp [@mel.as "sms-otp"]
    | `oneTimeCode [@mel.as "one-time-code"] ] [@mel.string]) ->
  ?autoCorrect:bool ->
  ?autoFocus:bool ->
  ?blurOnSubmit:bool ->
  ?caretHidden:bool ->
  ?clearButtonMode:([ `never | `whileEditing [@mel.as "while-editing"] | `unlessEditing [@mel.as "unless-editing"] | `always ] [@mel.string]) ->
  ?clearTextOnFocus:bool ->
  ?contextMenuHidden:bool ->
  ?cursorColor:Color.t ->
  ?dataDetectorTypes:Text.dataDetectorType array ->
  ?defaultValue:string ->
  ?disableFullscreenUI:bool ->
  ?editable:bool ->
  ?enablesReturnKeyAutomatically:bool ->
  ?enterKeyHint:([ `enter | `_done [@mel.as "done"] | `next | `search | `send | `previous ] [@mel.string]) ->
  ?importantForAutofill:[ `auto | `no | `noExcludeDescendants | `yes | `yesExcludeDescendants ] ->
  ?inlineImageLeft:string ->
  ?inlineImagePadding:float ->
  ?inputAccessoryViewID:string ->
  ?inputMode:inputMode ->
  ?keyboardAppearance:keyboardAppearance ->
  ?keyboardType:([ `default
    | `numberPad [@mel.as "number-pad"]
    | `decimalPad [@mel.as "decimal-pad"]
    | `numeric
    | `emailAddress [@mel.as "email-address"]
    | `phonePad [@mel.as "phone-pad"]
    | `asciiCapable [@mel.as "ascii-capable"]
    | `numbersAndPunctuation [@mel.as "numbers-and-punctuation"]
    | `url
    | `namePhonePad [@mel.as "name-phone-pad"]
    | `twitter
    | `webSearch [@mel.as "web-search"]
    | `visiblePassword [@mel.as "visible-password"] ] [@mel.string]) ->
  ?lineBreakStrategyIOS:Text.lineBreakStrategyIOS ->
  ?maxFontSizeMultiplier:float ->
  ?maxLength:int ->
  ?multiline:bool ->
  ?numberOfLines:int ->
  ?onBlur:(Event.targetEvent -> unit) ->
  ?onChange:(changeEvent -> unit) ->
  ?onChangeText:(string -> unit) ->
  ?onContentSizeChange:(contentSizeChangeEvent -> unit) ->
  ?onEndEditing:(editingEvent -> unit) ->
  ?onFocus:(Event.targetEvent -> unit) ->
  ?onKeyPress:(keyPressEvent -> unit) ->
  ?onPressIn:(Event.pressEvent -> unit) ->
  ?onPressOut:(Event.pressEvent -> unit) ->
  ?onScroll:(Event.scrollEvent -> unit) ->
  ?onSelectionChange:(selectionChangeEvent -> unit) ->
  ?onSubmitEditing:(editingEvent -> unit) ->
  ?placeholder:string ->
  ?placeholderTextColor:Color.t ->
  ?readOnly:bool ->
  ?returnKeyLabel:string ->
  ?returnKeyType:([ `_done [@mel.as "done"] | `go | `next | `search | `send | `none | `previous | `default
    | `emergencyCall [@mel.as "emergency-call"] | `google | `join | `route | `yahoo ] [@mel.string]) ->
  ?rejectResponderTermination:bool ->
  ?rows:int ->
  ?scrollEnabled:bool ->
  ?secureTextEntry:bool ->
  ?selection:selection ->
  ?selectionColor:Color.t ->
  ?selectTextOnFocus:bool ->
  ?showSoftInputOnFocus:bool ->
  ?spellCheck:bool ->
  ?submitBehavior:submitBehavior ->
  ?textAlign:[ `left | `center | `right ] ->
  ?textAlignVertical:[ `auto | `top | `bottom | `center ] ->
  ?textBreakStrategy:Text.textBreakStrategy ->
  ?textContentType:[ `none | `URL | `addressCity | `addressCityAndState | `addressState
    | `countryName | `creditCardNumber | `emailAddress | `familyName | `fullStreetAddress
    | `givenName | `jobTitle | `location | `middleName | `name | `namePrefix | `nameSuffix
    | `nickname | `organizationName | `postalCode | `streetAddressLine1 | `streetAddressLine2
    | `sublocality | `telephoneNumber | `username | `password | `newPassword | `oneTimeCode ] ->
  ?underlineColorAndroid:Color.t ->
  ?value:string ->
  (* Accessibility props *)
  ?accessibilityHint:string ->
  ?accessibilityLabel:string ->
  ?accessibilityLanguage:string ->
  ?accessibilityRole:Accessibility.role ->
  ?accessibilityState:Accessibility.state ->
  ?accessible:bool ->
  ?role:Role.t ->
  (* Common props *)
  ?nativeID:string ->
  ?onLayout:(Event.layoutEvent -> unit) ->
  ?style:Style.t ->
  ?testID:string ->
  unit ->
  React.element = "TextInput"
[@@react.component] [@@mel.module "react-native"]
