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
;; package org.allbinary.bounds
(var BoundsVisitorInterface {})
(tset package.loaded "org.allbinary.bounds.BoundsVisitorInterface" BoundsVisitorInterface)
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
(set BoundsVisitorInterface.__index BoundsVisitorInterface)
(set BoundsVisitorInterface.className "BoundsVisitorInterface")
(set BoundsVisitorInterface.javaClassName "org.allbinary.bounds.BoundsVisitorInterface")
(fn BoundsVisitorInterface.getX [self]
  (error "abstract method getX")
  (values))
(fn BoundsVisitorInterface.getY [self]
  (error "abstract method getY")
  (values))
(fn BoundsVisitorInterface.maxX [self]
  (error "abstract method maxX")
  (values))
(fn BoundsVisitorInterface.maxY [self]
  (error "abstract method maxY")
  (values))
(fn BoundsVisitorInterface.minX [self]
  (error "abstract method minX")
  (values))
(fn BoundsVisitorInterface.minY [self]
  (error "abstract method minY")
  (values))
BoundsVisitorInterface

