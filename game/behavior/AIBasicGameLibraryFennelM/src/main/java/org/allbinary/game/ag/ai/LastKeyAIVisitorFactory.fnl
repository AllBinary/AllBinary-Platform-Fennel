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
;; package org.allbinary.game.ag.ai
(var LastKeyAIVisitorFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.LastKeyAIVisitorFactory" LastKeyAIVisitorFactory)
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
(var LastKeyAIVisitor (java_lazy "org.allbinary.game.ag.ai.LastKeyAIVisitor"))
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
(set LastKeyAIVisitorFactory.__index LastKeyAIVisitorFactory)
(set LastKeyAIVisitorFactory.className "LastKeyAIVisitorFactory")
(set LastKeyAIVisitorFactory.javaClassName "org.allbinary.game.ag.ai.LastKeyAIVisitorFactory")
(fn LastKeyAIVisitorFactory._jinit [self]
  self)
(fn LastKeyAIVisitorFactory.new []
  (LastKeyAIVisitorFactory._jinit (setmetatable {} LastKeyAIVisitorFactory)))
(fn LastKeyAIVisitorFactory.getInstance []
  LastKeyAIVisitorFactory.instance_f)
(set LastKeyAIVisitorFactory.instance_f (LastKeyAIVisitor.new))
LastKeyAIVisitorFactory

