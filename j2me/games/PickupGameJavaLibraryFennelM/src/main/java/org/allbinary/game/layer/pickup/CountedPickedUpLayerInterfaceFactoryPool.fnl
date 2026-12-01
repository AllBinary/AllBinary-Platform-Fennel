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
;; package org.allbinary.game.layer.pickup
(var CountedPickedUpLayerInterfaceFactoryPool {})
(tset package.loaded "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool" CountedPickedUpLayerInterfaceFactoryPool)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set CountedPickedUpLayerInterfaceFactoryPool.__index CountedPickedUpLayerInterfaceFactoryPool)
(set CountedPickedUpLayerInterfaceFactoryPool.className "CountedPickedUpLayerInterfaceFactoryPool")
(set CountedPickedUpLayerInterfaceFactoryPool.javaClassName "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool")
(fn CountedPickedUpLayerInterfaceFactoryPool._init_fields [self]
  (if (= (. self "list") nil)
    (do
      (tset self "list" nil))))
(fn CountedPickedUpLayerInterfaceFactoryPool._jinit [self]
  (CountedPickedUpLayerInterfaceFactoryPool._init_fields self)
  (tset self "list" (BasicArrayListD.new))
  self)
(fn CountedPickedUpLayerInterfaceFactoryPool.new [...]
  (var self (setmetatable {} CountedPickedUpLayerInterfaceFactoryPool))
  (CountedPickedUpLayerInterfaceFactoryPool._jinit self ...)
  self)
(fn CountedPickedUpLayerInterfaceFactoryPool.getList [self]
  (. self "list"))
(fn CountedPickedUpLayerInterfaceFactoryPool.getInstance []
  CountedPickedUpLayerInterfaceFactoryPool.SINGLETON)
(fn CountedPickedUpLayerInterfaceFactoryPool.init []
  (set CountedPickedUpLayerInterfaceFactoryPool.SINGLETON (CountedPickedUpLayerInterfaceFactoryPool.new)))
(set CountedPickedUpLayerInterfaceFactoryPool.SINGLETON (CountedPickedUpLayerInterfaceFactoryPool.new))
CountedPickedUpLayerInterfaceFactoryPool

