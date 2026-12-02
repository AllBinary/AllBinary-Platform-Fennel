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
;; package org.allbinary.game.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AllBinaryTiledLayer {})
(tset package.loaded "org.allbinary.game.layer.AllBinaryTiledLayer" AllBinaryTiledLayer)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var Layer (require "org.allbinary.layer.Layer"))
(var NamedInterface (java_lazy "org.allbinary.layer.NamedInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set AllBinaryTiledLayer.__index AllBinaryTiledLayer)
(set AllBinaryTiledLayer.className "AllBinaryTiledLayer")
(set AllBinaryTiledLayer.javaClassName "org.allbinary.game.layer.AllBinaryTiledLayer")
(setmetatable AllBinaryTiledLayer {"__index" Layer})
(set AllBinaryTiledLayer.java_implements " NamedInterface PaintableInterface ")
(do
  (set AllBinaryTiledLayer.java_interfaces (fn []
      [NamedInterface PaintableInterface])))
(fn AllBinaryTiledLayer._init_fields [self]
  (if (= self.cellWidth nil)
    (do
      (set self.cellWidth 0)))
  (if (= self.cellHeight nil)
    (do
      (set self.cellHeight 0)))
  (if (= self.halfWidth nil)
    (do
      (set self.halfWidth 0)))
  (if (= self.halfHeight nil)
    (do
      (set self.halfHeight 0)))
  (if (= self.halfCellWidth nil)
    (do
      (set self.halfCellWidth 0)))
  (if (= self.halfCellHeight nil)
    (do
      (set self.halfCellHeight 0)))
  (if (= self.dataId nil)
    (do
      (set self.dataId nil))))
(fn AllBinaryTiledLayer._jinit [self dataId width height cellWidth cellHeight]
  (java_super_init Layer self 0 0)
  (AllBinaryTiledLayer._init_fields self)
  (set self.dataId dataId)
  (self:setLayerWidth width)
  (self:setLayerHeight height)
  ((java_super Layer "setPosition" 3) self 0 0 0)
  (set self.cellWidth cellWidth)
  (set self.cellHeight cellHeight)
  (set self.halfWidth (// (pick-values 1 (self:getWidth)) (lshift 1 1)))
  (set self.halfHeight (// (pick-values 1 (self:getHeight)) (lshift 1 1)))
  (set self.halfCellWidth (// cellWidth (lshift 1 1)))
  (set self.halfCellHeight (// cellHeight (lshift 1 1)))
  self)
(fn AllBinaryTiledLayer.new [...]
  (var self (setmetatable {} AllBinaryTiledLayer))
  (AllBinaryTiledLayer._jinit self ...)
  self)
(fn AllBinaryTiledLayer.setCells [self mapTwoDArray]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Start: r: ")
  (stringBuffer:appendint (or mapTwoDArray.n (length mapTwoDArray)))
  (stringBuffer:append " c: ")
  (stringBuffer:appendint (or (. (. mapTwoDArray 1) "n") (length (. mapTwoDArray 1))))
  (stringBuffer:append " rows: ")
  (stringBuffer:appendint (self:getRows))
  (stringBuffer:append " columns: ")
  (stringBuffer:appendint (self:getColumns))
  (self.logUtil:putF (tostring stringBuffer) self "setCells")
  (var rows (self:getRows))
  (var columns (self:getColumns))
  (for [col 0 (- columns 1)]
    (for [row 0 (- rows 1)]
      (self:setCell col row (. (. mapTwoDArray (+ row 1)) (+ col 1))))))
(do
  (java_overload AllBinaryTiledLayer "setCells" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))))))
(fn AllBinaryTiledLayer.updateCells [self mapTwoDArray fromTileId toTileId]
  (var rows (self:getRows))
  (var columns (self:getColumns))
  (for [col 0 (- columns 1)]
    (for [row 0 (- rows 1)]
      (if (rawequal fromTileId (. (. mapTwoDArray (+ row 1)) (+ col 1)))
        (do
          (tset (. mapTwoDArray (+ row 1)) (+ col 1) toTileId)
          (self:setCell col row (. (. mapTwoDArray (+ row 1)) (+ col 1))))))))
(do
  (java_overload AllBinaryTiledLayer "updateCells" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn AllBinaryTiledLayer.getName [self]
  (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
(java_overload AllBinaryTiledLayer "getName" 0)
(fn AllBinaryTiledLayer.paint [self graphics] nil)
(do
  (java_overload AllBinaryTiledLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryTiledLayer.paintThreed [self graphics] nil)
(do
  (java_overload AllBinaryTiledLayer "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryTiledLayer.getX2 [self]
  (+ self.x (self:getWidth)))
(java_overload AllBinaryTiledLayer "getX2" 0)
(fn AllBinaryTiledLayer.getY2 [self]
  (+ self.y (self:getHeight)))
(java_overload AllBinaryTiledLayer "getY2" 0)
(fn AllBinaryTiledLayer.getZ2 [self]
  (java_int (+ self.z (self:getDepth))))
(java_overload AllBinaryTiledLayer "getZ2" 0)
(fn AllBinaryTiledLayer.getCellWidth [self]
  self.cellWidth)
(java_overload AllBinaryTiledLayer "getCellWidth" 0)
(fn AllBinaryTiledLayer.getCellHeight [self]
  self.cellHeight)
(java_overload AllBinaryTiledLayer "getCellHeight" 0)
(fn AllBinaryTiledLayer.getCell [self col row]
  (- 1))
(do
  (java_overload AllBinaryTiledLayer "getCell" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryTiledLayer.getColumns [self]
  (- 1))
(java_overload AllBinaryTiledLayer "getColumns" 0)
(fn AllBinaryTiledLayer.getRows [self]
  (- 1))
(java_overload AllBinaryTiledLayer "getRows" 0)
(fn AllBinaryTiledLayer.setCell [self col row tileIndex] nil)
(do
  (java_overload AllBinaryTiledLayer "setCell" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn AllBinaryTiledLayer.getHalfWidth [self]
  self.halfWidth)
(java_overload AllBinaryTiledLayer "getHalfWidth" 0)
(fn AllBinaryTiledLayer.getHalfHeight [self]
  self.halfHeight)
(java_overload AllBinaryTiledLayer "getHalfHeight" 0)
(fn AllBinaryTiledLayer.getDataId [self]
  self.dataId)
(java_overload AllBinaryTiledLayer "getDataId" 0)
(fn AllBinaryTiledLayer.getHalfCellWidth [self]
  self.halfCellWidth)
(java_overload AllBinaryTiledLayer "getHalfCellWidth" 0)
(fn AllBinaryTiledLayer.getHalfCellHeight [self]
  self.halfCellHeight)
(java_overload AllBinaryTiledLayer "getHalfCellHeight" 0)
(fn AllBinaryTiledLayer.isOnTileLayer [self column row]
  (if (and (and (and (> (self:getColumns) column) (> (self:getRows) row)) (>= row 0)) (>= column 0))
    (do
      true)
    (do
      false)))
(do
  (java_overload AllBinaryTiledLayer "isOnTileLayer" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryTiledLayer.getAnimatedTile [self animationTileIndex]
  animationTileIndex)
(do
  (java_overload AllBinaryTiledLayer "getAnimatedTile" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
AllBinaryTiledLayer

