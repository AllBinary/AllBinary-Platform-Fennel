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
;; package org.allbinary.direction
(var DirectionUtil {})
(tset package.loaded "org.allbinary.direction.DirectionUtil" DirectionUtil)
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
(var Angle (java_lazy "org.allbinary.math.Angle"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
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
(set DirectionUtil.__index DirectionUtil)
(set DirectionUtil.className "DirectionUtil")
(set DirectionUtil.javaClassName "org.allbinary.direction.DirectionUtil")
(fn DirectionUtil._init_fields [self]
  (set self.directionArray (java_new_array nil 10))
  (set self.directionArray2 (java_new_array nil 10)))
(fn DirectionUtil.getInstance []
  DirectionUtil.instance_f)
(fn DirectionUtil._jinit [self]
  (DirectionUtil._init_fields self)
  (var angleFactory (AngleFactory.getInstance))
  (var directionFactory (DirectionFactory.getInstance))
  (tset self.directionArray (+ (directionFactory.LEFT:getValue) 1) angleFactory.LEFT)
  (tset self.directionArray (+ (directionFactory.RIGHT:getValue) 1) angleFactory.RIGHT)
  (tset self.directionArray (+ (directionFactory.UP:getValue) 1) angleFactory.UP)
  (tset self.directionArray (+ (directionFactory.DOWN:getValue) 1) angleFactory.DOWN)
  (tset self.directionArray2 (+ (directionFactory.LEFT:getValue) 1) angleFactory.LEFT)
  (tset self.directionArray2 (+ (directionFactory.RIGHT:getValue) 1) angleFactory.RIGHT)
  (tset self.directionArray2 (+ (directionFactory.UP:getValue) 1) angleFactory.UP)
  (tset self.directionArray2 (+ (directionFactory.DOWN:getValue) 1) angleFactory.DOWN)
  self)
(fn DirectionUtil.new [...]
  (var self (setmetatable {} DirectionUtil))
  (DirectionUtil._jinit self ...)
  self)
(fn DirectionUtil.getAngle [self direction]
  (. self.directionArray2 (+ (direction:getValue) 1)))
(fn DirectionUtil.getFrameAngle [self direction]
  (. self.directionArray (+ (direction:getValue) 1)))
(set DirectionUtil.instance_f (DirectionUtil.new))
DirectionUtil

