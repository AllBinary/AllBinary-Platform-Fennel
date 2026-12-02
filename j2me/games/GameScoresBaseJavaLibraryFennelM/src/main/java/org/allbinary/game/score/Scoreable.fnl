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
;; package org.allbinary.game.score
(var Scoreable {})
(tset package.loaded "org.allbinary.game.score.Scoreable" Scoreable)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ScoreableInterface (require "org.allbinary.game.score.ScoreableInterface"))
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
(set Scoreable.__index Scoreable)
(set Scoreable.className "Scoreable")
(set Scoreable.javaClassName "org.allbinary.game.score.Scoreable")
(set Scoreable.java_implements " ScoreableInterface ")
(do
  (set Scoreable.java_interfaces (fn []
      [ScoreableInterface])))
(fn Scoreable._init_fields [self]
  (if (= self.points nil)
    (do
      (set self.points 0))))
(fn Scoreable._jinit [self points]
  (Scoreable._init_fields self)
  (set self.points points)
  self)
(fn Scoreable.new [...]
  (var self (setmetatable {} Scoreable))
  (Scoreable._jinit self ...)
  self)
(fn Scoreable.addPoints [self points]
  (set self.points (+ self.points points)))
(fn Scoreable.removePoints [self points]
  (set self.points (- self.points points)))
(fn Scoreable.setPoints [self points]
  (set self.points points))
(fn Scoreable.getPoints [self]
  self.points)
(set Scoreable.ID (: (SmallIntegerSingletonFactory.getInstance) "getAt" 3))
Scoreable

