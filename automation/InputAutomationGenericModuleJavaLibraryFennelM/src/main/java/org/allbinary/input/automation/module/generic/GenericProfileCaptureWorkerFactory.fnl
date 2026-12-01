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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GenericProfileCaptureWorkerFactory {})
(tset package.loaded "org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory" GenericProfileCaptureWorkerFactory)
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
  (var jf_ret_15 false)
  (var jf_pack_15 nil)
  (var vector (genericProfile:getGenericProfileDataWorkerTypeVector))
  (var size (vector:size))
  (for [index 0 (- size 1) &until jf_ret_15]
    (var genericProfileDataWorkerType (vector:get index))
    (if (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.SCREEN_CAPTURE)
      (do
        (set jf_ret_15 true) (set jf_pack_15 (table.pack (ScreenCaptureImagesWorker.new)))) (rawequal genericProfileDataWorkerType GenericProfileDataWorkerType.SAVED_CAPTURE)
      (do
        (set jf_ret_15 true) (set jf_pack_15 (table.pack (SavedCaptureImagesWorker.new genericProfileDataWorkerType))))))
  (if jf_ret_15 (if jf_pack_15 (table.unpack jf_pack_15 1 jf_pack_15.n))
    (do
    (error ((. (require "java.lang.Exception") "new") "No CaptureWorkerInterface specified in GenericProfile") 0)
    (values))))
GenericProfileCaptureWorkerFactory

