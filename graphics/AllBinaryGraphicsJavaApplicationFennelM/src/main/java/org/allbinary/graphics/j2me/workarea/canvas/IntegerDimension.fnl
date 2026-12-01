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
;; package org.allbinary.graphics.j2me.workarea.canvas
(var IntegerDimension {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension" IntegerDimension)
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
(set IntegerDimension.__index IntegerDimension)
(set IntegerDimension.className "IntegerDimension")
(set IntegerDimension.javaClassName "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension")
(fn IntegerDimension._init_fields [self]
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0))))
(fn IntegerDimension._jinit [self width height]
  (IntegerDimension._init_fields self)
  (self:setWidth width)
  (self:setHeight height)
  self)
(fn IntegerDimension.new [...]
  (var self (setmetatable {} IntegerDimension))
  (IntegerDimension._jinit self ...)
  self)
(fn IntegerDimension.getWidth [self]
  self.width)
(fn IntegerDimension.setWidth [self width]
  (set self.width width))
(fn IntegerDimension.getHeight [self]
  self.height)
(fn IntegerDimension.setHeight [self height]
  (set self.height height))
IntegerDimension

