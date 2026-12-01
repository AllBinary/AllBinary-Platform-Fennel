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
;; package org.allbinary.media.graphics.geography.map.drop
(var DropCellPositionHistory {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory" DropCellPositionHistory)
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
(var CellPositionFactory (java_lazy "org.allbinary.graphics.CellPositionFactory"))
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
(set DropCellPositionHistory.__index DropCellPositionHistory)
(set DropCellPositionHistory.className "DropCellPositionHistory")
(set DropCellPositionHistory.javaClassName "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory")
(fn DropCellPositionHistory._init_fields [self]
  (set self.cellPositionFactory (CellPositionFactory.getInstance))
  (set self.positionList (BasicArrayListD.new))
  (set self.layerList (BasicArrayListD.new)))
(fn DropCellPositionHistory._jinit [self]
  (DropCellPositionHistory._init_fields self)
  self)
(fn DropCellPositionHistory.new []
  (DropCellPositionHistory._jinit (setmetatable {} DropCellPositionHistory)))
(fn DropCellPositionHistory.getInstance []
  DropCellPositionHistory.SINGLETON)
(fn DropCellPositionHistory.add [self cellPosition layerInterface]
  (self.positionList:add cellPosition)
  (self.layerList:add layerInterface)
  (values))
(fn DropCellPositionHistory.addAll [self list_jf layerInterface]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (self:add (list_jf:get index) layerInterface)))
(fn DropCellPositionHistory.remove [self cellPosition]
  (var index (self.positionList:indexOf cellPosition))
  (if (>= index 0)
    (do
      (self.positionList:removeAt index)
      (self.layerList:removeAt index))))
(fn DropCellPositionHistory.removeAll [self layerInterface]
  (var index 0)
  (while (not (rawequal index (- 1)))
    (set index (self.layerList:indexOf layerInterface))
    (if (>= index 0)
      (do
        (self.positionList:removeAt index)
        (self.layerList:removeAt index)))))
(fn DropCellPositionHistory.clear [self]
  (self.positionList:clear)
  (self.layerList:clear)
  (values))
(fn DropCellPositionHistory.isCellPositionWithDrop [self cellPosition]
  (self.positionList:contains cellPosition))
(fn DropCellPositionHistory.anyCellPositionWithDrop [self list_jf]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_20]
    (if (self:isCellPositionWithDrop (list_jf:get index))
      (do
        (set jf_ret_20 true) (set jf_val_20 true))))
  (if jf_ret_20 jf_val_20
    (do
    false)))
(fn DropCellPositionHistory.getCellPositionWithDrop [self list_jf]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var cellPosition nil)
  (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_22]
    (set cellPosition (list_jf:get index))
    (if (self:isCellPositionWithDrop cellPosition)
      (do
        (set jf_ret_22 true) (set jf_val_22 cellPosition))))
  (if jf_ret_22 jf_val_22
    (do
    self.cellPositionFactory.NONE)))
(fn DropCellPositionHistory.getLayerInterface [self cellPosition]
  (var index (self.positionList:indexOf cellPosition))
  (if (>= index 0)
    (do
      (self.layerList:get index))
    (do
      AllBinaryLayer.NULL_ALLBINARY_LAYER)))
(set DropCellPositionHistory.SINGLETON (DropCellPositionHistory.new))
DropCellPositionHistory

