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
;; package org.allbinary.input.media.image
(var InputImageIOInterfaceFactory {})
(tset package.loaded "org.allbinary.input.media.image.InputImageIOInterfaceFactory" InputImageIOInterfaceFactory)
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
(var CapturedImageInputOutput (java_lazy "org.allbinary.input.media.image.capture.CapturedImageInputOutput"))
(var ComparisonImageInputOutput (java_lazy "org.allbinary.media.image.comparison.ComparisonImageInputOutput"))
(var MotionRectanglesImageInputOutput (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput"))
(var ImageIOInterface (java_lazy "org.allbinary.media.image.io.ImageIOInterface"))
(var InputImageType (java_lazy "org.allbinary.input.media.image.InputImageType"))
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
(set InputImageIOInterfaceFactory.__index InputImageIOInterfaceFactory)
(set InputImageIOInterfaceFactory.className "InputImageIOInterfaceFactory")
(set InputImageIOInterfaceFactory.javaClassName "org.allbinary.input.media.image.InputImageIOInterfaceFactory")
(fn InputImageIOInterfaceFactory._jinit [self]
  self)
(fn InputImageIOInterfaceFactory.new [...]
  (var self (setmetatable {} InputImageIOInterfaceFactory))
  (InputImageIOInterfaceFactory._jinit self ...)
  self)
(fn InputImageIOInterfaceFactory.getInstance [imageType]
  (if (rawequal imageType InputImageType.CAPTURE)
    (do
      (CapturedImageInputOutput.new)) (rawequal imageType InputImageType.COMPARISON)
    (do
      (ComparisonImageInputOutput.new)) (rawequal imageType InputImageType.MOTION)
    (do
      (MotionRectanglesImageInputOutput.new))
    (do
      (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "No ImageIOInterface for: ") ((. (require "allbinary_java") "to_string") (tostring imageType)))) 0)
      (values))))
InputImageIOInterfaceFactory

