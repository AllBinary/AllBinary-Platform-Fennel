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
(var ActivityFractureInputUtilFactory {})
(tset package.loaded "org.allbinary.android.input.motion.ActivityFractureInputUtilFactory" ActivityFractureInputUtilFactory)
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
(var ActivityFractureUtil (java_lazy "org.allbinary.android.ActivityFractureUtil"))
(var AndroidInfoFactory (java_lazy "org.allbinary.android.AndroidInfoFactory"))
(var ActivityFractureUtilAPI1 (java_lazy "org.allbinary.android.api1.ActivityFractureUtilAPI1"))
(var ActivityFractureUtilAPI16 (java_lazy "org.allbinary.android.api16.ActivityFractureUtilAPI16"))
(var ActivityFractureUtilAPI19 (java_lazy "org.allbinary.android.api19.ActivityFractureUtilAPI19"))
(var ActivityFractureUtilAPI5 (java_lazy "org.allbinary.android.api5.ActivityFractureUtilAPI5"))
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
(set ActivityFractureInputUtilFactory.__index ActivityFractureInputUtilFactory)
(set ActivityFractureInputUtilFactory.className "ActivityFractureInputUtilFactory")
(set ActivityFractureInputUtilFactory.javaClassName "org.allbinary.android.input.motion.ActivityFractureInputUtilFactory")
(fn ActivityFractureInputUtilFactory._jinit [self]
  self)
(fn ActivityFractureInputUtilFactory.new []
  (ActivityFractureInputUtilFactory._jinit (setmetatable {} ActivityFractureInputUtilFactory)))
(fn ActivityFractureInputUtilFactory.getInstance []
  (var SDK_VERSION (: (AndroidInfoFactory.getInstance) "getVersion"))
  (if (<= SDK_VERSION 4)
    (do
      (ActivityFractureUtilAPI1.getInstance)) (<= SDK_VERSION 15)
    (do
      (ActivityFractureUtilAPI5.getInstance)) (<= SDK_VERSION 16)
    (do
      (ActivityFractureUtilAPI16.getInstance))
    (do
      (ActivityFractureUtilAPI19.getInstance))))
ActivityFractureInputUtilFactory

