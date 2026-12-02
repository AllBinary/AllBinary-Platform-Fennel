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
(var Rectangle {})
(tset package.loaded "org.allbinary.graphics.Rectangle" Rectangle)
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
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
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
(set Rectangle.__index Rectangle)
(set Rectangle.className "Rectangle")
(set Rectangle.javaClassName "org.allbinary.graphics.Rectangle")
(fn Rectangle._init_fields [self]
  (if (= self.point nil)
    (do
      (set self.point nil)))
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0))))
(fn Rectangle._jinit [self point width height]
  (Rectangle._init_fields self)
  (set self.point point)
  (set self.width width)
  (set self.height height)
  self)
(fn Rectangle.new [...]
  (var self (setmetatable {} Rectangle))
  (Rectangle._jinit self ...)
  self)
(fn Rectangle.getPoint [self]
  self.point)
(fn Rectangle.setPoint [self point]
  (set self.point point))
(fn Rectangle.getMaxX [self]
  (+ (self.point:getX) self.width))
(fn Rectangle.getMaxY [self]
  (+ (self.point:getY) self.height))
(fn Rectangle.getWidth [self]
  self.width)
(fn Rectangle.setWidth [self width]
  (set self.width width))
(fn Rectangle.getHeight [self]
  self.height)
(fn Rectangle.setHeight [self height]
  (set self.height height))
(fn Rectangle.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring (self:getPoint)))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append (. (CommonLabels.getInstance) "WIDTH_LABEL"))
  (stringBuffer:appendint (self:getWidth))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append (. (CommonLabels.getInstance) "HEIGHT_LABEL"))
  (stringBuffer:appendint (self:getHeight))
  (stringBuffer:append " MaxX: ")
  (stringBuffer:appendint (self:getMaxX))
  (stringBuffer:append " MaxY: ")
  (stringBuffer:appendint (self:getMaxY))
  (tostring stringBuffer))
(do
  (set Rectangle.__tostring (fn [self]
      (self:toString))))
Rectangle

