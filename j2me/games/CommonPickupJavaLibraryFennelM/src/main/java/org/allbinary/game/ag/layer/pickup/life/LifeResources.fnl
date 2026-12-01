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
;; package org.allbinary.game.ag.layer.pickup.life
(var LifeResources {})
(tset package.loaded "org.allbinary.game.ag.layer.pickup.life.LifeResources" LifeResources)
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
(set LifeResources.__index LifeResources)
(set LifeResources.className "LifeResources")
(set LifeResources.javaClassName "org.allbinary.game.ag.layer.pickup.life.LifeResources")
(fn LifeResources._init_fields [self]
  (set self.RESOURCE "life_drop_20_by_20.png"))
(fn LifeResources._jinit [self]
  (LifeResources._init_fields self)
  self)
(fn LifeResources.new [...]
  (var self (setmetatable {} LifeResources))
  (LifeResources._jinit self ...)
  self)
(fn LifeResources.getInstance []
  LifeResources.SINGLETON)
(set LifeResources.SINGLETON (LifeResources.new))
LifeResources

