;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.media.graphics.geography.map
(var MultiGeographicMapBehavior {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior" MultiGeographicMapBehavior)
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
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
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
(set MultiGeographicMapBehavior.__index MultiGeographicMapBehavior)
(set MultiGeographicMapBehavior.className "MultiGeographicMapBehavior")
(set MultiGeographicMapBehavior.javaClassName "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior")
(fn MultiGeographicMapBehavior._jinit [self]
  self)
(fn MultiGeographicMapBehavior.new []
  (MultiGeographicMapBehavior._jinit (setmetatable {} MultiGeographicMapBehavior)))
(fn MultiGeographicMapBehavior.getCellTypeAt [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition]
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (var cellType GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE)
  (do
    (var index size)
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set cellType (: (. geographicMapInterfaceArray (+ index 1)) "getCellTypeAt" geographicMapCellPosition))
      (tset geographicMapCellTypeArray (+ index 1) cellType)))
  geographicMapCellTypeArray)
MultiGeographicMapBehavior

