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
(var Line {})
(tset package.loaded "org.allbinary.graphics.Line" Line)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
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
(set Line.__index Line)
(set Line.className "Line")
(set Line.javaClassName "org.allbinary.graphics.Line")
(fn Line._init_fields [self]
  (if (= self.p1 nil)
    (do
      (set self.p1 nil)))
  (if (= self.p2 nil)
    (do
      (set self.p2 nil)))
  (if (= self.deltaX nil)
    (do
      (set self.deltaX 0.0)))
  (if (= self.deltaY nil)
    (do
      (set self.deltaY 0.0))))
(fn Line._jinit [self p1 p2]
  (Line._init_fields self)
  (set self.p1 (. (PointFactory.getInstance) "ZERO_ZERO"))
  (set self.p2 self.p1)
  (self:setP1 p1)
  (self:setP2 p2)
  self)
(fn Line.new [...]
  (var self (setmetatable {} Line))
  (Line._jinit self ...)
  self)
(fn Line.getGradient [self]
  (/ (self:getDeltaY) (self:getDeltaX)))
(fn Line.update [self]
  (set self.deltaX (- (+ (: (self:getP1) "getX") 0.0) (: (self:getP2) "getX")))
  (set self.deltaY (- (+ (: (self:getP1) "getY") 0.0) (: (self:getP2) "getY"))))
(fn Line.getDeltaX [self]
  self.deltaX)
(fn Line.getDeltaY [self]
  self.deltaY)
(fn Line.getP1 [self]
  self.p1)
(fn Line.getP2 [self]
  self.p2)
(fn Line.setP1 [self p1]
  (set self.p1 p1)
  (self:update)
  (values))
(fn Line.setP2 [self p2]
  (set self.p2 p2)
  (self:update)
  (values))
Line

