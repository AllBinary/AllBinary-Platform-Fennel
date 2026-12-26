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
(var TouchScreenFactory {})
(tset package.loaded "org.allbinary.input.motion.button.TouchScreenFactory" TouchScreenFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TouchScreenType (java_lazy "org.allbinary.input.motion.button.TouchScreenType"))
(var TouchScreenTypesFactory (java_lazy "org.allbinary.input.motion.button.TouchScreenTypesFactory"))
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
(set TouchScreenFactory.__index TouchScreenFactory)
(set TouchScreenFactory.className "TouchScreenFactory")
(set TouchScreenFactory.javaClassName "org.allbinary.input.motion.button.TouchScreenFactory")
(fn TouchScreenFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.touch_pTouchScreenFactory nil)
    (do
      (set self.touch_pTouchScreenFactory false)))
  (if (= self.multiTouch_pTouchScreenFactory nil)
    (do
      (set self.multiTouch_pTouchScreenFactory false)))
  (if (= self.multiTouchDistinct_pTouchScreenFactory nil)
    (do
      (set self.multiTouchDistinct_pTouchScreenFactory false)))
  (set self.touchScreenType_pTouchScreenFactory (. (TouchScreenTypesFactory.getInstance) "NOTOUCH")))
(fn TouchScreenFactory._jinit [self]
  (TouchScreenFactory._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:setTouch true)
      (self:setMultiTouch false)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION TouchScreenFactory.SINGLETON commonStrings.GET_INSTANCE e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn TouchScreenFactory.new [...]
  (var self (setmetatable {} TouchScreenFactory))
  (TouchScreenFactory._jinit self ...)
  self)
(fn TouchScreenFactory.getInstance []
  TouchScreenFactory.SINGLETON)
(fn TouchScreenFactory.setMultiTouch [self multiTouch]
  (set self.multiTouch_pTouchScreenFactory multiTouch))
(fn TouchScreenFactory.isMultiTouch [self]
  self.multiTouch_pTouchScreenFactory)
(fn TouchScreenFactory.setTouch [self touch]
  (set self.touch_pTouchScreenFactory touch))
(fn TouchScreenFactory.isTouch [self]
  self.touch_pTouchScreenFactory)
(fn TouchScreenFactory.setMultiTouchDistinct [self multiTouchDistinct]
  (set self.multiTouchDistinct_pTouchScreenFactory multiTouchDistinct))
(fn TouchScreenFactory.isMultiTouchDistinct [self]
  self.multiTouchDistinct_pTouchScreenFactory)
(fn TouchScreenFactory.setTouchScreenType [self touchScreenType]
  (set self.touchScreenType_pTouchScreenFactory touchScreenType))
(fn TouchScreenFactory.getTouchScreenType [self]
  self.touchScreenType_pTouchScreenFactory)
(fn TouchScreenFactory.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "TouchScreen: ")
  (stringBuffer:appendboolean (self:isTouch))
  (stringBuffer:append " MultiTouch: ")
  (stringBuffer:appendboolean (self:isMultiTouch))
  (stringBuffer:append " Distinct MultiTouch: ")
  (stringBuffer:appendboolean (self:isMultiTouchDistinct))
  (stringBuffer:append " TouchScreenType: ")
  (stringBuffer:append (: (StringUtil.getInstance) "toString" (self:getTouchScreenType)))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set TouchScreenFactory.__tostring (fn [self]
      (self:toString))))
(set TouchScreenFactory.SINGLETON (TouchScreenFactory.new))
TouchScreenFactory

