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
;; package org.allbinary.media.image.comparison.motion
(var MotionRectanglesResultsFrameCacheable {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable" MotionRectanglesResultsFrameCacheable)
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
(var CacheableInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterface"))
(var MotionRectangles (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangles"))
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
(set MotionRectanglesResultsFrameCacheable.__index MotionRectanglesResultsFrameCacheable)
(set MotionRectanglesResultsFrameCacheable.className "MotionRectanglesResultsFrameCacheable")
(set MotionRectanglesResultsFrameCacheable.javaClassName "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable")
(set MotionRectanglesResultsFrameCacheable.java_implements " CacheableInterface ")
(do
  (set MotionRectanglesResultsFrameCacheable.java_interfaces (fn []
      [CacheableInterface])))
(fn MotionRectanglesResultsFrameCacheable._init_fields [self]
  (if (= self.motionRectangles_pMotionRectanglesResultsFrameCacheable nil)
    (do
      (set self.motionRectangles_pMotionRectanglesResultsFrameCacheable nil)))
  (if (= self.frame_pMotionRectanglesResultsFrameCacheable nil)
    (do
      (set self.frame_pMotionRectanglesResultsFrameCacheable nil))))
(fn MotionRectanglesResultsFrameCacheable._jinit [self motionRectangles frame]
  (MotionRectanglesResultsFrameCacheable._init_fields self)
  (set self.frame_pMotionRectanglesResultsFrameCacheable frame)
  (self:setMotionRectangles motionRectangles)
  self)
(fn MotionRectanglesResultsFrameCacheable.new [...]
  (var self (setmetatable {} MotionRectanglesResultsFrameCacheable))
  (MotionRectanglesResultsFrameCacheable._jinit self ...)
  self)
(fn MotionRectanglesResultsFrameCacheable.getKey [self]
  self.frame_pMotionRectanglesResultsFrameCacheable)
(fn MotionRectanglesResultsFrameCacheable.getMotionRectangles [self]
  self.motionRectangles_pMotionRectanglesResultsFrameCacheable)
(fn MotionRectanglesResultsFrameCacheable.setMotionRectangles [self motionRectangles]
  (set self.motionRectangles_pMotionRectanglesResultsFrameCacheable motionRectangles))
(fn MotionRectanglesResultsFrameCacheable.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append " Frame: ")
  (stringBuffer:append ((. (require "allbinary_java") "to_string") (self:getKey)))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set MotionRectanglesResultsFrameCacheable.__tostring (fn [self]
      (self:toString))))
MotionRectanglesResultsFrameCacheable

