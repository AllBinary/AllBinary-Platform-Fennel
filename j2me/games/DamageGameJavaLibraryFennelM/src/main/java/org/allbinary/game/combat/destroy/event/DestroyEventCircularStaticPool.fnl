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
;; package org.allbinary.game.combat.destroy.event
(var DestroyEventCircularStaticPool {})
(tset package.loaded "org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool" DestroyEventCircularStaticPool)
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
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryEventCircularPool (java_lazy "org.allbinary.logic.util.event.AllBinaryEventCircularPool"))
(var DestroyEventFactory (java_lazy "org.allbinary.game.combat.destroy.event.DestroyEventFactory"))
(var DestroyedEvent (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEvent"))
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
(set DestroyEventCircularStaticPool.__index DestroyEventCircularStaticPool)
(set DestroyEventCircularStaticPool.className "DestroyEventCircularStaticPool")
(set DestroyEventCircularStaticPool.javaClassName "org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool")
(fn DestroyEventCircularStaticPool._init_fields [self]
  (set self.EVENT_POOL (AllBinaryEventCircularPool.new 20)))
(fn DestroyEventCircularStaticPool.getInstance []
  DestroyEventCircularStaticPool.instance_f)
(fn DestroyEventCircularStaticPool._jinit [self]
  (DestroyEventCircularStaticPool._init_fields self)
  self)
(fn DestroyEventCircularStaticPool.new [...]
  (var self (setmetatable {} DestroyEventCircularStaticPool))
  (DestroyEventCircularStaticPool._jinit self ...)
  self)
(fn DestroyEventCircularStaticPool.init [self combatGameCanvas]
  (self.EVENT_POOL:initAllBinaryEventCircularPool (DestroyEventFactory.new combatGameCanvas))
  (values))
(fn DestroyEventCircularStaticPool.getInstanceForLayer [self layerInterface]
  (var destroyedEvent (self.EVENT_POOL:getNextInstance))
  (destroyedEvent:setLayerInterfaceForCircularStaticPool layerInterface)
  destroyedEvent)
(set DestroyEventCircularStaticPool.instance_f (DestroyEventCircularStaticPool.new))
DestroyEventCircularStaticPool

