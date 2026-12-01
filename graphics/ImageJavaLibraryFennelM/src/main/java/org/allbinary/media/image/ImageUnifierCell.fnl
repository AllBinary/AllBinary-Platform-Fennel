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
(var ImageUnifierCell {})
(tset package.loaded "org.allbinary.media.image.ImageUnifierCell" ImageUnifierCell)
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
(set ImageUnifierCell.__index ImageUnifierCell)
(set ImageUnifierCell.className "ImageUnifierCell")
(set ImageUnifierCell.javaClassName "org.allbinary.media.image.ImageUnifierCell")
(fn ImageUnifierCell._init_fields [self]
  (if (= self.width nil)
    (do
      (set self.width nil)))
  (if (= self.height nil)
    (do
      (set self.height nil))))
(fn ImageUnifierCell._jinit [self width height]
  (ImageUnifierCell._init_fields self)
  (self:setWidth width)
  (self:setHeight height)
  self)
(fn ImageUnifierCell.new [...]
  (var self (setmetatable {} ImageUnifierCell))
  (ImageUnifierCell._jinit self ...)
  self)
(fn ImageUnifierCell.getWidth [self]
  self.width)
(fn ImageUnifierCell.setWidth [self width]
  (set self.width width))
(fn ImageUnifierCell.getHeight [self]
  self.height)
(fn ImageUnifierCell.setHeight [self height]
  (set self.height height))
ImageUnifierCell

