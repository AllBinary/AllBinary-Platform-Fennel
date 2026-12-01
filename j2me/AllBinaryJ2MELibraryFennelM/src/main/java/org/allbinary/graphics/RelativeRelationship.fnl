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
;; package org.allbinary.graphics
(var RelativeRelationship {})
(tset package.loaded "org.allbinary.graphics.RelativeRelationship" RelativeRelationship)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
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
(set RelativeRelationship.__index RelativeRelationship)
(set RelativeRelationship.className "RelativeRelationship")
(set RelativeRelationship.javaClassName "org.allbinary.graphics.RelativeRelationship")
(fn RelativeRelationship._init_fields [self]
  (if (= self.typesAllowedList nil)
    (do
      (set self.typesAllowedList nil)))
  (if (= self.x nil)
    (do
      (set self.x 0)))
  (if (= self.y nil)
    (do
      (set self.y 0)))
  (if (= self.z nil)
    (do
      (set self.z 0))))
(fn RelativeRelationship._jinit [self point typesAllowedList]
  (RelativeRelationship._init_fields self)
  (set self.x (point:getX))
  (set self.y (point:getY))
  (set self.z (point:getZ))
  (set self.typesAllowedList typesAllowedList)
  self)
(fn RelativeRelationship.new [...]
  (var self (setmetatable {} RelativeRelationship))
  (RelativeRelationship._jinit self ...)
  self)
(fn RelativeRelationship.getX [self]
  self.x)
(fn RelativeRelationship.getY [self]
  self.y)
(fn RelativeRelationship.getZ [self]
  self.z)
(fn RelativeRelationship.getTypesAllowedList [self]
  self.typesAllowedList)
(fn RelativeRelationship.setTypesAllowedList [self typesAllowedList]
  (set self.typesAllowedList typesAllowedList))
(set RelativeRelationship.NULL_RELATIVE_RELATIONSHIP (RelativeRelationship.new (. (PointFactory.getInstance) "ZERO_ZERO") (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
RelativeRelationship

