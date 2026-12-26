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
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var HealthInterface (require "org.allbinary.game.health.HealthInterface"))
(var HealthListenerInterface (java_lazy "org.allbinary.game.health.HealthListenerInterface"))
(var NullHealthListener (java_lazy "org.allbinary.game.health.NullHealthListener"))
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
(set Health.__index Health)
(set Health.className "Health")
(set Health.javaClassName "org.allbinary.game.health.Health")
(set Health.java_implements " HealthInterface ")
(do
  (set Health.java_interfaces (fn []
      [HealthInterface])))
(fn Health._init_fields [self]
  (if (= self.health_pHealth nil)
    (do
      (set self.health_pHealth 0)))
  (if (= self.maxHealth_pHealth nil)
    (do
      (set self.maxHealth_pHealth 0)))
  (set self.healthListenerInterface_pHealth NullHealthListener.NULL_HEALTH_LISTENER))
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
  (var newHealth (- (band (+ (+ (self:getHealth) ahealth) 0x80000000) 0xFFFFFFFF) 0x80000000))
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
      (stringBuffer:append ((. (require "allbinary_java") "to_string") self))
      (ForcedLogUtil.log ((. (require "allbinary_java") "to_string") stringBuffer) self)
      (values))
    (do
      (var health (- (band (+ (- (self:getHealth) ahealth) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self:setHealth health)
      (values))))
(fn Health.isAlive [self]
  (if (<= (self:getHealth) 0)
    (do
      false)
    (do
      true)))
(fn Health.getMaxHealth [self]
  self.maxHealth_pHealth)
(fn Health.setMaxHealth [self maxHealth]
  (set self.maxHealth_pHealth maxHealth))
(fn Health.setHealth [self health]
  (if (> health (self:getMaxHealth))
    (do
      (set self.health_pHealth (self:getMaxHealth))) (< health 0)
    (do
      (set self.health_pHealth 0))
    (do
      (set self.health_pHealth health)))
  (if (not (rawequal self.healthListenerInterface_pHealth nil))
    (do
      (self.healthListenerInterface_pHealth:onHealthChange))))
(fn Health.getHealth [self]
  self.health_pHealth)
(fn Health.addListener [self healthGraphic]
  (set self.healthListenerInterface_pHealth healthGraphic))
(fn Health.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append Health.HEALTH_LABEL)
  (stringBuffer:appendint self.health_pHealth)
  (stringBuffer:append Health.MAX_HEALTH_LABEL)
  (stringBuffer:appendint self.maxHealth_pHealth)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set Health.__tostring (fn [self]
      (self:toString))))
(set Health.NULL_HEALTH (Health.new 0))
(set Health.NAME "Health Resource")
(set Health.HEALTH_LABEL "Health: ")
(set Health.MAX_HEALTH_LABEL " Max: ")
Health

