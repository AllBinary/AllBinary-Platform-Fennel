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
;; package org.allbinary.image.opengles
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OpenGLESImageExclusionUtil {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESImageExclusionUtil" OpenGLESImageExclusionUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set OpenGLESImageExclusionUtil.__index OpenGLESImageExclusionUtil)
(set OpenGLESImageExclusionUtil.className "OpenGLESImageExclusionUtil")
(set OpenGLESImageExclusionUtil.javaClassName "org.allbinary.image.opengles.OpenGLESImageExclusionUtil")
(fn OpenGLESImageExclusionUtil._init_fields [self]
  (set self.EXCLUSION_pOpenGLESImageExclusionUtil "font")
  (tset self "list" (BasicArrayListD.new)))
(fn OpenGLESImageExclusionUtil.getInstance []
  OpenGLESImageExclusionUtil.instance_f)
(fn OpenGLESImageExclusionUtil._jinit [self]
  (OpenGLESImageExclusionUtil._init_fields self)
  self)
(fn OpenGLESImageExclusionUtil.new [...]
  (var self (setmetatable {} OpenGLESImageExclusionUtil))
  (OpenGLESImageExclusionUtil._jinit self ...)
  self)
(fn OpenGLESImageExclusionUtil.isCustomScaling [self image]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var imageName (image:getName))
  (var isNormalScaling (or (rawequal (: (. self "list") "size") 0) (= (string.sub imageName 1 (length self.EXCLUSION_pOpenGLESImageExclusionUtil)) self.EXCLUSION_pOpenGLESImageExclusionUtil)))
  (if isNormalScaling
    (do
      (set jf_ret_19 true) (set jf_val_19 false))
    (do
      (var size (: (. self "list") "size"))
      (var name nil)
      (for [index 0 (- size 1)]
        (set name (: (. self "list") "get" index))
        (if (= (string.sub imageName 1 (length name)) name)
          (do
            (set isNormalScaling true))))))
  (if jf_ret_19 jf_val_19
    (do
    (if isNormalScaling
      (do
        false)
      (do
        true)))))
(set OpenGLESImageExclusionUtil.instance_f (OpenGLESImageExclusionUtil.new))
OpenGLESImageExclusionUtil

