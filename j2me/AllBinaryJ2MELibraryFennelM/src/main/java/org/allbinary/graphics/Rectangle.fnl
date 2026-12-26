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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set Rectangle.__index Rectangle)
(set Rectangle.className "Rectangle")
(set Rectangle.javaClassName "org.allbinary.graphics.Rectangle")
(fn Rectangle._init_fields [self]
  (if (= self.point_pRectangle nil)
    (do
      (set self.point_pRectangle nil)))
  (if (= self.width_pRectangle nil)
    (do
      (set self.width_pRectangle 0)))
  (if (= self.height_pRectangle nil)
    (do
      (set self.height_pRectangle 0))))
(fn Rectangle._jinit [self point width height]
  (Rectangle._init_fields self)
  (set self.point_pRectangle point)
  (set self.width_pRectangle width)
  (set self.height_pRectangle height)
  self)
(fn Rectangle.new [...]
  (var self (setmetatable {} Rectangle))
  (Rectangle._jinit self ...)
  self)
(fn Rectangle.getPoint [self]
  self.point_pRectangle)
(fn Rectangle.setPoint [self point]
  (set self.point_pRectangle point))
(fn Rectangle.getMaxX [self]
  (- (band (+ (+ (self.point_pRectangle:getX) self.width_pRectangle) 0x80000000) 0xFFFFFFFF) 0x80000000))
(fn Rectangle.getMaxY [self]
  (- (band (+ (+ (self.point_pRectangle:getY) self.height_pRectangle) 0x80000000) 0xFFFFFFFF) 0x80000000))
(fn Rectangle.getWidth [self]
  self.width_pRectangle)
(fn Rectangle.setWidth [self width]
  (set self.width_pRectangle width))
(fn Rectangle.getHeight [self]
  self.height_pRectangle)
(fn Rectangle.setHeight [self height]
  (set self.height_pRectangle height))
(fn Rectangle.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append ((. (require "allbinary_java") "to_string") (self:getPoint)))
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
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set Rectangle.__tostring (fn [self]
      (self:toString))))
Rectangle

