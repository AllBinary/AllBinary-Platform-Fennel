;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.graphics.displayable
(var GameTickDisplayInfoSingleton {})
(tset package.loaded "org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton" GameTickDisplayInfoSingleton)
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
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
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
(set GameTickDisplayInfoSingleton.__index GameTickDisplayInfoSingleton)
(set GameTickDisplayInfoSingleton.className "GameTickDisplayInfoSingleton")
(set GameTickDisplayInfoSingleton.javaClassName "org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton")
(fn GameTickDisplayInfoSingleton._init_fields [self]
  (set self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (set self.lastWidth (self.displayInfoSingleton:getLastWidth))
  (set self.lastHeight (self.displayInfoSingleton:getLastHeight))
  (set self.lastHalfWidth (self.displayInfoSingleton:getLastHalfWidth))
  (set self.lastHalfHeight (self.displayInfoSingleton:getLastHalfHeight)))
(fn GameTickDisplayInfoSingleton._jinit [self]
  (GameTickDisplayInfoSingleton._init_fields self)
  self)
(fn GameTickDisplayInfoSingleton.new []
  (GameTickDisplayInfoSingleton._jinit (setmetatable {} GameTickDisplayInfoSingleton)))
(fn GameTickDisplayInfoSingleton.getInstance []
  GameTickDisplayInfoSingleton.instance_f)
(fn GameTickDisplayInfoSingleton.update [self]
  (set self.lastWidth (self.displayInfoSingleton:getLastWidth))
  (set self.lastHeight (self.displayInfoSingleton:getLastHeight))
  (set self.lastHalfWidth (self.displayInfoSingleton:getLastHalfWidth))
  (set self.lastHalfHeight (self.displayInfoSingleton:getLastHalfHeight)))
(fn GameTickDisplayInfoSingleton.getLastWidth [self]
  self.lastWidth)
(fn GameTickDisplayInfoSingleton.getLastHeight [self]
  self.lastHeight)
(fn GameTickDisplayInfoSingleton.getLastHalfWidth [self]
  self.lastHalfWidth)
(fn GameTickDisplayInfoSingleton.getLastHalfHeight [self]
  self.lastHalfHeight)
(set GameTickDisplayInfoSingleton.instance_f (GameTickDisplayInfoSingleton.new))
GameTickDisplayInfoSingleton

