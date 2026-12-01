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
(var DiveAndDirectionalTrackingAICompositeVisitorFactory {})
(tset package.loaded "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAICompositeVisitorFactory" DiveAndDirectionalTrackingAICompositeVisitorFactory)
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
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var DiveAndDirectionalTrackingAI (java_lazy "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI"))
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
(set DiveAndDirectionalTrackingAICompositeVisitorFactory.__index DiveAndDirectionalTrackingAICompositeVisitorFactory)
(set DiveAndDirectionalTrackingAICompositeVisitorFactory.className "DiveAndDirectionalTrackingAICompositeVisitorFactory")
(set DiveAndDirectionalTrackingAICompositeVisitorFactory.javaClassName "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAICompositeVisitorFactory")
(fn DiveAndDirectionalTrackingAICompositeVisitorFactory._jinit [self]
  self)
(fn DiveAndDirectionalTrackingAICompositeVisitorFactory.new []
  (DiveAndDirectionalTrackingAICompositeVisitorFactory._jinit (setmetatable {} DiveAndDirectionalTrackingAICompositeVisitorFactory)))
(fn DiveAndDirectionalTrackingAICompositeVisitorFactory.getInstance [self diveBombAI]
  (Visitor.getInstance))
DiveAndDirectionalTrackingAICompositeVisitorFactory

