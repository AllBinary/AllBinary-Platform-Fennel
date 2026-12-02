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
(var AllBinaryJ2METiledLayer {})
(tset package.loaded "org.allbinary.game.layer.AllBinaryJ2METiledLayer" AllBinaryJ2METiledLayer)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var TiledLayer (java_lazy "javax.microedition.lcdui.game.TiledLayer"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AllBinaryTiledLayer (require "org.allbinary.game.layer.AllBinaryTiledLayer"))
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
(set AllBinaryJ2METiledLayer.__index AllBinaryJ2METiledLayer)
(set AllBinaryJ2METiledLayer.className "AllBinaryJ2METiledLayer")
(set AllBinaryJ2METiledLayer.javaClassName "org.allbinary.game.layer.AllBinaryJ2METiledLayer")
(setmetatable AllBinaryJ2METiledLayer {"__index" AllBinaryTiledLayer})
(fn AllBinaryJ2METiledLayer._init_fields [self]
  (if (= self.tiledLayerP nil)
    (do
      (set self.tiledLayerP nil)))
  (if (= self.debugColor nil)
    (do
      (set self.debugColor 0)))
  (set self.font2 (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN 4)))
(fn AllBinaryJ2METiledLayer._jinit [self dataId tiledLayer mapTwoDArray debugColor]
  (java_super_init AllBinaryTiledLayer self dataId (tiledLayer:getWidth) (tiledLayer:getHeight) (tiledLayer:getCellWidth) (tiledLayer:getCellHeight))
  (AllBinaryJ2METiledLayer._init_fields self)
  (set self.tiledLayerP tiledLayer)
  (set self.debugColor debugColor)
  (self:setCells mapTwoDArray)
  self)
(fn AllBinaryJ2METiledLayer.new [...]
  (var self (setmetatable {} AllBinaryJ2METiledLayer))
  (AllBinaryJ2METiledLayer._jinit self ...)
  self)
(fn AllBinaryJ2METiledLayer.paint [self graphics]
  (self.tiledLayerP:paint graphics)
  (values))
(do
  (java_overload AllBinaryJ2METiledLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryJ2METiledLayer.paintDebug [self graphics]
  (var font (graphics:getFont))
  (graphics:setFont self.font2)
  (graphics:setColor self.debugColor)
  (var x (self.tiledLayerP:getX))
  (var y (self.tiledLayerP:getY))
  (var firstColumn 0)
  (var firstRow 0)
  (var totalColumns (self.tiledLayerP:getColumns))
  (var totalRows (self.tiledLayerP:getRows))
  (var x0 x)
  (var tile 0)
  (var tileHeight (self.tiledLayerP:getCellHeight))
  (var tileWidth (self.tiledLayerP:getCellWidth))
  (var commonSeps (CommonSeps.getInstance))
  (var stringMaker (StringMaker.new))
  (do
    (var rowIndex firstRow)
    (while (< rowIndex totalRows)
      (set x x0)
      (do
        (var columnIndex firstColumn)
        (while (< columnIndex totalColumns)
          (var jf_go_continue_N66931 false)
          (do
            (set tile (self.tiledLayerP:getCell columnIndex rowIndex))
            (if (< tile 0)
              (do
                (set tile (self.tiledLayerP:getAnimatedTile tile))))
            (if (rawequal tile 0)
              (do
                (set jf_go_continue_N66931 true)))
            (when (not jf_go_continue_N66931)
              (set tile (- tile 1))
              (stringMaker:delete 0 (: stringMaker "length"))
              (graphics:drawString (tostring (: (: (: (: (stringMaker:appendint columnIndex) "append" commonSeps.COMMA) "appendint" rowIndex) "append" commonSeps.COLON) "appendint" tile)) (+ x 5) (+ y 10) 0)))
          (set jf_go_continue_N66931 false)
          (set columnIndex (+ columnIndex 1))
          (set x (+ x tileWidth))))
      (set rowIndex (+ rowIndex 1))
      (set y (+ y tileHeight))))
  (graphics:setFont font)
  (values))
(do
  (java_overload AllBinaryJ2METiledLayer "paintDebug" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryJ2METiledLayer.moveDXY [self dx dy]
  (self.tiledLayerP:move dx dy)
  ((java_super AllBinaryTiledLayer "moveDXY" 2) self (- dx) (- dy))
  (values))
(do
  (java_overload AllBinaryJ2METiledLayer "moveDXY" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryJ2METiledLayer.setPosition [self x y z]
  (self.tiledLayerP:setPosition x y)
  ((java_super AllBinaryTiledLayer "setPosition" 3) self (- x) (- y) z)
  (values))
(do
  (java_overload AllBinaryJ2METiledLayer "setPosition" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn AllBinaryJ2METiledLayer.getTiledLayer [self]
  self.tiledLayerP)
(java_overload AllBinaryJ2METiledLayer "getTiledLayer" 0)
(fn AllBinaryJ2METiledLayer.getCellWidth [self]
  (self.tiledLayerP:getCellWidth))
(java_overload AllBinaryJ2METiledLayer "getCellWidth" 0)
(fn AllBinaryJ2METiledLayer.getCellHeight [self]
  (self.tiledLayerP:getCellHeight))
(java_overload AllBinaryJ2METiledLayer "getCellHeight" 0)
(fn AllBinaryJ2METiledLayer.getCell [self col row]
  (self.tiledLayerP:getCell col row))
(do
  (java_overload AllBinaryJ2METiledLayer "getCell" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryJ2METiledLayer.getColumns [self]
  (self.tiledLayerP:getColumns))
(java_overload AllBinaryJ2METiledLayer "getColumns" 0)
(fn AllBinaryJ2METiledLayer.getRows [self]
  (self.tiledLayerP:getRows))
(java_overload AllBinaryJ2METiledLayer "getRows" 0)
(fn AllBinaryJ2METiledLayer.setCell [self col row index]
  (self.tiledLayerP:setCell col row index)
  (values))
(do
  (java_overload AllBinaryJ2METiledLayer "setCell" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn AllBinaryJ2METiledLayer.getAnimatedTile [self animationTileIndex]
  (self.tiledLayerP:getAnimatedTile animationTileIndex))
(do
  (java_overload AllBinaryJ2METiledLayer "getAnimatedTile" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
AllBinaryJ2METiledLayer

