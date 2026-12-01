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
;; package org.allbinary.game.layer.waypoint
(var WaypointCellPositionHistory {})
(tset package.loaded "org.allbinary.game.layer.waypoint.WaypointCellPositionHistory" WaypointCellPositionHistory)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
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
(set WaypointCellPositionHistory.__index WaypointCellPositionHistory)
(set WaypointCellPositionHistory.className "WaypointCellPositionHistory")
(set WaypointCellPositionHistory.javaClassName "org.allbinary.game.layer.waypoint.WaypointCellPositionHistory")
(fn WaypointCellPositionHistory._init_fields [self]
  (set self.positionList (BasicArrayListD.new))
  (set self.layerList (BasicArrayListD.new)))
(fn WaypointCellPositionHistory._jinit [self]
  (WaypointCellPositionHistory._init_fields self)
  self)
(fn WaypointCellPositionHistory.new []
  (WaypointCellPositionHistory._jinit (setmetatable {} WaypointCellPositionHistory)))
(fn WaypointCellPositionHistory.getInstance []
  WaypointCellPositionHistory.SINGLETON)
(fn WaypointCellPositionHistory.add [self cellPosition layerInterface]
  (self.positionList:add cellPosition)
  (self.layerList:add layerInterface)
  (values))
(fn WaypointCellPositionHistory.addList [self list_jf layerInterface]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (self:add (list_jf:get index) layerInterface)))
(fn WaypointCellPositionHistory.remove [self cellPosition]
  (var index (self.positionList:indexOf cellPosition))
  (if (>= index 0)
    (do
      (self.positionList:removeAt index)
      (self.layerList:removeAt index))))
(fn WaypointCellPositionHistory.removeLayer [self layerInterface]
  (var index 0)
  (while (not (rawequal index (- 1)))
    (set index (self.layerList:indexOf layerInterface))
    (if (>= index 0)
      (do
        (self.positionList:removeAt index)
        (self.layerList:removeAt index)))))
(fn WaypointCellPositionHistory.clear [self]
  (self.positionList:clear)
  (self.layerList:clear)
  (values))
(fn WaypointCellPositionHistory.isCellPositionWithDrop [self cellPosition]
  (self.positionList:contains cellPosition))
(fn WaypointCellPositionHistory.anyCellPositionWithDrop [self list_jf]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_20]
    (if (self:isCellPositionWithDrop (list_jf:get index))
      (do
        (set jf_ret_20 true) (set jf_val_20 true))))
  (if jf_ret_20 jf_val_20
    (do
    false)))
(fn WaypointCellPositionHistory.getLayerInterface [self cellPosition]
  (var index (self.positionList:indexOf cellPosition))
  (if (>= index 0)
    (do
      (self.layerList:get index))
    (do
      AllBinaryLayer.NULL_ALLBINARY_LAYER)))
(set WaypointCellPositionHistory.SINGLETON (WaypointCellPositionHistory.new))
WaypointCellPositionHistory

