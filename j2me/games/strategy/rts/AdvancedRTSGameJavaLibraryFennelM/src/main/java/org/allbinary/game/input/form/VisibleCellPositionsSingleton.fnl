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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set VisibleCellPositionsSingleton.__index VisibleCellPositionsSingleton)
(set VisibleCellPositionsSingleton.className "VisibleCellPositionsSingleton")
(set VisibleCellPositionsSingleton.javaClassName "org.allbinary.game.input.form.VisibleCellPositionsSingleton")
(set VisibleCellPositionsSingleton.java_implements " BuildingEventListenerInterface ScrollMapEventListenerInterface ")
(do
  (set VisibleCellPositionsSingleton.java_interfaces (fn []
      [BuildingEventListenerInterface ScrollMapEventListenerInterface])))
(fn VisibleCellPositionsSingleton._init_fields [self]
  (set self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton (. (NullUtil.getInstance) "NULL_SHORT_ARRAY_ARRAY"))
  (set self.visibleCellPositions_pVisibleCellPositionsSingleton (. (NullUtil.getInstance) "NULL_SHORT_ARRAY_ARRAY"))
  (set self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton (. (NullUtil.getInstance) "NULL_SHORT_ARRAY_ARRAY"))
  (set self.ALL_VISIBLE_TILEDLAYER (SimpleTiledLayer.new 0 0 0 0))
  (set self.simpleTiledLayer_pVisibleCellPositionsSingleton self.ALL_VISIBLE_TILEDLAYER)
  (set self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton self.ALL_VISIBLE_TILEDLAYER)
  (if (= self.currentIndex_pVisibleCellPositionsSingleton nil)
    (do
      (set self.currentIndex_pVisibleCellPositionsSingleton 0))))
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
  (set self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton self.ALL_VISIBLE_TILEDLAYER)
  (set self.currentIndex_pVisibleCellPositionsSingleton 0)
  (var rows (simpleTiledLayer:getRows))
  (var columns (simpleTiledLayer:getColumns))
  (set self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton (java_new_array 0 rows columns))
  (set self.visibleCellPositions_pVisibleCellPositionsSingleton (java_new_array 0 rows columns))
  (set self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton (java_new_array 0 rows columns))
  (self:setSimpleTiledLayer simpleTiledLayer)
  (values))
(fn VisibleCellPositionsSingleton.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn VisibleCellPositionsSingleton.onBuildingEvent [self event]
  (set self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton self.simpleTiledLayer_pVisibleCellPositionsSingleton))
(fn VisibleCellPositionsSingleton.onMoveEvent [self scrollMapEvent]
  (self:move (scrollMapEvent:getDx) (scrollMapEvent:getDy))
  (values))
(fn VisibleCellPositionsSingleton.addStationaryCellPositions [self list_jf]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var cellPosition (list_jf:get index))
    (do
      (var (java_a java_i) (values (. self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton (+ (cellPosition:getRow) 1)) (cellPosition:getColumn)))
      (tset java_a (+ java_i 1) (- (band (+ (+ (. java_a (+ java_i 1)) 1) 0x8000) 0xFFFF) 0x8000)))))
(fn VisibleCellPositionsSingleton.removeStationaryCellPositions [self list_jf]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var cellPosition (list_jf:get index))
    (do
      (var (java_a java_i) (values (. self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton (+ (cellPosition:getRow) 1)) (cellPosition:getColumn)))
      (tset java_a (+ java_i 1) (- (band (+ (- (. java_a (+ java_i 1)) 1) 0x8000) 0xFFFF) 0x8000)))))
(fn VisibleCellPositionsSingleton.update [self]
  (if (rawequal self.currentIndex_pVisibleCellPositionsSingleton 0)
    (do
      (var temp self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton)
      (set self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton self.visibleCellPositions_pVisibleCellPositionsSingleton)
      (set self.visibleCellPositions_pVisibleCellPositionsSingleton temp)
      (for [index (- (or self.visibleCellPositions_pVisibleCellPositionsSingleton.n (length self.visibleCellPositions_pVisibleCellPositionsSingleton)) 1) 0 (- 1)]
        (for [index2 (- (or (. (. self.visibleCellPositions_pVisibleCellPositionsSingleton 1) "n") (length (. self.visibleCellPositions_pVisibleCellPositionsSingleton 1))) 1) 0 (- 1)]
          (tset (. self.visibleCellPositions_pVisibleCellPositionsSingleton (+ index 1)) (+ index2 1) (. (. self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton (+ index 1)) (+ index2 1)))))))
  (set self.currentIndex_pVisibleCellPositionsSingleton (- (band (+ (+ self.currentIndex_pVisibleCellPositionsSingleton 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (> self.currentIndex_pVisibleCellPositionsSingleton 10)
    (do
      (set self.currentIndex_pVisibleCellPositionsSingleton 0))))
(fn VisibleCellPositionsSingleton.shouldProcess [self]
  (if (rawequal self.currentIndex_pVisibleCellPositionsSingleton 0)
    (do
      true)
    (do
      false)))
(fn VisibleCellPositionsSingleton.addCellPositions [self list_jf]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var cellPosition (list_jf:get index))
    (do
      (var (java_a java_i) (values (. self.visibleCellPositions_pVisibleCellPositionsSingleton (+ (cellPosition:getRow) 1)) (cellPosition:getColumn)))
      (tset java_a (+ java_i 1) (- (band (+ (+ (. java_a (+ java_i 1)) 1) 0x8000) 0xFFFF) 0x8000)))))
(fn VisibleCellPositionsSingleton.isVisible [self cellPosition]
  (if (> (. (. self.visibleCellPositions_pVisibleCellPositionsSingleton (+ (cellPosition:getRow) 1)) (+ (cellPosition:getColumn) 1)) 0)
    (do
      true)
    (do
      false)))
(fn VisibleCellPositionsSingleton.move [self dx dy]
  (: (self:getSimpleTiledLayer) "moveDXY" dx dy)
  (values))
(fn VisibleCellPositionsSingleton.paint [self graphics]
  (self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton:paint graphics self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton)
  (values))
(fn VisibleCellPositionsSingleton.setSimpleTiledLayer [self simpleTiledLayer]
  (set self.simpleTiledLayer_pVisibleCellPositionsSingleton simpleTiledLayer))
(fn VisibleCellPositionsSingleton.getSimpleTiledLayer [self]
  self.simpleTiledLayer_pVisibleCellPositionsSingleton)
(set VisibleCellPositionsSingleton.instance_f (VisibleCellPositionsSingleton.new))
VisibleCellPositionsSingleton

