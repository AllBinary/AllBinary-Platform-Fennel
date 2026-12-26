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
;; package org.allbinary.input.motion.button
(var TouchButtonFactory {})
(tset package.loaded "org.allbinary.input.motion.button.TouchButtonFactory" TouchButtonFactory)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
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
(set TouchButtonFactory.__index TouchButtonFactory)
(set TouchButtonFactory.className "TouchButtonFactory")
(set TouchButtonFactory.javaClassName "org.allbinary.input.motion.button.TouchButtonFactory")
(fn TouchButtonFactory._init_fields [self]
  (set self.lockObject_pTouchButtonFactory (SynchObject.new))
  (set self.LIST_pTouchButtonFactory (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (set self.list_pTouchButtonFactory self.LIST_pTouchButtonFactory)
  (set self.savedList_pTouchButtonFactory self.LIST_pTouchButtonFactory)
  (set self.saved_pTouchButtonFactory false))
(fn TouchButtonFactory.getInstance []
  TouchButtonFactory.SINGLETON)
(fn TouchButtonFactory._jinit [self]
  (TouchButtonFactory._init_fields self)
  self)
(fn TouchButtonFactory.new [...]
  (var self (setmetatable {} TouchButtonFactory))
  (TouchButtonFactory._jinit self ...)
  self)
(fn TouchButtonFactory.defaultList [self]
  (set self.list_pTouchButtonFactory self.LIST_pTouchButtonFactory)
  (self:toggle false self.LIST_pTouchButtonFactory)
  (values))
(fn TouchButtonFactory.toggle [self save list_jf]
  (do
    (if (= self.lockObject_pTouchButtonFactory nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (rawequal list_jf (: (BasicArrayListUtil.getInstance) "getImmutableInstance")))
      (do
        (set self.savedList_pTouchButtonFactory list_jf)
        (if (not self.saved_pTouchButtonFactory)
          (do
            (set self.list_pTouchButtonFactory self.savedList_pTouchButtonFactory))))
      (do
        (if save
          (do
            (if (not self.saved_pTouchButtonFactory)
              (do
                (set self.saved_pTouchButtonFactory true)
                (set self.savedList_pTouchButtonFactory self.list_pTouchButtonFactory)
                (set self.list_pTouchButtonFactory self.LIST_pTouchButtonFactory))))
          (do
            (set self.list_pTouchButtonFactory self.savedList_pTouchButtonFactory)
            (set self.saved_pTouchButtonFactory false)))))))
(fn TouchButtonFactory.setList [self list_jf]
  (if (rawequal list_jf nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Null List") 0)))
  (set self.list_pTouchButtonFactory list_jf))
(fn TouchButtonFactory.getList [self]
  self.list_pTouchButtonFactory)
(set TouchButtonFactory.SINGLETON (TouchButtonFactory.new))
TouchButtonFactory

