;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.media.graphics.geography.map.event
(var GeographicMapCellPositionEventUtil {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil" GeographicMapCellPositionEventUtil)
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
(var CellPositionFactory (java_lazy "org.allbinary.graphics.CellPositionFactory"))
(var GeographicMapCellPositionTracking (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking"))
(var GeographicMapCellPositionEvent (java_lazy "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent"))
(var GeographicMapCellPositionEventHandler (java_lazy "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler"))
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
(set GeographicMapCellPositionEventUtil.__index GeographicMapCellPositionEventUtil)
(set GeographicMapCellPositionEventUtil.className "GeographicMapCellPositionEventUtil")
(set GeographicMapCellPositionEventUtil.javaClassName "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil")
(fn GeographicMapCellPositionEventUtil._init_fields [self]
  (if (= self.geographicMapCellPositionEvent nil)
    (do
      (set self.geographicMapCellPositionEvent nil)))
  (set self.geographicMapCellPositionEventHandler (GeographicMapCellPositionEventHandler.getInstance)))
(fn GeographicMapCellPositionEventUtil._jinit [self anyType]
  (GeographicMapCellPositionEventUtil._init_fields self)
  (set self.geographicMapCellPositionEvent (GeographicMapCellPositionEvent.new anyType (. (CellPositionFactory.getInstance) "NONE")))
  self)
(fn GeographicMapCellPositionEventUtil.new [...]
  (var self (setmetatable {} GeographicMapCellPositionEventUtil))
  (GeographicMapCellPositionEventUtil._jinit self ...)
  self)
(fn GeographicMapCellPositionEventUtil.update [self geographicMapCellPositionTracking]
  (self.geographicMapCellPositionEvent:setGeographicMapCellPosition (geographicMapCellPositionTracking:getCurrentGeographicMapCellPosition))
  (self.geographicMapCellPositionEventHandler:fireEvent self.geographicMapCellPositionEvent)
  (values))
(fn GeographicMapCellPositionEventUtil.remove [self geographicMapCellPositionTracking]
  (self.geographicMapCellPositionEvent:setGeographicMapCellPosition (geographicMapCellPositionTracking:getCurrentGeographicMapCellPosition))
  (self.geographicMapCellPositionEventHandler:fireRemoveEvent self.geographicMapCellPositionEvent)
  (values))
GeographicMapCellPositionEventUtil

