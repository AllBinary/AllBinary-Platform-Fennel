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
;; package org.allbinary.game.terrain
(var TerrainEventCircularStaticPool {})
(tset package.loaded "org.allbinary.game.terrain.TerrainEventCircularStaticPool" TerrainEventCircularStaticPool)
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
(var AllBinaryEventCircularPool (java_lazy "org.allbinary.logic.util.event.AllBinaryEventCircularPool"))
(var BasicTerrainInfo (java_lazy "org.allbinary.game.terrain.BasicTerrainInfo"))
(var TerrainEvent (java_lazy "org.allbinary.game.terrain.TerrainEvent"))
(var TerrainEventFactory (java_lazy "org.allbinary.game.terrain.TerrainEventFactory"))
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
(set TerrainEventCircularStaticPool.__index TerrainEventCircularStaticPool)
(set TerrainEventCircularStaticPool.className "TerrainEventCircularStaticPool")
(set TerrainEventCircularStaticPool.javaClassName "org.allbinary.game.terrain.TerrainEventCircularStaticPool")
(fn TerrainEventCircularStaticPool._init_fields [self]
  (set self.EVENT_POOL (AllBinaryEventCircularPool.new 20)))
(fn TerrainEventCircularStaticPool._jinit [self]
  (TerrainEventCircularStaticPool._init_fields self)
  self)
(fn TerrainEventCircularStaticPool.new []
  (TerrainEventCircularStaticPool._jinit (setmetatable {} TerrainEventCircularStaticPool)))
(fn TerrainEventCircularStaticPool.getInstance []
  TerrainEventCircularStaticPool.instance_f)
(fn TerrainEventCircularStaticPool.init [self]
  (self.EVENT_POOL:initAllBinaryEventCircularPool (TerrainEventFactory.new))
  (values))
(fn TerrainEventCircularStaticPool.getNext [self basicTerrainInfo]
  (var trackingEvent (self.EVENT_POOL:getNextInstance))
  (trackingEvent:setBasicTerrainInfoForCircularStaticPool basicTerrainInfo)
  trackingEvent)
(set TerrainEventCircularStaticPool.instance_f (TerrainEventCircularStaticPool.new))
TerrainEventCircularStaticPool

