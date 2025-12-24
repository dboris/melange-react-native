(** Performance API - high-resolution timing and performance monitoring

    Based on W3C User Timing Level 3 and Performance Timeline Level 2.
    @since React Native 0.82 (enabled by default in 0.83)
*)

(** High resolution timestamp in milliseconds *)
type domHighResTimeStamp = float

(** Performance entry types *)
type entryType = [ `mark | `measure ]

(** Base performance entry *)
type performanceEntry = {
  name: string;
  entryType: string;
  startTime: domHighResTimeStamp;
  duration: domHighResTimeStamp;
}

(** Performance mark entry *)
type performanceMark = {
  name: string;
  entryType: string;
  startTime: domHighResTimeStamp;
  duration: domHighResTimeStamp;
  detail: Js.Json.t Js.Nullable.t;
}

(** Performance measure entry *)
type performanceMeasure = {
  name: string;
  entryType: string;
  startTime: domHighResTimeStamp;
  duration: domHighResTimeStamp;
  detail: Js.Json.t Js.Nullable.t;
}

(** Options for performance.mark() *)
type markOptions

external markOptions :
  ?startTime:domHighResTimeStamp ->
  ?detail:Js.Json.t ->
  unit ->
  markOptions = "" [@@mel.obj]

(** Options for performance.measure() *)
type measureOptions

external measureOptions :
  ?detail:Js.Json.t ->
  ?start:domHighResTimeStamp ->
  ?duration:domHighResTimeStamp ->
  ?end_:domHighResTimeStamp ->
  unit ->
  measureOptions = "" [@@mel.obj]

(** Memory information (Hermes/JSC/V8) *)
type memoryInfo = {
  jsHeapSizeLimit: float;
  totalJSHeapSize: float;
  usedJSHeapSize: float;
}

(** React Native startup timing metrics *)
type reactNativeStartupTiming = {
  startTime: domHighResTimeStamp;
  endTime: domHighResTimeStamp;
  initializeRuntimeStart: domHighResTimeStamp;
  initializeRuntimeEnd: domHighResTimeStamp;
  executeJavaScriptBundleEntryPointStart: domHighResTimeStamp;
  executeJavaScriptBundleEntryPointEnd: domHighResTimeStamp;
}

(** The global performance object *)
type t

(** Get the global performance object *)
external performance : t = "performance"

(** Baseline timestamp for performance measurements *)
external timeOrigin : t -> domHighResTimeStamp = "timeOrigin" [@@mel.get]

(** Current high-resolution timestamp in milliseconds *)
external now : t -> domHighResTimeStamp = "now" [@@mel.send]

(** JS heap memory information *)
external memory : t -> memoryInfo = "memory" [@@mel.get]

(** React Native startup timing metrics *)
external rnStartupTiming : t -> reactNativeStartupTiming = "rnStartupTiming" [@@mel.get]

(** Create a performance mark *)
external mark : t -> string -> performanceMark = "mark" [@@mel.send]

(** Create a performance mark with options *)
external markWithOptions : t -> string -> markOptions -> performanceMark = "mark" [@@mel.send]

(** Remove marks by name *)
external clearMarks : t -> string -> unit = "clearMarks" [@@mel.send]

(** Remove all marks *)
external clearAllMarks : t -> unit = "clearMarks" [@@mel.send]

(** Create a performance measure *)
external measure : t -> string -> performanceMeasure = "measure" [@@mel.send]

(** Create a measure with start mark *)
external measureFrom : t -> string -> string -> performanceMeasure = "measure" [@@mel.send]

(** Create a measure between start and end marks *)
external measureBetween : t -> string -> string -> string -> performanceMeasure = "measure" [@@mel.send]

(** Create a measure with options *)
external measureWithOptions : t -> string -> measureOptions -> performanceMeasure = "measure" [@@mel.send]

(** Remove measures by name *)
external clearMeasures : t -> string -> unit = "clearMeasures" [@@mel.send]

(** Remove all measures *)
external clearAllMeasures : t -> unit = "clearMeasures" [@@mel.send]

(** Get all performance entries *)
external getEntries : t -> performanceEntry array = "getEntries" [@@mel.send]

(** Get entries by type *)
external getEntriesByType : t -> string -> performanceEntry array = "getEntriesByType" [@@mel.send]

(** Get entries by name *)
external getEntriesByName : t -> string -> performanceEntry array = "getEntriesByName" [@@mel.send]

(** Get entries by name and type *)
external getEntriesByNameAndType : t -> string -> string -> performanceEntry array = "getEntriesByName" [@@mel.send]

(* Convenience functions using the global performance object *)

(** Get current high-resolution timestamp *)
let now () = now performance

(** Get time origin *)
let getTimeOrigin () = timeOrigin performance

(** Create a mark *)
let createMark name = mark performance name

(** Create a mark with options *)
let createMarkWithOptions name options = markWithOptions performance name options

(** Create a measure *)
let createMeasure name = measure performance name

(** Create a measure from a start mark *)
let createMeasureFrom name startMark = measureFrom performance name startMark

(** Create a measure between marks *)
let createMeasureBetween name startMark endMark = measureBetween performance name startMark endMark

(** Get memory info *)
let getMemory () = memory performance

(** Get startup timing *)
let getStartupTiming () = rnStartupTiming performance
