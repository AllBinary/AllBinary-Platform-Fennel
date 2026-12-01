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
;; package org.allbinary.media.image
(var ImageUnifierProperties {})
(tset package.loaded "org.allbinary.media.image.ImageUnifierProperties" ImageUnifierProperties)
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
(var ImageUnifierCell (java_lazy "org.allbinary.media.image.ImageUnifierCell"))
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
(set ImageUnifierProperties.__index ImageUnifierProperties)
(set ImageUnifierProperties.className "ImageUnifierProperties")
(set ImageUnifierProperties.javaClassName "org.allbinary.media.image.ImageUnifierProperties")
(fn ImageUnifierProperties._init_fields [self]
  (if (= self.rows nil)
    (do
      (set self.rows nil)))
  (if (= self.columns nil)
    (do
      (set self.columns nil)))
  (if (= self.imageUnifierCell nil)
    (do
      (set self.imageUnifierCell nil))))
(fn ImageUnifierProperties._jinit [self]
  (ImageUnifierProperties._init_fields self)
  self)
(fn ImageUnifierProperties.new [...]
  (var self (setmetatable {} ImageUnifierProperties))
  (ImageUnifierProperties._jinit self ...)
  self)
(fn ImageUnifierProperties.getWidth [self]
  (* ((. (require "allbinary_java") "number_value") (self:getColumns) "intValue") ((. (require "allbinary_java") "number_value") (: (self:getImageUnifierCell) "getWidth") "intValue")))
(fn ImageUnifierProperties.getHeight [self]
  (* ((. (require "allbinary_java") "number_value") (self:getRows) "intValue") ((. (require "allbinary_java") "number_value") (: (self:getImageUnifierCell) "getHeight") "intValue")))
(fn ImageUnifierProperties.getRows [self]
  self.rows)
(fn ImageUnifierProperties.setRows [self rows]
  (set self.rows rows))
(fn ImageUnifierProperties.getColumns [self]
  self.columns)
(fn ImageUnifierProperties.setColumns [self columns]
  (set self.columns columns))
(fn ImageUnifierProperties.getImageUnifierCell [self]
  self.imageUnifierCell)
(fn ImageUnifierProperties.setImageUnifierCell [self imageUnifierCell]
  (set self.imageUnifierCell imageUnifierCell))
ImageUnifierProperties

