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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SimpleWeaponProperties (require "org.allbinary.game.combat.weapon.SimpleWeaponProperties"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(set WeaponProperties.__index WeaponProperties)
(set WeaponProperties.className "WeaponProperties")
(set WeaponProperties.javaClassName "org.allbinary.game.combat.weapon.WeaponProperties")
(setmetatable WeaponProperties {"__index" SimpleWeaponProperties})
(fn WeaponProperties._init_fields [self]
  (if (= self.reloadTime nil)
    (do
      (set self.reloadTime 0)))
  (if (= self.targetingTime nil)
    (do
      (set self.targetingTime 0)))
  (set self.speed BasicDecimal.ZERO_BIGDECIMAL)
  (set self.MAX 10240)
  (set self.ZERO 0))
(fn WeaponProperties._jinit [self reloadTime targetingTime speed damage dissipation]
  (java_super_init SimpleWeaponProperties self)
  (WeaponProperties._init_fields self)
  (if (and (and (< speed self.MAX) (not (rawequal speed 0))) (not WeaponProperties.messageSent))
    (do
      (var MESSAGE "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ")
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" MESSAGE) "appendlong" speed)) self commonStrings.CONSTRUCTOR)
      (set WeaponProperties.messageSent true)))
  (self:setReloadTime reloadTime)
  (self:setTargetingTime targetingTime)
  (self:setDamage damage)
  (self:setDissipation dissipation)
  (self:setSpeed (BasicDecimal.new speed))
  (if (not (rawequal dissipation self.ZERO))
    (do
      (var unscaledDamage (* (self.speed:getUnscaled) damage))
      (var scaledDissipation (* dissipation (self.speed:getScaledFactorValue)))
      (var value (pick-values 1 (java_idiv unscaledDamage scaledDissipation)))
      (self:setRange (java_idiv (* value 9) 10))))
  self)
(fn WeaponProperties.new [...]
  (var self (setmetatable {} WeaponProperties))
  (WeaponProperties._jinit self ...)
  self)
(fn WeaponProperties.setReloadTime [self reloadTime]
  (set self.reloadTime reloadTime))
(do
  (java_overload WeaponProperties "setReloadTime" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn WeaponProperties.getReloadTime [self]
  self.reloadTime)
(java_overload WeaponProperties "getReloadTime" 0)
(fn WeaponProperties.setTargetingTime [self targetingTime]
  (set self.targetingTime targetingTime))
(do
  (java_overload WeaponProperties "setTargetingTime" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn WeaponProperties.getTargetingTime [self]
  self.targetingTime)
(java_overload WeaponProperties "getTargetingTime" 0)
(fn WeaponProperties.getSpeed [self]
  self.speed)
(java_overload WeaponProperties "getSpeed" 0)
(fn WeaponProperties.setSpeed [self speed]
  (set self.speed speed))
(do
  (java_overload WeaponProperties "setSpeed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicDecimal"))))))
(fn WeaponProperties.getDamageI [self range]
  (- (self:getDamage) (/ (* (self:getDissipation) range) (self.speed:getScaled))))
(do
  (java_overload WeaponProperties "getDamageI" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn WeaponProperties.toStringArray [self]
  (var index 0)
  (var stringArray (java_new_array nil 3))
  (var stringBuffer (StringMaker.new))
  (tset stringArray (+ ((fn []
      (var value index)
      (set index (+ value 1))
      value)) 1) (tostring (: (stringBuffer:append WeaponProperties.DAMAGE) "appendint" (java_int (self:getDamage)))))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (tset stringArray (+ ((fn []
      (var value index)
      (set index (+ value 1))
      value)) 1) (tostring (: (stringBuffer:append WeaponProperties.RANGE) "appendint" (java_int (self:getRange)))))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (tset stringArray (+ ((fn []
      (var value index)
      (set index (+ value 1))
      value)) 1) (tostring (: (stringBuffer:append WeaponProperties.RELOAD) "appendlong" (self:getReloadTime))))
  stringArray)
(java_overload WeaponProperties "toStringArray" 0)
(fn WeaponProperties.toString [self]
  (var stringBuffer (StringMaker.new))
  (: (stringBuffer:append WeaponProperties.DAMAGE) "appendint" (java_int (self:getDamage)))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (: (stringBuffer:append WeaponProperties.RANGE) "appendint" (java_int (self:getRange)))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (: (stringBuffer:append WeaponProperties.RELOAD) "appendlong" (self:getReloadTime))
  (tostring stringBuffer))
(java_overload WeaponProperties "toString" 0)
(do
  (set WeaponProperties.__tostring (fn [self]
      (self:toString))))
(set WeaponProperties.NULL_WEAPON_PROPERTIES (WeaponProperties.new 0 0 0 0 0))
(set WeaponProperties.messageSent false)
(set WeaponProperties.DAMAGE "Damage: ")
(set WeaponProperties.RANGE "Range: ")
(set WeaponProperties.RELOAD "Reload: ")
WeaponProperties

