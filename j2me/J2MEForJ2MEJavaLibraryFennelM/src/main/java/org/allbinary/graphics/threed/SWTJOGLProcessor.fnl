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
;; package org.allbinary.graphics.threed
(var SWTJOGLProcessor {})
(tset package.loaded "org.allbinary.graphics.threed.SWTJOGLProcessor" SWTJOGLProcessor)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var MIDlet (java_lazy "javax.microedition.midlet.MIDlet"))
(var Runnable (require "java.lang.Runnable"))
(var RatioProcessor (java_lazy "org.allbinary.graphics.threed.RatioProcessor"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set SWTJOGLProcessor.__index SWTJOGLProcessor)
(set SWTJOGLProcessor.className "SWTJOGLProcessor")
(set SWTJOGLProcessor.javaClassName "org.allbinary.graphics.threed.SWTJOGLProcessor")
(set SWTJOGLProcessor.java_implements " Runnable ")
(do
  (set SWTJOGLProcessor.java_interfaces (fn []
      [Runnable])))
(fn SWTJOGLProcessor._jinit [self]
  self)
(fn SWTJOGLProcessor.new []
  (SWTJOGLProcessor._jinit (setmetatable {} SWTJOGLProcessor)))
(fn SWTJOGLProcessor.getInstance []
  SWTJOGLProcessor.instance_f)
(fn SWTJOGLProcessor.init [self display comp] nil)
(fn SWTJOGLProcessor.isHolderCreated [self]
  true)
(fn SWTJOGLProcessor.setRenderer [self renderer] nil)
(fn SWTJOGLProcessor.isJOGL [self]
  false)
(fn SWTJOGLProcessor.createSurface [self] nil)
(fn SWTJOGLProcessor.onSurfaceCreated [self] nil)
(fn SWTJOGLProcessor.onSurfaceChangedForEvent [self event] nil)
(fn SWTJOGLProcessor.onSurfaceChanged [self] nil)
(fn SWTJOGLProcessor.onSurfaceChangedWH [self width height] nil)
(fn SWTJOGLProcessor.addListener [self] nil)
(fn SWTJOGLProcessor.addListeners [self midlet] nil)
(fn SWTJOGLProcessor.run [self] nil)
(fn SWTJOGLProcessor.clear [self] nil)
(fn SWTJOGLProcessor.setCustom [self width height ratio]
  (var ratio ratio)
  (set ratio (+ ratio 0.0)))
(fn SWTJOGLProcessor.setRatioProcessor [self ratioProcessor] nil)
(fn SWTJOGLProcessor.isPortraitRatioProcessor [self]
  true)
(fn SWTJOGLProcessor.charWidth [self font ch]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn SWTJOGLProcessor.charsWidth [self font ch offset length_jf]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn SWTJOGLProcessor.stringWidth [self font str]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn SWTJOGLProcessor.substringWidth [self font str offset len]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set SWTJOGLProcessor.instance_f (SWTJOGLProcessor.new))
SWTJOGLProcessor

