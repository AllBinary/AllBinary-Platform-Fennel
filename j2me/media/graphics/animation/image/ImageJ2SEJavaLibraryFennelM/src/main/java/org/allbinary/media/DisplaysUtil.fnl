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
;; package org.allbinary.media
(var DisplaysUtil {})
(tset package.loaded "org.allbinary.media.DisplaysUtil" DisplaysUtil)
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
(var Dimension (java_lazy "java.awt.Dimension"))
(var DisplayMode (java_lazy "java.awt.DisplayMode"))
(var GraphicsDevice (java_lazy "java.awt.GraphicsDevice"))
(var GraphicsEnvironment (java_lazy "java.awt.GraphicsEnvironment"))
(var Toolkit (java_lazy "java.awt.Toolkit"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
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
(set DisplaysUtil.__index DisplaysUtil)
(set DisplaysUtil.className "DisplaysUtil")
(set DisplaysUtil.javaClassName "org.allbinary.media.DisplaysUtil")
(fn DisplaysUtil._jinit [self]
  self)
(fn DisplaysUtil.new []
  (DisplaysUtil._jinit (setmetatable {} DisplaysUtil)))
(fn DisplaysUtil.getInstance []
  DisplaysUtil.instance_f)
(fn DisplaysUtil.getPrimaryScreenSize [self]
  (var dimension (: (Toolkit.getDefaultToolkit) "getScreenSize"))
  (Rectangle.new (. (PointFactory.getInstance) "ZERO_ZERO") dimension.width dimension.height))
(fn DisplaysUtil.getScreenSizesAsRectangleArray [self]
  (var graphicsEnvironment (GraphicsEnvironment.getLocalGraphicsEnvironment))
  (var graphicsDeviceArray (graphicsEnvironment:getScreenDevices))
  (var graphicsDevice nil)
  (var displayMode nil)
  (var rectangle nil)
  (var size (or graphicsDeviceArray.n (length graphicsDeviceArray)))
  (var rectangleArray (java_new_array nil size))
  (for [index 0 (- size 1)]
    (set graphicsDevice (. graphicsDeviceArray (+ index 1)))
    (set displayMode (graphicsDevice:getDisplayMode))
    (set rectangle (Rectangle.new (. (PointFactory.getInstance) "ZERO_ZERO") (displayMode:getWidth) (displayMode:getHeight)))
    (tset rectangleArray (+ index 1) rectangle))
  rectangleArray)
(set DisplaysUtil.instance_f (DisplaysUtil.new))
DisplaysUtil

