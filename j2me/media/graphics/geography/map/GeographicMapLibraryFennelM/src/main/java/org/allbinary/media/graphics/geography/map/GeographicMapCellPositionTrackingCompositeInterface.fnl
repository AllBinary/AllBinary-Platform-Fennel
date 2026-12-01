;; Generated Code Do Not Modify
;; package org.allbinary.media.graphics.geography.map
(var GeographicMapCellPositionTrackingCompositeInterface {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTrackingCompositeInterface" GeographicMapCellPositionTrackingCompositeInterface)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var GeographicMapCellPositionTracking (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set GeographicMapCellPositionTrackingCompositeInterface.__index GeographicMapCellPositionTrackingCompositeInterface)
(set GeographicMapCellPositionTrackingCompositeInterface.className "GeographicMapCellPositionTrackingCompositeInterface")
(set GeographicMapCellPositionTrackingCompositeInterface.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTrackingCompositeInterface")
(fn GeographicMapCellPositionTrackingCompositeInterface.getGeographicMapCellPositionTracking [self]
  (error "abstract method getGeographicMapCellPositionTracking")
  (values))
GeographicMapCellPositionTrackingCompositeInterface

