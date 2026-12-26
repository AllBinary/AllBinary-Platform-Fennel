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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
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
(set Line.__index Line)
(set Line.className "Line")
(set Line.javaClassName "org.allbinary.graphics.Line")
(fn Line._init_fields [self]
  (if (= self.p1_pLine nil)
    (do
      (set self.p1_pLine nil)))
  (if (= self.p2_pLine nil)
    (do
      (set self.p2_pLine nil)))
  (if (= self.deltaX_pLine nil)
    (do
      (set self.deltaX_pLine 0.0)))
  (if (= self.deltaY_pLine nil)
    (do
      (set self.deltaY_pLine 0.0))))
(fn Line._jinit [self p1 p2]
  (Line._init_fields self)
  (set self.p1_pLine (. (PointFactory.getInstance) "ZERO_ZERO"))
  (set self.p2_pLine self.p1_pLine)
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
  (set self.deltaX_pLine (- (+ (: (self:getP1) "getX") 0.0) (+ (: (self:getP2) "getX") 0.0)))
  (set self.deltaY_pLine (- (+ (: (self:getP1) "getY") 0.0) (+ (: (self:getP2) "getY") 0.0))))
(fn Line.getDeltaX [self]
  self.deltaX_pLine)
(fn Line.getDeltaY [self]
  self.deltaY_pLine)
(fn Line.getP1 [self]
  self.p1_pLine)
(fn Line.getP2 [self]
  self.p2_pLine)
(fn Line.setP1 [self p1]
  (set self.p1_pLine p1)
  (self:update)
  (values))
(fn Line.setP2 [self p2]
  (set self.p2_pLine p2)
  (self:update)
  (values))
Line

