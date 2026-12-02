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
;; package org.allbinary.game.health
(var Health {})
(tset package.loaded "org.allbinary.game.health.Health" Health)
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
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var HealthInterface (require "org.allbinary.game.health.HealthInterface"))
(var HealthListenerInterface (java_lazy "org.allbinary.game.health.HealthListenerInterface"))
(var NullHealthListener (java_lazy "org.allbinary.game.health.NullHealthListener"))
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
(set Health.__index Health)
(set Health.className "Health")
(set Health.javaClassName "org.allbinary.game.health.Health")
(set Health.java_implements " HealthInterface ")
(do
  (set Health.java_interfaces (fn []
      [HealthInterface])))
(fn Health._init_fields [self]
  (if (= self.health nil)
    (do
      (set self.health 0)))
  (if (= self.maxHealth nil)
    (do
      (set self.maxHealth 0)))
  (set self.healthListenerInterface NullHealthListener.NULL_HEALTH_LISTENER))
(fn Health._jinit [self maxHealth]
  (Health._init_fields self)
  (self:setMaxHealth maxHealth)
  (self:setHealth maxHealth)
  self)
(fn Health.new [...]
  (var self (setmetatable {} Health))
  (Health._jinit self ...)
  self)
(fn Health.heal [self ahealth]
  (var newHealth (+ (self:getHealth) ahealth))
  (if (> newHealth (self:getMaxHealth))
    (do
      (self:setHealth (self:getMaxHealth)))
    (do
      (self:setHealth newHealth))))
(fn Health.healMax [self]
  (self:setHealth (self:getMaxHealth))
  (values))
(fn Health.isDamaged [self]
  (if (not (rawequal (self:getHealth) (self:getMaxHealth)))
    (do
      true)
    (do
      false)))
(fn Health.damage [self ahealth]
  (if (< ahealth 0)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "******* Trying to heal when damaging. Damage: ")
      (stringBuffer:appendint ahealth)
      (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
      (stringBuffer:append (tostring self))
      (ForcedLogUtil.log (tostring stringBuffer) self)
      (values))
    (do
      (var health (- (self:getHealth) ahealth))
      (self:setHealth health)
      (values))))
(fn Health.isAlive [self]
  (if (<= (self:getHealth) 0)
    (do
      false)
    (do
      true)))
(fn Health.getMaxHealth [self]
  self.maxHealth)
(fn Health.setMaxHealth [self maxHealth]
  (set self.maxHealth maxHealth))
(fn Health.setHealth [self health]
  (if (> health (self:getMaxHealth))
    (do
      (set self.health (self:getMaxHealth))) (< health 0)
    (do
      (set self.health 0))
    (do
      (set self.health health)))
  (if (not (rawequal self.healthListenerInterface nil))
    (do
      (self.healthListenerInterface:onHealthChange))))
(fn Health.getHealth [self]
  self.health)
(fn Health.addListener [self healthGraphic]
  (set self.healthListenerInterface healthGraphic))
(fn Health.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append Health.HEALTH_LABEL)
  (stringBuffer:appendint self.health)
  (stringBuffer:append Health.MAX_HEALTH_LABEL)
  (stringBuffer:appendint self.maxHealth)
  (tostring stringBuffer))
(do
  (set Health.__tostring (fn [self]
      (self:toString))))
(set Health.NULL_HEALTH (Health.new 0))
(set Health.NAME "Health Resource")
(set Health.HEALTH_LABEL "Health: ")
(set Health.MAX_HEALTH_LABEL " Max: ")
Health

