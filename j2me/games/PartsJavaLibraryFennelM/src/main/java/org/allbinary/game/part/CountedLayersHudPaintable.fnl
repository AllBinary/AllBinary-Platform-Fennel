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
(set CountedLayersHudPaintable.__index CountedLayersHudPaintable)
(set CountedLayersHudPaintable.className "CountedLayersHudPaintable")
(set CountedLayersHudPaintable.javaClassName "org.allbinary.game.part.CountedLayersHudPaintable")
(set CountedLayersHudPaintable.java_implements " PaintableInterface UpdateMyFontInterface ")
(do
  (set CountedLayersHudPaintable.java_interfaces (fn []
      [PaintableInterface UpdateMyFontInterface])))
(fn CountedLayersHudPaintable._init_fields [self]
  (set self.displayInfoSingleton_pCountedLayersHudPaintable (DisplayInfoSingleton.getInstance))
  (if (= self.partInterfaceArray_pCountedLayersHudPaintable nil)
    (do
      (set self.partInterfaceArray_pCountedLayersHudPaintable nil)))
  (if (= self.countedTotalStringColor_pCountedLayersHudPaintable nil)
    (do
      (set self.countedTotalStringColor_pCountedLayersHudPaintable 0)))
  (if (= self.countedPartsBorder_pCountedLayersHudPaintable nil)
    (do
      (set self.countedPartsBorder_pCountedLayersHudPaintable 0)))
  (if (= self.startIndex_pCountedLayersHudPaintable nil)
    (do
      (set self.startIndex_pCountedLayersHudPaintable 0)))
  (if (= self.dropSize_pCountedLayersHudPaintable nil)
    (do
      (set self.dropSize_pCountedLayersHudPaintable 0)))
  (set self.myFontProcessor_pCountedLayersHudPaintable (UpdateMyFontProcessor.new self))
  (if (= self.height_pCountedLayersHudPaintable nil)
    (do
      (set self.height_pCountedLayersHudPaintable 0))))
(fn CountedLayersHudPaintable._jinit [self partInterfaceArray dropSize startIndex countedTotalStringColor countedPartsBorder]
  (CountedLayersHudPaintable._init_fields self)
  (set self.partInterfaceArray_pCountedLayersHudPaintable partInterfaceArray)
  (set self.startIndex_pCountedLayersHudPaintable startIndex)
  (set self.countedTotalStringColor_pCountedLayersHudPaintable countedTotalStringColor)
  (set self.countedPartsBorder_pCountedLayersHudPaintable countedPartsBorder)
  (set self.dropSize_pCountedLayersHudPaintable dropSize)
  self)
(fn CountedLayersHudPaintable.new [...]
  (var self (setmetatable {} CountedLayersHudPaintable))
  (CountedLayersHudPaintable._jinit self ...)
  self)
(fn CountedLayersHudPaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.height_pCountedLayersHudPaintable (font:getHeight))
  (if (> self.dropSize_pCountedLayersHudPaintable (font:getHeight))
    (do
      (set self.height_pCountedLayersHudPaintable self.dropSize_pCountedLayersHudPaintable)))
  (if (rawequal CountedLayersHudPaintable.XXStringWidth 0)
    (do
      (var XXString "XX")
      (set CountedLayersHudPaintable.XXStringWidth (font:stringWidth XXString))))
  (set self.myFontProcessor_pCountedLayersHudPaintable (MyFontProcessor.getInstance)))
(fn CountedLayersHudPaintable.paint [self graphics]
  (self.myFontProcessor_pCountedLayersHudPaintable:process graphics)
  (var lastWidth (self.displayInfoSingleton_pCountedLayersHudPaintable:getLastWidth))
  (var widthEdge (- (band (+ (- lastWidth self.dropSize_pCountedLayersHudPaintable) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var size (or self.partInterfaceArray_pCountedLayersHudPaintable.n (length self.partInterfaceArray_pCountedLayersHudPaintable)))
  (var count 0)
  (var y 0)
  (var countedLayerInterfaceFactory nil)
  (var pickedUpLayerInterfaceFactoryInterface nil)
  (var layerInterface nil)
  (var charArray nil)
  (for [index self.startIndex_pCountedLayersHudPaintable (- size 1)]
    (set countedLayerInterfaceFactory (. self.partInterfaceArray_pCountedLayersHudPaintable (+ index 1)))
    (if (> (countedLayerInterfaceFactory:getTotal) 0)
      (do
        (set pickedUpLayerInterfaceFactoryInterface (countedLayerInterfaceFactory:getCountedPickedUpLayerInterfaceFactory))
        (set layerInterface (pickedUpLayerInterfaceFactoryInterface:getIconLayer))
        (set y (- (band (+ (+ 40 (* count self.height_pCountedLayersHudPaintable)) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (layerInterface:setPosition widthEdge y (layerInterface:getZP))
        (layerInterface:paint graphics)
        (graphics:setColor self.countedTotalStringColor_pCountedLayersHudPaintable)
        (countedLayerInterfaceFactory:paint graphics)
        (set charArray (countedLayerInterfaceFactory:getTotalString))
        (graphics:drawChars charArray 0 (or charArray.n (length charArray)) (- (band (+ (- widthEdge (countedLayerInterfaceFactory:getXOffset)) 0x80000000) 0xFFFFFFFF) 0x80000000) y 0)
        (set count (- (band (+ (+ count 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
  (if (> count 0)
    (do
      (graphics:setColor self.countedPartsBorder_pCountedLayersHudPaintable)
      (graphics:drawRect (- (band (+ (- lastWidth (+ CountedLayersHudPaintable.XXStringWidth self.dropSize_pCountedLayersHudPaintable)) 0x80000000) 0xFFFFFFFF) 0x80000000) 40 (- (band (+ (+ CountedLayersHudPaintable.XXStringWidth self.dropSize_pCountedLayersHudPaintable) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (* count self.height_pCountedLayersHudPaintable) 3) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
(fn CountedLayersHudPaintable.paintThreed [self graphics] nil)
(set CountedLayersHudPaintable.XXStringWidth 0)
CountedLayersHudPaintable

