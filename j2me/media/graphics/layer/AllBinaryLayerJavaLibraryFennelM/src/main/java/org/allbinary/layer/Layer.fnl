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
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0)))
  (set self.visible true))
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
  (set self.x (+ self.x dx))
  (set self.y (+ self.y dy)))
(fn Layer.moveDXYZ [self dx dy dz]
  (set self.x (+ self.x dx))
  (set self.y (+ self.y dy))
  (set self.z (+ self.z dz)))
(fn Layer.getXP [self]
  self.x)
(fn Layer.getYP [self]
  self.y)
(fn Layer.getZP [self]
  self.z)
(fn Layer.getWidth [self]
  self.width)
(fn Layer.getHeight [self]
  self.height)
(fn Layer.getDepth [self]
  0)
(fn Layer.setVisible [self visible]
  (set self.visible visible))
(fn Layer.isVisible [self]
  self.visible)
(fn Layer.paint [self graphics]
  (var commonStrings (CommonStrings.getInstance))
  (var canvasStrings (CanvasStrings.getInstance))
  (self.logUtil:putF commonStrings.NOT_IMPLEMENTED self canvasStrings.PAINT)
  (values))
(fn Layer.setLayerWidth [self width]
  (if (< width 0)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new")) 0)))
  (set self.width width))
(fn Layer.setLayerHeight [self height]
  (if (< height 0)
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new")) 0)))
  (set self.height height))
(fn Layer.toStringAppend [self stringBuffer] nil)
(set Layer.ID (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
Layer

