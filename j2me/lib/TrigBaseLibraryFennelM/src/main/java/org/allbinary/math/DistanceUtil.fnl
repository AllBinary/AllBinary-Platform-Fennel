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
;; package org.allbinary.math
(var DistanceUtil {})
(tset package.loaded "org.allbinary.math.DistanceUtil" DistanceUtil)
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
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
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
(set DistanceUtil.__index DistanceUtil)
(set DistanceUtil.className "DistanceUtil")
(set DistanceUtil.javaClassName "org.allbinary.math.DistanceUtil")
(fn DistanceUtil._init_fields [self]
  (set self.mathUtil (MathUtil.getInstance)))
(fn DistanceUtil._jinit [self]
  (DistanceUtil._init_fields self)
  self)
(fn DistanceUtil.new []
  (DistanceUtil._jinit (setmetatable {} DistanceUtil)))
(fn DistanceUtil.getInstance []
  DistanceUtil.instance_f)
(fn DistanceUtil.getDistance [self x1 y1 x2 y2]
  (var dx (- x1 x2))
  (var dy (- y1 y2))
  (java_int (self.mathUtil:sqrt (+ (* dx dx) (* dy dy)))))
(set DistanceUtil.instance_f (DistanceUtil.new))
DistanceUtil

