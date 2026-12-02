;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
;; package org.allbinary.game.input.form
(var VisibleCellPositionsSingleton {})
(tset package.loaded "org.allbinary.game.input.form.VisibleCellPositionsSingleton" VisibleCellPositionsSingleton)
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
(var SimpleTiledLayer (java_lazy "javax.microedition.lcdui.game.SimpleTiledLayer"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var RTSLayerEvent (java_lazy "org.allbinary.game.layer.RTSLayerEvent"))
(var BuildingEventListenerInterface (java_lazy "org.allbinary.game.layer.building.event.BuildingEventListenerInterface"))
(var LocalPlayerBuildingEventHandler (java_lazy "org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var ScrollMapEvent (java_lazy "org.allbinary.layer.event.ScrollMapEvent"))
(var ScrollMapEventHandler (java_lazy "org.allbinary.layer.event.ScrollMapEventHandler"))
(var ScrollMapEventListenerInterface (java_lazy "org.allbinary.layer.event.ScrollMapEventListenerInterface"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set VisibleCellPositionsSingleton.__index VisibleCellPositionsSingleton)
(set VisibleCellPositionsSingleton.className "VisibleCellPositionsSingleton")
(set VisibleCellPositionsSingleton.javaClassName "org.allbinary.game.input.form.VisibleCellPositionsSingleton")
(set VisibleCellPositionsSingleton.java_implements " BuildingEventListenerInterface ScrollMapEventListenerInterface ")
(do
  (set VisibleCellPositionsSingleton.java_interfaces (fn []
      [BuildingEventListenerInterface ScrollMapEventListenerInterface])))
(fn VisibleCellPositionsSingleton._init_fields [self]
  (set self.stationaryVisibleCellPositions (. (NullUtil.getInstance) "NULL_SHORT_ARRAY_ARRAY"))
  (set self.visibleCellPositions (. (NullUtil.getInstance) "NULL_SHORT_ARRAY_ARRAY"))
  (set self.currentlyVisibleCellPositions (. (NullUtil.getInstance) "NULL_SHORT_ARRAY_ARRAY"))
  (set self.ALL_VISIBLE_TILEDLAYER (SimpleTiledLayer.new 0 0 0 0))
  (set self.simpleTiledLayer self.ALL_VISIBLE_TILEDLAYER)
  (set self.paintSimpleTiledLayer self.ALL_VISIBLE_TILEDLAYER)
  (if (= self.currentIndex nil)
    (do
      (set self.currentIndex 0))))
(fn VisibleCellPositionsSingleton.getInstance []
  VisibleCellPositionsSingleton.instance_f)
(fn VisibleCellPositionsSingleton._jinit [self]
  (VisibleCellPositionsSingleton._init_fields self)
  (: (LocalPlayerBuildingEventHandler.getInstance) "addListenerInterface" self)
  (: (ScrollMapEventHandler.getInstance) "addListenerInterface" self)
  self)
(fn VisibleCellPositionsSingleton.new [...]
  (var self (setmetatable {} VisibleCellPositionsSingleton))
  (VisibleCellPositionsSingleton._jinit self ...)
  self)
(fn VisibleCellPositionsSingleton.init [self simpleTiledLayer]
  (set self.paintSimpleTiledLayer self.ALL_VISIBLE_TILEDLAYER)
  (set self.currentIndex 0)
  (var rows (simpleTiledLayer:getRows))
  (var columns (simpleTiledLayer:getColumns))
  (set self.stationaryVisibleCellPositions (java_new_array 0 rows columns))
  (set self.visibleCellPositions (java_new_array 0 rows columns))
  (set self.currentlyVisibleCellPositions (java_new_array 0 rows columns))
  (self:setSimpleTiledLayer simpleTiledLayer)
  (values))
(fn VisibleCellPositionsSingleton.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn VisibleCellPositionsSingleton.onBuildingEvent [self event]
  (set self.paintSimpleTiledLayer self.simpleTiledLayer))
(fn VisibleCellPositionsSingleton.onMoveEvent [self scrollMapEvent]
  (self:move (scrollMapEvent:getDx) (scrollMapEvent:getDy))
  (values))
(fn VisibleCellPositionsSingleton.addStationaryCellPositions [self list_jf]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var cellPosition (list_jf:get index))
    (tset (. self.stationaryVisibleCellPositions (+ (cellPosition:getRow) 1)) (+ (cellPosition:getColumn) 1) (+ (. (. self.stationaryVisibleCellPositions (+ (cellPosition:getRow) 1)) (+ (cellPosition:getColumn) 1)) 1))))
(fn VisibleCellPositionsSingleton.removeStationaryCellPositions [self list_jf]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var cellPosition (list_jf:get index))
    (tset (. self.stationaryVisibleCellPositions (+ (cellPosition:getRow) 1)) (+ (cellPosition:getColumn) 1) (- (. (. self.stationaryVisibleCellPositions (+ (cellPosition:getRow) 1)) (+ (cellPosition:getColumn) 1)) 1))))
(fn VisibleCellPositionsSingleton.update [self]
  (if (rawequal self.currentIndex 0)
    (do
      (var temp self.currentlyVisibleCellPositions)
      (set self.currentlyVisibleCellPositions self.visibleCellPositions)
      (set self.visibleCellPositions temp)
      (for [index (- (or self.visibleCellPositions.n (length self.visibleCellPositions)) 1) 0 (- 1)]
        (for [index2 (- (or (. (. self.visibleCellPositions 1) "n") (length (. self.visibleCellPositions 1))) 1) 0 (- 1)]
          (tset (. self.visibleCellPositions (+ index 1)) (+ index2 1) (. (. self.stationaryVisibleCellPositions (+ index 1)) (+ index2 1)))))))
  (set self.currentIndex (+ self.currentIndex 1))
  (if (> self.currentIndex 10)
    (do
      (set self.currentIndex 0))))
(fn VisibleCellPositionsSingleton.shouldProcess [self]
  (if (rawequal self.currentIndex 0)
    (do
      true)
    (do
      false)))
(fn VisibleCellPositionsSingleton.addCellPositions [self list_jf]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var cellPosition (list_jf:get index))
    (tset (. self.visibleCellPositions (+ (cellPosition:getRow) 1)) (+ (cellPosition:getColumn) 1) (+ (. (. self.visibleCellPositions (+ (cellPosition:getRow) 1)) (+ (cellPosition:getColumn) 1)) 1))))
(fn VisibleCellPositionsSingleton.isVisible [self cellPosition]
  (if (> (. (. self.visibleCellPositions (+ (cellPosition:getRow) 1)) (+ (cellPosition:getColumn) 1)) 0)
    (do
      true)
    (do
      false)))
(fn VisibleCellPositionsSingleton.move [self dx dy]
  (: (self:getSimpleTiledLayer) "moveDXY" dx dy)
  (values))
(fn VisibleCellPositionsSingleton.paint [self graphics]
  (self.paintSimpleTiledLayer:paint graphics self.currentlyVisibleCellPositions)
  (values))
(fn VisibleCellPositionsSingleton.setSimpleTiledLayer [self simpleTiledLayer]
  (set self.simpleTiledLayer simpleTiledLayer))
(fn VisibleCellPositionsSingleton.getSimpleTiledLayer [self]
  self.simpleTiledLayer)
(set VisibleCellPositionsSingleton.instance_f (VisibleCellPositionsSingleton.new))
VisibleCellPositionsSingleton

