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
;; package org.allbinary.bounds
(var LayerBounds {})
(tset package.loaded "org.allbinary.bounds.LayerBounds" LayerBounds)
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
(var BoundsChangeEvent (java_lazy "org.allbinary.bounds.event.BoundsChangeEvent"))
(var BoundsChangeEventListener (java_lazy "org.allbinary.bounds.event.BoundsChangeEventListener"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var BoundsVisitorInterface (java_lazy "org.allbinary.bounds.BoundsVisitorInterface"))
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
(set LayerBounds.__index LayerBounds)
(set LayerBounds.className "LayerBounds")
(set LayerBounds.javaClassName "org.allbinary.bounds.LayerBounds")
(set LayerBounds.java_implements " BoundsChangeEventListener ")
(do
  (set LayerBounds.java_interfaces (fn []
      [BoundsChangeEventListener])))
(fn LayerBounds._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.rectangle nil)
    (do
      (set self.rectangle nil))))
(fn LayerBounds._jinit [self rectangle]
  (LayerBounds._init_fields self)
  (set self.rectangle rectangle)
  self)
(fn LayerBounds.new [...]
  (var self (setmetatable {} LayerBounds))
  (LayerBounds._jinit self ...)
  self)
(fn LayerBounds.getRectangleP [self]
  self.rectangle)
(fn LayerBounds.visit [self boundsVisitorInterface] nil)
(fn LayerBounds.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn LayerBounds.onBoundsChangeEvent [self boundsChangeEvent]
  (set self.rectangle (boundsChangeEvent:getRectangle)))
LayerBounds

