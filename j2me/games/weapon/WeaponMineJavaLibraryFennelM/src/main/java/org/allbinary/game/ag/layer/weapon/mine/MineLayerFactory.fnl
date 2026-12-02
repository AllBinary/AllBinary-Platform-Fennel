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
;; package org.allbinary.game.ag.layer.weapon.mine
(var MineLayerFactory {})
(tset package.loaded "org.allbinary.game.ag.layer.weapon.mine.MineLayerFactory" MineLayerFactory)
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
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerFactoryInterface (java_lazy "org.allbinary.layer.AllBinaryLayerFactoryInterface"))
(var ViewPositionFactoryInterface (java_lazy "org.allbinary.view.ViewPositionFactoryInterface"))
(var MineLayer (java_lazy "org.allbinary.game.ag.layer.weapon.mine.MineLayer"))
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
(set MineLayerFactory.__index MineLayerFactory)
(set MineLayerFactory.className "MineLayerFactory")
(set MineLayerFactory.javaClassName "org.allbinary.game.ag.layer.weapon.mine.MineLayerFactory")
(set MineLayerFactory.java_implements " AllBinaryLayerFactoryInterface ")
(do
  (set MineLayerFactory.java_interfaces (fn []
      [AllBinaryLayerFactoryInterface])))
(fn MineLayerFactory._init_fields [self]
  (if (= self.viewPositionFactoryInterface nil)
    (do
      (set self.viewPositionFactoryInterface nil))))
(fn MineLayerFactory._jinit [self viewPositionFactoryInterface]
  (MineLayerFactory._init_fields self)
  (set self.viewPositionFactoryInterface viewPositionFactoryInterface)
  self)
(fn MineLayerFactory.new [...]
  (var self (setmetatable {} MineLayerFactory))
  (MineLayerFactory._jinit self ...)
  self)
(fn MineLayerFactory.getInstance [self]
  (MineLayer.new (self.viewPositionFactoryInterface:getInstance)))
MineLayerFactory

