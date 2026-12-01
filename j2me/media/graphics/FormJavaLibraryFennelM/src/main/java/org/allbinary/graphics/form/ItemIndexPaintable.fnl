;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.graphics.form
(var ItemIndexPaintable {})
(tset package.loaded "org.allbinary.graphics.form.ItemIndexPaintable" ItemIndexPaintable)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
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
(set ItemIndexPaintable.__index ItemIndexPaintable)
(set ItemIndexPaintable.className "ItemIndexPaintable")
(set ItemIndexPaintable.javaClassName "org.allbinary.graphics.form.ItemIndexPaintable")
(fn ItemIndexPaintable._jinit [self]
  self)
(fn ItemIndexPaintable.new []
  (ItemIndexPaintable._jinit (setmetatable {} ItemIndexPaintable)))
(fn ItemIndexPaintable.getInstance []
  ItemIndexPaintable.instance_f)
(fn ItemIndexPaintable.paint [self graphics index item dx dy]
  0)
(set ItemIndexPaintable.instance_f (ItemIndexPaintable.new))
ItemIndexPaintable

