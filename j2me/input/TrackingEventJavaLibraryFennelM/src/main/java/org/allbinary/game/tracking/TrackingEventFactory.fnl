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
;; package org.allbinary.game.tracking
(var TrackingEventFactory {})
(tset package.loaded "org.allbinary.game.tracking.TrackingEventFactory" TrackingEventFactory)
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
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var AllBinaryEventObjectFactoryInterface (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var TrackingEventHandler (java_lazy "org.allbinary.game.tracking.TrackingEventHandler"))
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
(set TrackingEventFactory.__index TrackingEventFactory)
(set TrackingEventFactory.className "TrackingEventFactory")
(set TrackingEventFactory.javaClassName "org.allbinary.game.tracking.TrackingEventFactory")
(set TrackingEventFactory.java_implements " AllBinaryEventObjectFactoryInterface ")
(do
  (set TrackingEventFactory.java_interfaces (fn []
      [AllBinaryEventObjectFactoryInterface])))
(fn TrackingEventFactory._jinit [self]
  self)
(fn TrackingEventFactory.new [...]
  (var self (setmetatable {} TrackingEventFactory))
  (TrackingEventFactory._jinit self ...)
  self)
(fn TrackingEventFactory.getInstance [self]
  (TrackingEvent.new (TrackingEventHandler.getInstance)))
TrackingEventFactory

