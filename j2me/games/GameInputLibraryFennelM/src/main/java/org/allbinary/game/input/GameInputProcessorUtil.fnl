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
(var GameInputProcessorUtil {})
(tset package.loaded "org.allbinary.game.input.GameInputProcessorUtil" GameInputProcessorUtil)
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
(var GameInputProcessor (java_lazy "org.allbinary.game.input.GameInputProcessor"))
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
(set GameInputProcessorUtil.__index GameInputProcessorUtil)
(set GameInputProcessorUtil.className "GameInputProcessorUtil")
(set GameInputProcessorUtil.javaClassName "org.allbinary.game.input.GameInputProcessorUtil")
(fn GameInputProcessorUtil._jinit [self]
  self)
(fn GameInputProcessorUtil.new []
  (GameInputProcessorUtil._jinit (setmetatable {} GameInputProcessorUtil)))
(fn GameInputProcessorUtil.init [inputProcessorArray]
  (var noInputProcessor (GameInputProcessor.getInstance))
  (var total (. (InputFactory.getInstance) "MAX"))
  (for [index 0 (- total 1)]
    (var inputProcessorCanBeNull (. inputProcessorArray (+ index 1)))
    (if (rawequal inputProcessorCanBeNull nil)
      (do
        (tset inputProcessorArray (+ index 1) noInputProcessor)))))
GameInputProcessorUtil

