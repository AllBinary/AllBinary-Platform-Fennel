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
;; package org.allbinary.game.ag.life
(var LifeInterface {})
(tset package.loaded "org.allbinary.game.ag.life.LifeInterface" LifeInterface)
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
(set LifeInterface.__index LifeInterface)
(set LifeInterface.className "LifeInterface")
(set LifeInterface.javaClassName "org.allbinary.game.ag.life.LifeInterface")
(fn LifeInterface.get [self]
  (error "abstract method get")
  (values))
(tset LifeInterface "set" (fn [self lives]
  (error "abstract method set")
  (values)))
(fn LifeInterface.reset [self]
  (error "abstract method reset")
  (values))
(fn LifeInterface.add [self lives]
  (error "abstract method add")
  (values))
(fn LifeInterface.deaths [self lives]
  (error "abstract method deaths")
  (values))
(fn LifeInterface.getMaxlives [self]
  (error "abstract method getMaxlives")
  (values))
(fn LifeInterface.isAlive [self]
  (error "abstract method isAlive")
  (values))
LifeInterface

