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
;; package org.allbinary.input.automation.module.generic
(var GenericProfileCaptureWorkerFactory {})
(tset package.loaded "org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory" GenericProfileCaptureWorkerFactory)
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
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GenericProfile (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile"))
(var GenericProfileDataWorkerType (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType"))
(var SavedCaptureGenericProfileDataWorkerType (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType"))
(var CaptureWorkerInterface (java_lazy "org.allbinary.input.media.image.capture.CaptureWorkerInterface"))
(var ScreenCaptureImagesWorker (java_lazy "org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker"))
(var SavedCaptureImagesWorker (java_lazy "org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker"))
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
(set GenericProfileCaptureWorkerFactory.__index GenericProfileCaptureWorkerFactory)
(set GenericProfileCaptureWorkerFactory.className "GenericProfileCaptureWorkerFactory")
(set GenericProfileCaptureWorkerFactory.javaClassName "org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory")
(fn GenericProfileCaptureWorkerFactory._jinit [self]
  self)
(fn GenericProfileCaptureWorkerFactory.new [...]
  (var self (setmetatable {} GenericProfileCaptureWorkerFactory))
  (GenericProfileCaptureWorkerFactory._jinit self ...)
  self)
(fn GenericProfileCaptureWorkerFactory.getInstance [genericProfile]
  (var jf_ret_22 false)
  (var jf_pack_22 nil)
  (var vector (genericProfile:getGenericProfileDataWorkerTypeVector))
  (var size (vector:size))
  (for [index 0 (- size 1) &until jf_ret_22]
    (var genericProfileDataWorkerType (vector:get index))
    (if (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.SCREEN_CAPTURE)
      (do
        (set jf_ret_22 true) (set jf_pack_22 (table.pack (ScreenCaptureImagesWorker.new)))) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.SAVED_CAPTURE)
      (do
        (set jf_ret_22 true) (set jf_pack_22 (table.pack (SavedCaptureImagesWorker.new genericProfileDataWorkerType))))))
  (if jf_ret_22 (if jf_pack_22 (table.unpack jf_pack_22 1 jf_pack_22.n))
    (do
    (error ((. (require "java.lang.Exception") "new") "No CaptureWorkerInterface specified in GenericProfile") 0)
    (values))))
GenericProfileCaptureWorkerFactory

