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
;; package org.allbinary.game.layer.weapon
(var WeaponLayerArrayLayerCircularStaticPool {})
(tset package.loaded "org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool" WeaponLayerArrayLayerCircularStaticPool)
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
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var WeaponLayer (java_lazy "org.allbinary.game.layer.weapon.WeaponLayer"))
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
(set WeaponLayerArrayLayerCircularStaticPool.__index WeaponLayerArrayLayerCircularStaticPool)
(set WeaponLayerArrayLayerCircularStaticPool.className "WeaponLayerArrayLayerCircularStaticPool")
(set WeaponLayerArrayLayerCircularStaticPool.javaClassName "org.allbinary.game.layer.weapon.WeaponLayerArrayLayerCircularStaticPool")
(fn WeaponLayerArrayLayerCircularStaticPool._init_fields [self]
  (set self.MAX 5)
  (set self.circularIndexUtil (CircularIndexUtil.createInstance self.MAX))
  (set self.WEAPONLAYER_ARRAY (java_new_array nil (* self.MAX 2)))
  (set self.TWO_WEAPONLAYER_ARRAY (java_new_array nil self.MAX))
  (set self.THREE_WEAPONLAYER_ARRAY (java_new_array nil self.MAX)))
(fn WeaponLayerArrayLayerCircularStaticPool._jinit [self]
  (WeaponLayerArrayLayerCircularStaticPool._init_fields self)
  self)
(fn WeaponLayerArrayLayerCircularStaticPool.new []
  (WeaponLayerArrayLayerCircularStaticPool._jinit (setmetatable {} WeaponLayerArrayLayerCircularStaticPool)))
(fn WeaponLayerArrayLayerCircularStaticPool.getInstance []
  WeaponLayerArrayLayerCircularStaticPool.instance_f)
(fn WeaponLayerArrayLayerCircularStaticPool.init [self]
  (for [index 0 (- self.MAX 1)]
    (tset self.WEAPONLAYER_ARRAY (+ index 1) (java_new_array nil 1))
    (tset self.TWO_WEAPONLAYER_ARRAY (+ index 1) (java_new_array nil 2))
    (tset self.THREE_WEAPONLAYER_ARRAY (+ index 1) (java_new_array nil 3)))
  (set self.WEAPONLAYER_ARRAY self.WEAPONLAYER_ARRAY)
  (set self.TWO_WEAPONLAYER_ARRAY self.TWO_WEAPONLAYER_ARRAY)
  (set self.THREE_WEAPONLAYER_ARRAY self.THREE_WEAPONLAYER_ARRAY))
(fn WeaponLayerArrayLayerCircularStaticPool.getWeaponLayerArrays [self size]
  (if (rawequal size 1)
    (do
      self.WEAPONLAYER_ARRAY) (rawequal size 2)
    (do
      self.TWO_WEAPONLAYER_ARRAY) (rawequal size 3)
    (do
      self.THREE_WEAPONLAYER_ARRAY)
    (do
      (error ((. (require "java.lang.RuntimeException") "new")) 0)
      (values))))
(fn WeaponLayerArrayLayerCircularStaticPool.getInstanceArray [self size]
  (var weaponLayerArray (. (self:getWeaponLayerArrays size) (+ (self.circularIndexUtil:getIndex) 1)))
  (self.circularIndexUtil:next)
  weaponLayerArray)
(set WeaponLayerArrayLayerCircularStaticPool.instance_f (WeaponLayerArrayLayerCircularStaticPool.new))
WeaponLayerArrayLayerCircularStaticPool

