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
;; package org.allbinary.android.input.api3
(var HideVirtualKeyboardRunnable {})
(tset package.loaded "org.allbinary.android.input.api3.HideVirtualKeyboardRunnable" HideVirtualKeyboardRunnable)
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
(var Activity (java_lazy "android.app.Activity"))
(var Context (java_lazy "android.content.Context"))
(var IBinder (java_lazy "android.os.IBinder"))
(var View (java_lazy "android.view.View"))
(var InputMethodManager (java_lazy "android.view.inputmethod.InputMethodManager"))
(var ViewCompositeInterface (java_lazy "org.allbinary.android.activity.ViewCompositeInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Runnable (require "java.lang.Runnable"))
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
(set HideVirtualKeyboardRunnable.__index HideVirtualKeyboardRunnable)
(set HideVirtualKeyboardRunnable.className "HideVirtualKeyboardRunnable")
(set HideVirtualKeyboardRunnable.javaClassName "org.allbinary.android.input.api3.HideVirtualKeyboardRunnable")
(set HideVirtualKeyboardRunnable.java_implements " Runnable ")
(do
  (set HideVirtualKeyboardRunnable.java_interfaces (fn []
      [Runnable])))
(fn HideVirtualKeyboardRunnable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.activity_pHideVirtualKeyboardRunnable nil)
    (do
      (set self.activity_pHideVirtualKeyboardRunnable nil))))
(fn HideVirtualKeyboardRunnable._jinit [self activity]
  (HideVirtualKeyboardRunnable._init_fields self)
  (set self.activity_pHideVirtualKeyboardRunnable activity)
  self)
(fn HideVirtualKeyboardRunnable.new [...]
  (var self (setmetatable {} HideVirtualKeyboardRunnable))
  (HideVirtualKeyboardRunnable._jinit self ...)
  self)
(fn HideVirtualKeyboardRunnable.run [self]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var inputMethodManager (self.activity_pHideVirtualKeyboardRunnable:getSystemService Context.INPUT_METHOD_SERVICE))
      (var viewCompositeInterface self.activity_pHideVirtualKeyboardRunnable)
      (if (rawequal viewCompositeInterface nil)
        (do
          (ForcedLogUtil.log "Activity Null" self)))
      (var view (viewCompositeInterface:getView))
      (if (rawequal (view:getWindowToken) nil)
        (do
          (self.logUtil:putF "Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window" self commonStrings.RUN)
          (do
            "__jreturn"))
        (do
          (var token (view:getWindowToken))
          (inputMethodManager:hideSoftInputFromWindow token 0)
          (values))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
HideVirtualKeyboardRunnable

