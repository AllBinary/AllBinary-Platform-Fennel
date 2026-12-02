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
(var CountedLayerInterfaceFactoryPart {})
(tset package.loaded "org.allbinary.game.part.CountedLayerInterfaceFactoryPart" CountedLayerInterfaceFactoryPart)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var CountedPickedUpLayerInterfaceFactory (java_lazy "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var PartInterface (require "org.allbinary.game.part.PartInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set CountedLayerInterfaceFactoryPart.__index CountedLayerInterfaceFactoryPart)
(set CountedLayerInterfaceFactoryPart.className "CountedLayerInterfaceFactoryPart")
(set CountedLayerInterfaceFactoryPart.javaClassName "org.allbinary.game.part.CountedLayerInterfaceFactoryPart")
(set CountedLayerInterfaceFactoryPart.java_implements " PartInterface UpdateMyFontInterface ")
(do
  (set CountedLayerInterfaceFactoryPart.java_interfaces (fn []
      [PartInterface UpdateMyFontInterface])))
(fn CountedLayerInterfaceFactoryPart._init_fields [self]
  (set self.updateMyFontProcessor (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor self.updateMyFontProcessor)
  (set self.animationInterface (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (if (= self.total nil)
    (do
      (set self.total 0)))
  (set self.totalString (. (NullUtil.getInstance) "NULL_CHAR_ARRAY"))
  (if (= self.xOffset nil)
    (do
      (set self.xOffset 0)))
  (set self.countedPickedUpLayerInterfaceFactory CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY)
  (if (= self.primitiveLongUtil nil)
    (do
      (set self.primitiveLongUtil nil))))
(fn CountedLayerInterfaceFactoryPart._jinit [self total countedPickedUpLayerInterfaceFactory]
  (CountedLayerInterfaceFactoryPart._init_fields self)
  (set self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 1000))
  (self:init total countedPickedUpLayerInterfaceFactory)
  self)
(fn CountedLayerInterfaceFactoryPart.new [...]
  (var self (setmetatable {} CountedLayerInterfaceFactoryPart))
  (CountedLayerInterfaceFactoryPart._jinit self ...)
  self)
(fn CountedLayerInterfaceFactoryPart.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (self:setXOffset (+ (font:charsWidth self.totalString 0 (self.primitiveLongUtil:getCurrentTotalDigits)) (// (pick-values 1 (font:getSize)) (lshift 1 1))))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(fn CountedLayerInterfaceFactoryPart.init [self total countedPickedUpLayerInterfaceFactory]
  (self:setCountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
  (set self.total total))
(fn CountedLayerInterfaceFactoryPart.getInstance [self hashtable x y z]
  (if (> self.total 0)
    (do
      (self:setTotal (- self.total 1))
      (: (self:getCountedPickedUpLayerInterfaceFactory) "getNextInstance" hashtable x y z))
    (do
      (error ((. (require "java.lang.Exception") "new") "No more left. Could use a listener to automatically remove") 0)
      (values))))
(fn CountedLayerInterfaceFactoryPart.getTotal [self]
  self.total)
(fn CountedLayerInterfaceFactoryPart.setTotal [self total]
  (set self.total total)
  (set self.totalString (self.primitiveLongUtil:getCharArray total))
  (set self.myFontProcessor self.updateMyFontProcessor))
(fn CountedLayerInterfaceFactoryPart.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (values))
(fn CountedLayerInterfaceFactoryPart.paintThreed [self graphics] nil)
(fn CountedLayerInterfaceFactoryPart.getAnimationInterface [self]
  self.animationInterface)
(fn CountedLayerInterfaceFactoryPart.setAnimationInterface [self animationInterface]
  (set self.animationInterface animationInterface))
(fn CountedLayerInterfaceFactoryPart.getXOffset [self]
  self.xOffset)
(fn CountedLayerInterfaceFactoryPart.setXOffset [self totalStringWidth]
  (set self.xOffset totalStringWidth))
(fn CountedLayerInterfaceFactoryPart.getTotalString [self]
  self.totalString)
(fn CountedLayerInterfaceFactoryPart.getCountedPickedUpLayerInterfaceFactory [self]
  self.countedPickedUpLayerInterfaceFactory)
(fn CountedLayerInterfaceFactoryPart.setCountedPickedUpLayerInterfaceFactory [self countedPickedUpLayerInterfaceFactory]
  (set self.countedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory))
(set CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY (CountedLayerInterfaceFactoryPart.new 0 CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY))
CountedLayerInterfaceFactoryPart

