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
(var AngleIncrementInfoFactory {})
(tset package.loaded "org.allbinary.math.AngleIncrementInfoFactory" AngleIncrementInfoFactory)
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
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleIncrementInfo (java_lazy "org.allbinary.math.AngleIncrementInfo"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set AngleIncrementInfoFactory.__index AngleIncrementInfoFactory)
(set AngleIncrementInfoFactory.className "AngleIncrementInfoFactory")
(set AngleIncrementInfoFactory.javaClassName "org.allbinary.math.AngleIncrementInfoFactory")
(fn AngleIncrementInfoFactory._init_fields [self]
  (set self.angleIncrementInfo (java_new_array nil (java_int (. (AngleFactory.getInstance) "TOTAL_ANGLE")))))
(fn AngleIncrementInfoFactory._jinit [self]
  (AngleIncrementInfoFactory._init_fields self)
  self)
(fn AngleIncrementInfoFactory.new []
  (AngleIncrementInfoFactory._jinit (setmetatable {} AngleIncrementInfoFactory)))
(fn AngleIncrementInfoFactory.getInstance []
  AngleIncrementInfoFactory.instance_f)
(fn AngleIncrementInfoFactory.getAt [self angleIncrement]
  (var halfAngleIncrement (// angleIncrement (lshift 1 1)))
  (var angleIncrementInfo nil)
  (var angleIncrementInfoCanBeNull (. self.angleIncrementInfo (+ halfAngleIncrement 1)))
  (if (rawequal angleIncrementInfoCanBeNull nil)
    (do
      (set angleIncrementInfo (AngleIncrementInfo.new angleIncrement))
      (tset self.angleIncrementInfo (+ halfAngleIncrement 1) angleIncrementInfo)
      angleIncrementInfo)
    (do
      (set angleIncrementInfo angleIncrementInfoCanBeNull)
      angleIncrementInfo)))
(set AngleIncrementInfoFactory.instance_f (AngleIncrementInfoFactory.new))
AngleIncrementInfoFactory

