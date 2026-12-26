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
(set CountedLayerInterfaceFactoryPart.__index CountedLayerInterfaceFactoryPart)
(set CountedLayerInterfaceFactoryPart.className "CountedLayerInterfaceFactoryPart")
(set CountedLayerInterfaceFactoryPart.javaClassName "org.allbinary.game.part.CountedLayerInterfaceFactoryPart")
(set CountedLayerInterfaceFactoryPart.java_implements " PartInterface UpdateMyFontInterface ")
(do
  (set CountedLayerInterfaceFactoryPart.java_interfaces (fn []
      [PartInterface UpdateMyFontInterface])))
(fn CountedLayerInterfaceFactoryPart._init_fields [self]
  (set self.updateMyFontProcessor_pCountedLayerInterfaceFactoryPart (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor_pCountedLayerInterfaceFactoryPart self.updateMyFontProcessor_pCountedLayerInterfaceFactoryPart)
  (set self.animationInterface_pCountedLayerInterfaceFactoryPart (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
  (if (= self.total_pCountedLayerInterfaceFactoryPart nil)
    (do
      (set self.total_pCountedLayerInterfaceFactoryPart 0)))
  (set self.totalString_pCountedLayerInterfaceFactoryPart (. (NullUtil.getInstance) "NULL_CHAR_ARRAY"))
  (if (= self.xOffset_pCountedLayerInterfaceFactoryPart nil)
    (do
      (set self.xOffset_pCountedLayerInterfaceFactoryPart 0)))
  (set self.countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY)
  (if (= self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart nil)
    (do
      (set self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart nil))))
(fn CountedLayerInterfaceFactoryPart._jinit [self total countedPickedUpLayerInterfaceFactory]
  (CountedLayerInterfaceFactoryPart._init_fields self)
  (set self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart (PrimitiveLongUtil.createPowerOfTen 1000))
  (self:init total countedPickedUpLayerInterfaceFactory)
  self)
(fn CountedLayerInterfaceFactoryPart.new [...]
  (var self (setmetatable {} CountedLayerInterfaceFactoryPart))
  (CountedLayerInterfaceFactoryPart._jinit self ...)
  self)
(fn CountedLayerInterfaceFactoryPart.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (self:setXOffset (- (band (+ (+ (font:charsWidth self.totalString_pCountedLayerInterfaceFactoryPart 0 (self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart:getCurrentTotalDigits)) (// (pick-values 1 (font:getSize)) (lshift 1 (band 1 31)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.myFontProcessor_pCountedLayerInterfaceFactoryPart (MyFontProcessor.getInstance)))
(fn CountedLayerInterfaceFactoryPart.init [self total countedPickedUpLayerInterfaceFactory]
  (self:setCountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
  (set self.total_pCountedLayerInterfaceFactoryPart total))
(fn CountedLayerInterfaceFactoryPart.getInstance [self hashtable x y z]
  (if (> self.total_pCountedLayerInterfaceFactoryPart 0)
    (do
      (self:setTotal (- (band (+ (- self.total_pCountedLayerInterfaceFactoryPart 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (: (self:getCountedPickedUpLayerInterfaceFactory) "getNextInstance" hashtable x y z))
    (do
      (error ((. (require "java.lang.Exception") "new") "No more left. Could use a listener to automatically remove") 0)
      (values))))
(fn CountedLayerInterfaceFactoryPart.getTotal [self]
  self.total_pCountedLayerInterfaceFactoryPart)
(fn CountedLayerInterfaceFactoryPart.setTotal [self total]
  (set self.total_pCountedLayerInterfaceFactoryPart total)
  (set self.totalString_pCountedLayerInterfaceFactoryPart (self.primitiveLongUtil_pCountedLayerInterfaceFactoryPart:getCharArray total))
  (set self.myFontProcessor_pCountedLayerInterfaceFactoryPart self.updateMyFontProcessor_pCountedLayerInterfaceFactoryPart))
(fn CountedLayerInterfaceFactoryPart.paint [self graphics]
  (self.myFontProcessor_pCountedLayerInterfaceFactoryPart:process graphics)
  (values))
(fn CountedLayerInterfaceFactoryPart.paintThreed [self graphics] nil)
(fn CountedLayerInterfaceFactoryPart.getAnimationInterface [self]
  self.animationInterface_pCountedLayerInterfaceFactoryPart)
(fn CountedLayerInterfaceFactoryPart.setAnimationInterface [self animationInterface]
  (set self.animationInterface_pCountedLayerInterfaceFactoryPart animationInterface))
(fn CountedLayerInterfaceFactoryPart.getXOffset [self]
  self.xOffset_pCountedLayerInterfaceFactoryPart)
(fn CountedLayerInterfaceFactoryPart.setXOffset [self totalStringWidth]
  (set self.xOffset_pCountedLayerInterfaceFactoryPart totalStringWidth))
(fn CountedLayerInterfaceFactoryPart.getTotalString [self]
  self.totalString_pCountedLayerInterfaceFactoryPart)
(fn CountedLayerInterfaceFactoryPart.getCountedPickedUpLayerInterfaceFactory [self]
  self.countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart)
(fn CountedLayerInterfaceFactoryPart.setCountedPickedUpLayerInterfaceFactory [self countedPickedUpLayerInterfaceFactory]
  (set self.countedPickedUpLayerInterfaceFactory_pCountedLayerInterfaceFactoryPart countedPickedUpLayerInterfaceFactory))
(set CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY (CountedLayerInterfaceFactoryPart.new 0 CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY))
CountedLayerInterfaceFactoryPart

