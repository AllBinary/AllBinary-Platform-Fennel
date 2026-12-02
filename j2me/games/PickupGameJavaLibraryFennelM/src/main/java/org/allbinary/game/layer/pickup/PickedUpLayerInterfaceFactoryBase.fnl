;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.layer.pickup
(var PickedUpLayerInterfaceFactoryBase {})
(tset package.loaded "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryBase" PickedUpLayerInterfaceFactoryBase)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var PickedUpLayerInterfaceFactoryInterface (require "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface"))
(var PickedUpLayerType (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerType"))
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
(set PickedUpLayerInterfaceFactoryBase.__index PickedUpLayerInterfaceFactoryBase)
(set PickedUpLayerInterfaceFactoryBase.className "PickedUpLayerInterfaceFactoryBase")
(set PickedUpLayerInterfaceFactoryBase.javaClassName "org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryBase")
(set PickedUpLayerInterfaceFactoryBase.java_implements " PickedUpLayerInterfaceFactoryInterface ")
(do
  (set PickedUpLayerInterfaceFactoryBase.java_interfaces (fn []
      [PickedUpLayerInterfaceFactoryInterface])))
(fn PickedUpLayerInterfaceFactoryBase._jinit [self]
  self)
(fn PickedUpLayerInterfaceFactoryBase.new []
  (PickedUpLayerInterfaceFactoryBase._jinit (setmetatable {} PickedUpLayerInterfaceFactoryBase)))
(fn PickedUpLayerInterfaceFactoryBase.getIconLayer [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn PickedUpLayerInterfaceFactoryBase.getAnimationInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn PickedUpLayerInterfaceFactoryBase.getPickedUpLayerType [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set PickedUpLayerInterfaceFactoryBase.NULL_PICKED_UP_LAYER_FACTORY_BASE (PickedUpLayerInterfaceFactoryBase.new))
PickedUpLayerInterfaceFactoryBase

