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
;; package org.allbinary.layer
(var Layer {})
(tset package.loaded "org.allbinary.layer.Layer" Layer)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set Layer.__index Layer)
(set Layer.className "Layer")
(set Layer.javaClassName "org.allbinary.layer.Layer")
(fn Layer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.x nil)
    (do
      (set self.x 0)))
  (if (= self.y nil)
    (do
      (set self.y 0)))
  (set self.z 3)
  (if (= self.width_pLayer nil)
    (do
      (set self.width_pLayer 0)))
  (if (= self.height_pLayer nil)
    (do
      (set self.height_pLayer 0)))
  (set self.visible_pLayer true))
(fn Layer._jinit [self width height]
  (Layer._init_fields self)
  (self:setLayerWidth width)
  (self:setLayerHeight height)
  self)
(fn Layer.new [...]
  (var self (setmetatable {} Layer))
  (Layer._jinit self ...)
  self)
(fn Layer.setPosition [self x y z]
  (set self.x x)
  (set self.y y)
  (set self.z z))
(fn Layer.moveDXY [self dx dy]
  (set self.x (- (band (+ (+ self.x dx) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.y (- (band (+ (+ self.y dy) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(fn Layer.moveDXYZ [self dx dy dz]
  (set self.x (- (band (+ (+ self.x dx) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.y (- (band (+ (+ self.y dy) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.z (- (band (+ (+ self.z dz) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(fn Layer.getXP [self]
  self.x)
(fn Layer.getYP [self]
  self.y)
(fn Layer.getZP [self]
  self.z)
(fn Layer.getWidth [self]
  self.width_pLayer)
(fn Layer.getHeight [self]
  self.height_pLayer)
(fn Layer.getDepth [self]
  0)
(fn Layer.setVisible [self visible]
  (set self.visible_pLayer visible))
(fn Layer.isVisible [self]
  self.visible_pLayer)
(fn Layer.paint [self graphics]
  (var commonStrings (CommonStrings.getInstance))
  (var canvasStrings (CanvasStrings.getInstance))
  (self.logUtil:putF commonStrings.NOT_IMPLEMENTED self canvasStrings.PAINT)
  (values))
(fn Layer.setLayerWidth [self width]
  (if (< width 0)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new")) 0)))
  (set self.width_pLayer width))
(fn Layer.setLayerHeight [self height]
  (if (< height 0)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new")) 0)))
  (set self.height_pLayer height))
(fn Layer.toStringAppend [self stringBuffer] nil)
(set Layer.ID (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
Layer

