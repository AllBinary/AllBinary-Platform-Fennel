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
;; package org.allbinary.game.tick
(var NullTickable {})
(tset package.loaded "org.allbinary.game.tick.NullTickable" NullTickable)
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
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var TickableInterface (require "org.allbinary.game.tick.TickableInterface"))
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
(set NullTickable.__index NullTickable)
(set NullTickable.className "NullTickable")
(set NullTickable.javaClassName "org.allbinary.game.tick.NullTickable")
(set NullTickable.java_implements " TickableInterface ")
(do
  (set NullTickable.java_interfaces (fn []
      [TickableInterface])))
(fn NullTickable._init_fields [self]
  (set self.NAME "NulLTickable"))
(fn NullTickable._jinit [self]
  (NullTickable._init_fields self)
  self)
(fn NullTickable.new []
  (NullTickable._jinit (setmetatable {} NullTickable)))
(fn NullTickable.getInstance []
  NullTickable.SINGLETON)
(fn NullTickable.processTick [self allBinaryLayerManager] nil)
(fn NullTickable.getName [self]
  self.NAME)
(set NullTickable.SINGLETON (NullTickable.new))
NullTickable

