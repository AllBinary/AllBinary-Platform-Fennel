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
;; package org.allbinary.graphics.color
(var ColorTemperatureUtil {})
(tset package.loaded "org.allbinary.graphics.color.ColorTemperatureUtil" ColorTemperatureUtil)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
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
(set ColorTemperatureUtil.__index ColorTemperatureUtil)
(set ColorTemperatureUtil.className "ColorTemperatureUtil")
(set ColorTemperatureUtil.javaClassName "org.allbinary.graphics.color.ColorTemperatureUtil")
(fn ColorTemperatureUtil._init_fields [self]
  (set self.basicColorFactory (BasicColorFactory.getInstance)))
(fn ColorTemperatureUtil._jinit [self]
  (ColorTemperatureUtil._init_fields self)
  self)
(fn ColorTemperatureUtil.new []
  (ColorTemperatureUtil._jinit (setmetatable {} ColorTemperatureUtil)))
(fn ColorTemperatureUtil.getInstance []
  ColorTemperatureUtil.instance_f)
(fn ColorTemperatureUtil.getBasicColor [self thirdTemp]
  (var basicColor self.basicColorFactory.RED)
  (if (> thirdTemp 3700)
    (do
      (set basicColor self.basicColorFactory.PURPLE)) (> thirdTemp 3200)
    (do
      (set basicColor self.basicColorFactory.BLUE)) (> thirdTemp 2700)
    (do
      (set basicColor self.basicColorFactory.PUCE)) (> thirdTemp 2200)
    (do
      (set basicColor self.basicColorFactory.WHITE)) (> thirdTemp 1700)
    (do
      (set basicColor self.basicColorFactory.GREEN)) (> thirdTemp 1200)
    (do
      (set basicColor self.basicColorFactory.YELLOW)) (> thirdTemp 700)
    (do
      (set basicColor self.basicColorFactory.ORANGE)))
  basicColor)
(set ColorTemperatureUtil.instance_f (ColorTemperatureUtil.new))
ColorTemperatureUtil

