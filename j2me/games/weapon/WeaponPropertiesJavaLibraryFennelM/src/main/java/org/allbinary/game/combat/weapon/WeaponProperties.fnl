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
;; package org.allbinary.game.combat.weapon
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WeaponProperties {})
(tset package.loaded "org.allbinary.game.combat.weapon.WeaponProperties" WeaponProperties)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SimpleWeaponProperties (require "org.allbinary.game.combat.weapon.SimpleWeaponProperties"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_12 jf_val_12
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_19 false)
        (var jf_val_19 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set WeaponProperties.__index WeaponProperties)
(set WeaponProperties.className "WeaponProperties")
(set WeaponProperties.javaClassName "org.allbinary.game.combat.weapon.WeaponProperties")
(setmetatable WeaponProperties {"__index" SimpleWeaponProperties})
(fn WeaponProperties._init_fields [self]
  (if (= self.reloadTime_pWeaponProperties nil)
    (do
      (set self.reloadTime_pWeaponProperties 0)))
  (if (= self.targetingTime_pWeaponProperties nil)
    (do
      (set self.targetingTime_pWeaponProperties 0)))
  (set self.speed_pWeaponProperties BasicDecimal.ZERO_BIGDECIMAL)
  (set self.MAX_pWeaponProperties 10240)
  (set self.ZERO_pWeaponProperties 0))
(fn WeaponProperties._jinit [self reloadTime targetingTime speed damage dissipation]
  (java_super_init SimpleWeaponProperties self)
  (WeaponProperties._init_fields self)
  (if (and (and (< speed self.MAX_pWeaponProperties) (not (rawequal speed 0))) (not WeaponProperties.messageSent))
    (do
      (var MESSAGE "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ")
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" MESSAGE) "appendlong" speed)) self commonStrings.CONSTRUCTOR)
      (set WeaponProperties.messageSent true)))
  (self:setReloadTime reloadTime)
  (self:setTargetingTime targetingTime)
  (self:setDamage damage)
  (self:setDissipation dissipation)
  (self:setSpeed (BasicDecimal.new speed))
  (if (not (rawequal dissipation self.ZERO_pWeaponProperties))
    (do
      (var unscaledDamage (* (self.speed_pWeaponProperties:getUnscaled) damage))
      (var scaledDissipation (- (band (+ (* dissipation (self.speed_pWeaponProperties:getScaledFactorValue)) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var value (pick-values 1 (java_ldiv unscaledDamage scaledDissipation)))
      (self:setRange (java_idiv (- (band (+ (* value 9) 0x80000000) 0xFFFFFFFF) 0x80000000) 10))))
  self)
(fn WeaponProperties.new [...]
  (var self (setmetatable {} WeaponProperties))
  (WeaponProperties._jinit self ...)
  self)
(fn WeaponProperties.setReloadTime [self reloadTime]
  (set self.reloadTime_pWeaponProperties reloadTime))
(do
  (java_overload WeaponProperties "setReloadTime" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "LONG:"))
(fn WeaponProperties.getReloadTime [self]
  self.reloadTime_pWeaponProperties)
(java_overload WeaponProperties "getReloadTime" 0 nil "")
(fn WeaponProperties.setTargetingTime [self targetingTime]
  (set self.targetingTime_pWeaponProperties targetingTime))
(do
  (java_overload WeaponProperties "setTargetingTime" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "LONG:"))
(fn WeaponProperties.getTargetingTime [self]
  self.targetingTime_pWeaponProperties)
(java_overload WeaponProperties "getTargetingTime" 0 nil "")
(fn WeaponProperties.getSpeed [self]
  self.speed_pWeaponProperties)
(java_overload WeaponProperties "getSpeed" 0 nil "")
(fn WeaponProperties.setSpeed [self speed]
  (set self.speed_pWeaponProperties speed))
(do
  (java_overload WeaponProperties "setSpeed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicDecimal")))) "ClassOrInterfaceType:BasicDecimal"))
(fn WeaponProperties.getDamageI [self range]
  (- (band (+ (- (self:getDamage) (pick-values 1 (java_idiv (- (band (+ (* (self:getDissipation) range) 0x80000000) 0xFFFFFFFF) 0x80000000) (self.speed_pWeaponProperties:getScaled)))) 0x80000000) 0xFFFFFFFF) 0x80000000))
(do
  (java_overload WeaponProperties "getDamageI" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn WeaponProperties.toStringArray [self]
  (var index 0)
  (var stringArray (java_new_array nil 3))
  (var stringBuffer (StringMaker.new))
  (do
    (var (java_a java_i) (values stringArray ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
    (tset java_a (+ java_i 1) ((. (require "allbinary_java") "to_string") (: (stringBuffer:append WeaponProperties.DAMAGE) "appendint" (self:getDamage)))))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (do
    (var (java_a java_i) (values stringArray ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
    (tset java_a (+ java_i 1) ((. (require "allbinary_java") "to_string") (: (stringBuffer:append WeaponProperties.RANGE) "appendint" (self:getRange)))))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (do
    (var (java_a java_i) (values stringArray ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
    (tset java_a (+ java_i 1) ((. (require "allbinary_java") "to_string") (: (stringBuffer:append WeaponProperties.RELOAD) "appendlong" (self:getReloadTime)))))
  stringArray)
(java_overload WeaponProperties "toStringArray" 0 nil "")
(fn WeaponProperties.toString [self]
  (var stringBuffer (StringMaker.new))
  (: (stringBuffer:append WeaponProperties.DAMAGE) "appendint" (self:getDamage))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (: (stringBuffer:append WeaponProperties.RANGE) "appendint" (self:getRange))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (: (stringBuffer:append WeaponProperties.RELOAD) "appendlong" (self:getReloadTime))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload WeaponProperties "toString" 0 nil "")
(do
  (set WeaponProperties.__tostring (fn [self]
      (self:toString))))
(set WeaponProperties.NULL_WEAPON_PROPERTIES (WeaponProperties.new 0 0 0 0 (- (band (+ 0 0x8000) 0xFFFF) 0x8000)))
(set WeaponProperties.messageSent false)
(set WeaponProperties.DAMAGE "Damage: ")
(set WeaponProperties.RANGE "Range: ")
(set WeaponProperties.RELOAD "Reload: ")
WeaponProperties

