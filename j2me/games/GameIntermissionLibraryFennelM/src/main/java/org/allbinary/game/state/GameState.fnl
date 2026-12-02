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
;; package org.allbinary.game.state
(var GameState {})
(tset package.loaded "org.allbinary.game.state.GameState" GameState)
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
(set GameState.__index GameState)
(set GameState.className "GameState")
(set GameState.javaClassName "org.allbinary.game.state.GameState")
(fn GameState._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn GameState._jinit [self name state]
  (GameState._init_fields self)
  (set self.name_f name)
  self)
(fn GameState.new [...]
  (var self (setmetatable {} GameState))
  (GameState._jinit self ...)
  self)
(fn GameState.toString [self]
  self.name_f)
(do
  (set GameState.__tostring (fn [self]
      (self:toString))))
GameState

