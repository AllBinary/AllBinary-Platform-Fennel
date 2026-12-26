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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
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
(set WaypointCellPositionHistory.__index WaypointCellPositionHistory)
(set WaypointCellPositionHistory.className "WaypointCellPositionHistory")
(set WaypointCellPositionHistory.javaClassName "org.allbinary.game.layer.waypoint.WaypointCellPositionHistory")
(fn WaypointCellPositionHistory._init_fields [self]
  (set self.positionList_pWaypointCellPositionHistory (BasicArrayListD.new))
  (set self.layerList_pWaypointCellPositionHistory (BasicArrayListD.new)))
(fn WaypointCellPositionHistory._jinit [self]
  (WaypointCellPositionHistory._init_fields self)
  self)
(fn WaypointCellPositionHistory.new []
  (WaypointCellPositionHistory._jinit (setmetatable {} WaypointCellPositionHistory)))
(fn WaypointCellPositionHistory.getInstance []
  WaypointCellPositionHistory.SINGLETON)
(fn WaypointCellPositionHistory.add [self cellPosition layerInterface]
  (self.positionList_pWaypointCellPositionHistory:add cellPosition)
  (self.layerList_pWaypointCellPositionHistory:add layerInterface)
  (values))
(fn WaypointCellPositionHistory.addList [self list_jf layerInterface]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (self:add (list_jf:get index) layerInterface)))
(fn WaypointCellPositionHistory.remove [self cellPosition]
  (var index (self.positionList_pWaypointCellPositionHistory:indexOf cellPosition))
  (if (>= index 0)
    (do
      (self.positionList_pWaypointCellPositionHistory:removeAt index)
      (self.layerList_pWaypointCellPositionHistory:removeAt index))))
(fn WaypointCellPositionHistory.removeLayer [self layerInterface]
  (var index 0)
  (while (not (rawequal index (- 1)))
    (set index (self.layerList_pWaypointCellPositionHistory:indexOf layerInterface))
    (if (>= index 0)
      (do
        (self.positionList_pWaypointCellPositionHistory:removeAt index)
        (self.layerList_pWaypointCellPositionHistory:removeAt index)))))
(fn WaypointCellPositionHistory.clear [self]
  (self.positionList_pWaypointCellPositionHistory:clear)
  (self.layerList_pWaypointCellPositionHistory:clear)
  (values))
(fn WaypointCellPositionHistory.isCellPositionWithDrop [self cellPosition]
  (self.positionList_pWaypointCellPositionHistory:contains cellPosition))
(fn WaypointCellPositionHistory.anyCellPositionWithDrop [self list_jf]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (for [index (- (list_jf:size) 1) 0 (- 1) &until jf_ret_27]
    (if (self:isCellPositionWithDrop (list_jf:get index))
      (do
        (set jf_ret_27 true) (set jf_val_27 true))))
  (if jf_ret_27 jf_val_27
    (do
    false)))
(fn WaypointCellPositionHistory.getLayerInterface [self cellPosition]
  (var index (self.positionList_pWaypointCellPositionHistory:indexOf cellPosition))
  (if (>= index 0)
    (do
      (self.layerList_pWaypointCellPositionHistory:get index))
    (do
      AllBinaryLayer.NULL_ALLBINARY_LAYER)))
(set WaypointCellPositionHistory.SINGLETON (WaypointCellPositionHistory.new))
WaypointCellPositionHistory

