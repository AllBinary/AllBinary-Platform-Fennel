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
(var Direction {})
(tset package.loaded "org.allbinary.direction.Direction" Direction)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set Direction.__index Direction)
(set Direction.className "Direction")
(set Direction.javaClassName "org.allbinary.direction.Direction")
(fn Direction._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.otherName nil)
    (do
      (set self.otherName nil)))
  (if (= self.value nil)
    (do
      (set self.value 0)))
  (if (= self.frameFactor nil)
    (do
      (set self.frameFactor 0))))
(fn Direction._jinit [self name otherName value frameFactor]
  (Direction._init_fields self)
  (set self.name_f name)
  (set self.otherName otherName)
  (set self.value value)
  (set self.frameFactor frameFactor)
  (tset Direction.directionArray (+ value 1) self)
  self)
(fn Direction.new [...]
  (var self (setmetatable {} Direction))
  (Direction._jinit self ...)
  self)
(fn Direction.getInstance [direction]
  (. Direction.directionArray (+ direction 1)))
(fn Direction.getValue [self]
  self.value)
(fn Direction.getFrameFactor [self]
  self.frameFactor)
(fn Direction.getOtherName [self]
  self.otherName)
(fn Direction.getName [self]
  self.name_f)
(fn Direction.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Direction: ")
  (stringBuffer:append (self:getName))
  (stringBuffer:append " Or: ")
  (stringBuffer:append (self:getOtherName))
  (stringBuffer:append " Value: ")
  (stringBuffer:appendint self.value)
  (tostring stringBuffer))
(do
  (set Direction.__tostring (fn [self]
      (self:toString))))
(set Direction.directionArray (java_new_array nil 13))
Direction

