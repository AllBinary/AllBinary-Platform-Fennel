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
;; package org.allbinary.game.input
(var J2MEKeyFactory {})
(tset package.loaded "org.allbinary.game.input.J2MEKeyFactory" J2MEKeyFactory)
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
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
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
(set J2MEKeyFactory.__index J2MEKeyFactory)
(set J2MEKeyFactory.className "J2MEKeyFactory")
(set J2MEKeyFactory.javaClassName "org.allbinary.game.input.J2MEKeyFactory")
(fn J2MEKeyFactory._init_fields [self]
  (set self.gameKeyFactory (GameKeyFactory.getInstance)))
(fn J2MEKeyFactory.getInstance []
  J2MEKeyFactory.instance_f)
(fn J2MEKeyFactory._jinit [self]
  (J2MEKeyFactory._init_fields self)
  self)
(fn J2MEKeyFactory.new [...]
  (var self (setmetatable {} J2MEKeyFactory))
  (J2MEKeyFactory._jinit self ...)
  self)
(fn J2MEKeyFactory.init [self]
  (var gameKeyArray [self.gameKeyFactory.DOWN self.gameKeyFactory.FIRE self.gameKeyFactory.GAME_A self.gameKeyFactory.GAME_B self.gameKeyFactory.GAME_C self.gameKeyFactory.GAME_D self.gameKeyFactory.KEY_NUM0 self.gameKeyFactory.KEY_NUM1 self.gameKeyFactory.KEY_NUM2 self.gameKeyFactory.KEY_NUM3 self.gameKeyFactory.KEY_NUM4 self.gameKeyFactory.KEY_NUM5 self.gameKeyFactory.KEY_NUM6 self.gameKeyFactory.KEY_NUM7 self.gameKeyFactory.KEY_NUM8 self.gameKeyFactory.KEY_NUM9 self.gameKeyFactory.KEY_POUND self.gameKeyFactory.KEY_STAR self.gameKeyFactory.LEFT self.gameKeyFactory.LEVEL_DOWN self.gameKeyFactory.LEVEL_UP self.gameKeyFactory.NONE self.gameKeyFactory.RIGHT self.gameKeyFactory.UP])
  (var inputFactory (InputFactory.getInstance))
  (do
    (var index (or gameKeyArray.n (length gameKeyArray)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (inputFactory:add (: (. gameKeyArray (+ index 1)) "getId") (. gameKeyArray (+ index 1))))))
(fn J2MEKeyFactory.isSubmission [self input]
  (if (rawequal input self.gameKeyFactory.FIRE)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isDelete [self input]
  (if (rawequal input self.gameKeyFactory.GAME_D)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isBackSpace [self input]
  false)
(fn J2MEKeyFactory.isUp [self input]
  (if (rawequal input self.gameKeyFactory.UP)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isDown [self input]
  (if (rawequal input self.gameKeyFactory.DOWN)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isLeft [self input]
  (if (rawequal input self.gameKeyFactory.LEFT)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isRight [self input]
  (if (rawequal input self.gameKeyFactory.RIGHT)
    (do
      true)
    (do
      false)))
(fn J2MEKeyFactory.isEnter [self input]
  (if (rawequal input self.gameKeyFactory.FIRE)
    (do
      true)
    (do
      false)))
(set J2MEKeyFactory.instance_f (J2MEKeyFactory.new))
J2MEKeyFactory

