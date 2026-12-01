;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2009 AllBinary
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
;; package org.allbinary.android.input.motion
(var GameInputMotionEventProcessorFactory {})
(tset package.loaded "org.allbinary.android.input.motion.GameInputMotionEventProcessorFactory" GameInputMotionEventProcessorFactory)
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
(var AndroidInfoFactory (java_lazy "org.allbinary.android.AndroidInfoFactory"))
(var GameInputMotionEventProcessorAPI1 (java_lazy "org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1"))
(var GameInputMotionEventProcessorAPI5 (java_lazy "org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5"))
(var BaseGameInputMotionEventProcessor (java_lazy "org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor"))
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
(set GameInputMotionEventProcessorFactory.__index GameInputMotionEventProcessorFactory)
(set GameInputMotionEventProcessorFactory.className "GameInputMotionEventProcessorFactory")
(set GameInputMotionEventProcessorFactory.javaClassName "org.allbinary.android.input.motion.GameInputMotionEventProcessorFactory")
(fn GameInputMotionEventProcessorFactory._jinit [self]
  self)
(fn GameInputMotionEventProcessorFactory.new []
  (GameInputMotionEventProcessorFactory._jinit (setmetatable {} GameInputMotionEventProcessorFactory)))
(fn GameInputMotionEventProcessorFactory.getInstance []
  (var SDK_VERSION (: (AndroidInfoFactory.getInstance) "getVersion"))
  (if (<= SDK_VERSION 4)
    (do
      (GameInputMotionEventProcessorAPI1.getInstance))
    (do
      (GameInputMotionEventProcessorAPI5.getInstance))))
GameInputMotionEventProcessorFactory

