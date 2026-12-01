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
(var TrackingEventCircularStaticPool {})
(tset package.loaded "org.allbinary.game.tracking.TrackingEventCircularStaticPool" TrackingEventCircularStaticPool)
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
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryEventCircularPool (java_lazy "org.allbinary.logic.util.event.AllBinaryEventCircularPool"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var TrackingEventFactory (java_lazy "org.allbinary.game.tracking.TrackingEventFactory"))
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
(set TrackingEventCircularStaticPool.__index TrackingEventCircularStaticPool)
(set TrackingEventCircularStaticPool.className "TrackingEventCircularStaticPool")
(set TrackingEventCircularStaticPool.javaClassName "org.allbinary.game.tracking.TrackingEventCircularStaticPool")
(fn TrackingEventCircularStaticPool._init_fields [self]
  (set self.EVENT_POOL (AllBinaryEventCircularPool.new 20)))
(fn TrackingEventCircularStaticPool._jinit [self]
  (TrackingEventCircularStaticPool._init_fields self)
  self)
(fn TrackingEventCircularStaticPool.new []
  (TrackingEventCircularStaticPool._jinit (setmetatable {} TrackingEventCircularStaticPool)))
(fn TrackingEventCircularStaticPool.getInstance []
  TrackingEventCircularStaticPool.instance_f)
(fn TrackingEventCircularStaticPool.init [self]
  (self.EVENT_POOL:initAllBinaryEventCircularPool (TrackingEventFactory.new))
  (values))
(fn TrackingEventCircularStaticPool.getNextInstance [self layerInterface]
  (var trackingEvent (self.EVENT_POOL:getNextInstance))
  (trackingEvent:setLayerInterfaceForCircularStaticPool layerInterface)
  trackingEvent)
(set TrackingEventCircularStaticPool.instance_f (TrackingEventCircularStaticPool.new))
TrackingEventCircularStaticPool

