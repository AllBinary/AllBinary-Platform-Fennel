;; Generated Code Do Not Modify
;; package org.allbinary.graphics.displayable
(var ScreenRelationalUtil {})
(tset package.loaded "org.allbinary.graphics.displayable.ScreenRelationalUtil" ScreenRelationalUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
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
(set ScreenRelationalUtil.__index ScreenRelationalUtil)
(set ScreenRelationalUtil.className "ScreenRelationalUtil")
(set ScreenRelationalUtil.javaClassName "org.allbinary.graphics.displayable.ScreenRelationalUtil")
(fn ScreenRelationalUtil._jinit [self]
  self)
(fn ScreenRelationalUtil.new []
  (ScreenRelationalUtil._jinit (setmetatable {} ScreenRelationalUtil)))
(fn ScreenRelationalUtil.getInstance []
  ScreenRelationalUtil.instance_f)
(fn ScreenRelationalUtil.getScaleImage [self image]
  (self:getScaleWH (image:getWidth) (image:getHeight)))
(fn ScreenRelationalUtil.getScaleWH [self aWidth aHeight]
  (self:getScaleWHA aWidth aHeight 20))
(fn ScreenRelationalUtil.getScaleWHA [self aWidth aHeight add]
  (var displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (var last (displayInfoSingleton:getLast))
  (var width (+ (. last (+ displayInfoSingleton.WIDTH 1)) 0.0))
  (var height (+ (. last (+ displayInfoSingleton.HEIGHT 1)) 0.0))
  (var largestSize width)
  (if (< largestSize height)
    (do
      (set largestSize height)))
  (var scale (/ largestSize (+ aWidth 0.0)))
  scale)
(fn ScreenRelationalUtil.getScaledHeight [self aWidth aHeight]
  (java_int (* (self:getScaleWH aWidth aHeight) (+ aHeight 0.0))))
(fn ScreenRelationalUtil.getScaledHeightAdd [self aWidth aHeight add]
  (java_int (* (self:getScaleWHA aWidth aHeight add) (+ aHeight 0.0))))
(set ScreenRelationalUtil.instance_f (ScreenRelationalUtil.new))
ScreenRelationalUtil

