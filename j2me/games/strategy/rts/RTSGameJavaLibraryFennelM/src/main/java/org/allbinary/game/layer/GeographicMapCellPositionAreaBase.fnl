;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.layer
(var GeographicMapCellPositionAreaBase {})
(tset package.loaded "org.allbinary.game.layer.GeographicMapCellPositionAreaBase" GeographicMapCellPositionAreaBase)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var GeographicMapCellPositionAreaInterface (require "org.allbinary.game.layer.GeographicMapCellPositionAreaInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set GeographicMapCellPositionAreaBase.__index GeographicMapCellPositionAreaBase)
(set GeographicMapCellPositionAreaBase.className "GeographicMapCellPositionAreaBase")
(set GeographicMapCellPositionAreaBase.javaClassName "org.allbinary.game.layer.GeographicMapCellPositionAreaBase")
(set GeographicMapCellPositionAreaBase.java_implements " GeographicMapCellPositionAreaInterface ")
(do
  (set GeographicMapCellPositionAreaBase.java_interfaces (fn []
      [GeographicMapCellPositionAreaInterface])))
(fn GeographicMapCellPositionAreaBase._jinit [self]
  self)
(fn GeographicMapCellPositionAreaBase.new []
  (GeographicMapCellPositionAreaBase._jinit (setmetatable {} GeographicMapCellPositionAreaBase)))
(fn GeographicMapCellPositionAreaBase.getNextSurroundingGeographicMapCellPosition [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn GeographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn GeographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn GeographicMapCellPositionAreaBase.update [self geographicMapInterface]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE (GeographicMapCellPositionAreaBase.new))
GeographicMapCellPositionAreaBase

