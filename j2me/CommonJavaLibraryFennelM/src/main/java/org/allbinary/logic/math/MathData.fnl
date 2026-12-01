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
;; package org.allbinary.logic.math
(var MathData {})
(tset package.loaded "org.allbinary.logic.math.MathData" MathData)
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
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set MathData.__index MathData)
(set MathData.className "MathData")
(set MathData.javaClassName "org.allbinary.logic.math.MathData")
(fn MathData._init_fields [self]
  (if (= self.EQUALS nil)
    (do
      (set self.EQUALS nil)))
  (set self.PLUS "+")
  (set self.GREATER_THAN ">")
  (if (= self.MINUS nil)
    (do
      (set self.MINUS nil)))
  (if (= self.DIVIDE nil)
    (do
      (set self.DIVIDE nil)))
  (if (= self.MULTIPLY nil)
    (do
      (set self.MULTIPLY nil))))
(fn MathData.getInstance []
  MathData.instance_f)
(fn MathData._jinit [self]
  (MathData._init_fields self)
  (var commonSeps (CommonSeps.getInstance))
  (set self.EQUALS commonSeps.EQUALS)
  (set self.MINUS commonSeps.DASH)
  (set self.DIVIDE commonSeps.FORWARD_SLASH)
  (set self.MULTIPLY (. (CommonPhoneStrings.getInstance) "STAR"))
  self)
(fn MathData.new [...]
  (var self (setmetatable {} MathData))
  (MathData._jinit self ...)
  self)
(set MathData.instance_f (MathData.new))
MathData

