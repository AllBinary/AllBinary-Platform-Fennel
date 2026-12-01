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
(var GameInputMotionInfoFactory {})
(tset package.loaded "org.allbinary.android.input.motion.GameInputMotionInfoFactory" GameInputMotionInfoFactory)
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
(var GameInputMotionInfoAPI1 (java_lazy "org.allbinary.android.input.motion.api1.GameInputMotionInfoAPI1"))
(var GameInputMotionInfoAPI5 (java_lazy "org.allbinary.android.input.motion.api5.GameInputMotionInfoAPI5"))
(var GameInputMotionInfo (java_lazy "org.allbinary.android.input.motion.GameInputMotionInfo"))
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
(set GameInputMotionInfoFactory.__index GameInputMotionInfoFactory)
(set GameInputMotionInfoFactory.className "GameInputMotionInfoFactory")
(set GameInputMotionInfoFactory.javaClassName "org.allbinary.android.input.motion.GameInputMotionInfoFactory")
(fn GameInputMotionInfoFactory._jinit [self]
  self)
(fn GameInputMotionInfoFactory.new []
  (GameInputMotionInfoFactory._jinit (setmetatable {} GameInputMotionInfoFactory)))
(fn GameInputMotionInfoFactory.getInstance []
  (var SDK_VERSION (: (AndroidInfoFactory.getInstance) "getVersion"))
  (if (<= SDK_VERSION 4)
    (do
      (GameInputMotionInfoAPI1.getInstance))
    (do
      (GameInputMotionInfoAPI5.getInstance))))
GameInputMotionInfoFactory

