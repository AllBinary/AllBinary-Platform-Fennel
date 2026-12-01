;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.graphics.color
(var ColorUtil {})
(tset package.loaded "org.allbinary.graphics.color.ColorUtil" ColorUtil)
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
(var Color (java_lazy "java.awt.Color"))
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
(set ColorUtil.__index ColorUtil)
(set ColorUtil.className "ColorUtil")
(set ColorUtil.javaClassName "org.allbinary.graphics.color.ColorUtil")
(fn ColorUtil._jinit [self]
  self)
(fn ColorUtil.new []
  (ColorUtil._jinit (setmetatable {} ColorUtil)))
(fn ColorUtil.getInstance []
  ColorUtil.instance_f)
(fn ColorUtil.isGreyishOrWhiteLike [self color]
  (if (or (or (> (math.abs (- (color:getRed) (color:getGreen))) 20) (> (math.abs (- (color:getRed) (color:getBlue))) 20)) (> (math.abs (- (color:getGreen) (color:getBlue))) 20))
    (do
      false)
    (do
      true)))
(fn ColorUtil.isDark [self color]
  (if (and (and (< (color:getRed) 0x77) (< (color:getRed) 0x77)) (< (color:getRed) 0x77))
    (do
      true)
    (do
      false)))
(set ColorUtil.instance_f (ColorUtil.new))
ColorUtil

