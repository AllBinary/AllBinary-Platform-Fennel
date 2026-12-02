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
;; package org.allbinary.game.part
(var CountedLayersHudPaintable {})
(tset package.loaded "org.allbinary.game.part.CountedLayersHudPaintable" CountedLayersHudPaintable)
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
(var PickedUpLayerInterfaceFactoryInterface (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var CountedLayerInterfaceFactoryPart (java_lazy "org.allbinary.game.part.CountedLayerInterfaceFactoryPart"))
(var PartInterface (java_lazy "org.allbinary.game.part.PartInterface"))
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
(set CountedLayersHudPaintable.__index CountedLayersHudPaintable)
(set CountedLayersHudPaintable.className "CountedLayersHudPaintable")
(set CountedLayersHudPaintable.javaClassName "org.allbinary.game.part.CountedLayersHudPaintable")
(set CountedLayersHudPaintable.java_implements " PaintableInterface UpdateMyFontInterface ")
(do
  (set CountedLayersHudPaintable.java_interfaces (fn []
      [PaintableInterface UpdateMyFontInterface])))
(fn CountedLayersHudPaintable._init_fields [self]
  (set self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (if (= self.partInterfaceArray nil)
    (do
      (set self.partInterfaceArray nil)))
  (if (= self.countedTotalStringColor nil)
    (do
      (set self.countedTotalStringColor 0)))
  (if (= self.countedPartsBorder nil)
    (do
      (set self.countedPartsBorder 0)))
  (if (= self.startIndex nil)
    (do
      (set self.startIndex 0)))
  (if (= self.dropSize nil)
    (do
      (set self.dropSize 0)))
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (if (= self.height nil)
    (do
      (set self.height 0))))
(fn CountedLayersHudPaintable._jinit [self partInterfaceArray dropSize startIndex countedTotalStringColor countedPartsBorder]
  (CountedLayersHudPaintable._init_fields self)
  (set self.partInterfaceArray partInterfaceArray)
  (set self.startIndex startIndex)
  (set self.countedTotalStringColor countedTotalStringColor)
  (set self.countedPartsBorder countedPartsBorder)
  (set self.dropSize dropSize)
  self)
(fn CountedLayersHudPaintable.new [...]
  (var self (setmetatable {} CountedLayersHudPaintable))
  (CountedLayersHudPaintable._jinit self ...)
  self)
(fn CountedLayersHudPaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.height (font:getHeight))
  (if (> self.dropSize (font:getHeight))
    (do
      (set self.height self.dropSize)))
  (if (rawequal CountedLayersHudPaintable.XXStringWidth 0)
    (do
      (var XXString "XX")
      (set CountedLayersHudPaintable.XXStringWidth (font:stringWidth XXString))))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(fn CountedLayersHudPaintable.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (var lastWidth (self.displayInfoSingleton:getLastWidth))
  (var widthEdge (- lastWidth self.dropSize))
  (var size (or self.partInterfaceArray.n (length self.partInterfaceArray)))
  (var count 0)
  (var y 0)
  (var countedLayerInterfaceFactory nil)
  (var pickedUpLayerInterfaceFactoryInterface nil)
  (var layerInterface nil)
  (var charArray nil)
  (for [index self.startIndex (- size 1)]
    (set countedLayerInterfaceFactory (. self.partInterfaceArray (+ index 1)))
    (if (> (countedLayerInterfaceFactory:getTotal) 0)
      (do
        (set pickedUpLayerInterfaceFactoryInterface (countedLayerInterfaceFactory:getCountedPickedUpLayerInterfaceFactory))
        (set layerInterface (pickedUpLayerInterfaceFactoryInterface:getIconLayer))
        (set y (+ 40 (* count self.height)))
        (layerInterface:setPosition widthEdge y (layerInterface:getZP))
        (layerInterface:paint graphics)
        (graphics:setColor self.countedTotalStringColor)
        (countedLayerInterfaceFactory:paint graphics)
        (set charArray (countedLayerInterfaceFactory:getTotalString))
        (graphics:drawChars charArray 0 (or charArray.n (length charArray)) (- widthEdge (countedLayerInterfaceFactory:getXOffset)) y 0)
        (set count (+ count 1)))))
  (if (> count 0)
    (do
      (graphics:setColor self.countedPartsBorder)
      (graphics:drawRect (- lastWidth (+ CountedLayersHudPaintable.XXStringWidth self.dropSize)) 40 (+ CountedLayersHudPaintable.XXStringWidth self.dropSize) (+ (* count self.height) 3)))))
(fn CountedLayersHudPaintable.paintThreed [self graphics] nil)
(set CountedLayersHudPaintable.XXStringWidth 0)
CountedLayersHudPaintable

