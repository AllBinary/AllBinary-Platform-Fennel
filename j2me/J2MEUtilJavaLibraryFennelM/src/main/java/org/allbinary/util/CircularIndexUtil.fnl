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
;; package org.allbinary.util
(var CircularIndexUtil {})
(tset package.loaded "org.allbinary.util.CircularIndexUtil" CircularIndexUtil)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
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
(set CircularIndexUtil.__index CircularIndexUtil)
(set CircularIndexUtil.className "CircularIndexUtil")
(set CircularIndexUtil.javaClassName "org.allbinary.util.CircularIndexUtil")
(fn CircularIndexUtil._init_fields [self]
  (set self.index_pCircularIndexUtil 0)
  (set self.lastIndex_pCircularIndexUtil 0)
  (set self.size_f_pCircularIndexUtil 0))
(fn CircularIndexUtil._jinit [self index size]
  (CircularIndexUtil._init_fields self)
  (self:setSize size)
  (self:setIndex index)
  self)
(fn CircularIndexUtil.new [...]
  (var self (setmetatable {} CircularIndexUtil))
  (CircularIndexUtil._jinit self ...)
  self)
(fn CircularIndexUtil.next [self]
  (if (>= self.index_pCircularIndexUtil self.lastIndex_pCircularIndexUtil)
    (do
      (set self.index_pCircularIndexUtil 0))
    (do
      (set self.index_pCircularIndexUtil (- (band (+ (+ self.index_pCircularIndexUtil 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  self.index_pCircularIndexUtil)
(fn CircularIndexUtil.previous [self]
  (if (< self.index_pCircularIndexUtil 1)
    (do
      (set self.index_pCircularIndexUtil self.lastIndex_pCircularIndexUtil))
    (do
      (set self.index_pCircularIndexUtil (- (band (+ (- self.index_pCircularIndexUtil 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  self.index_pCircularIndexUtil)
(fn CircularIndexUtil.setIndex [self index]
  (if (> index self.lastIndex_pCircularIndexUtil)
    (do
      (values))
    (do
      (set self.index_pCircularIndexUtil index))))
(fn CircularIndexUtil.getIndex [self]
  self.index_pCircularIndexUtil)
(fn CircularIndexUtil.createInstance [max]
  (CircularIndexUtil.new 0 max))
(fn CircularIndexUtil.createInstanceAt [index max]
  (CircularIndexUtil.new index max))
(fn CircularIndexUtil.setSize [self size]
  (set self.size_f_pCircularIndexUtil size)
  (set self.lastIndex_pCircularIndexUtil (- (band (+ (- size 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.index_pCircularIndexUtil 0))
(fn CircularIndexUtil.getSize [self]
  self.size_f_pCircularIndexUtil)
(fn CircularIndexUtil.toString [self]
  ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "INDEX_LABEL")) "appendint" self.index_pCircularIndexUtil) "append" "lastIndex: ") "appendint" self.lastIndex_pCircularIndexUtil) "append" "size: ") "appendint" self.size_f_pCircularIndexUtil)))
(do
  (set CircularIndexUtil.__tostring (fn [self]
      (self:toString))))
(set CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL (CircularIndexUtil.new 0 0))
CircularIndexUtil

