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
;; package org.allbinary.graphics.j2me.workarea.tools
(var PointsUtil {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.PointsUtil" PointsUtil)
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
(var VectorRotationGenerator (java_lazy "org.allbinary.animation.VectorRotationGenerator"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set PointsUtil.__index PointsUtil)
(set PointsUtil.className "PointsUtil")
(set PointsUtil.javaClassName "org.allbinary.graphics.j2me.workarea.tools.PointsUtil")
(fn PointsUtil._jinit [self]
  self)
(fn PointsUtil.new []
  (PointsUtil._jinit (setmetatable {} PointsUtil)))
(fn PointsUtil.getInstance []
  PointsUtil.instance_f)
(fn PointsUtil.doTransforms [self pointVector angle fulcrumPoint]
  (: (VectorRotationGenerator.getInstance) "getListAtAngle" (fulcrumPoint:getX) (fulcrumPoint:getY) pointVector (: (AngleFactory.getInstance) "getAt" ((. (require "allbinary_java") "number_value") angle "intValue"))))
(set PointsUtil.instance_f (PointsUtil.new))
PointsUtil

