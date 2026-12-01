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
;; package org.allbinary.midlet
(var MidletExitProcessorFactory {})
(tset package.loaded "org.allbinary.midlet.MidletExitProcessorFactory" MidletExitProcessorFactory)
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
(var MIDlet (java_lazy "javax.microedition.midlet.MIDlet"))
(var AppletUtil (java_lazy "org.allbinary.AppletUtil"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var MidletExitProcessor (java_lazy "org.allbinary.midlet.MidletExitProcessor"))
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
(set MidletExitProcessorFactory.__index MidletExitProcessorFactory)
(set MidletExitProcessorFactory.className "MidletExitProcessorFactory")
(set MidletExitProcessorFactory.javaClassName "org.allbinary.midlet.MidletExitProcessorFactory")
(fn MidletExitProcessorFactory._jinit [self]
  self)
(fn MidletExitProcessorFactory.new []
  (MidletExitProcessorFactory._jinit (setmetatable {} MidletExitProcessorFactory)))
(fn MidletExitProcessorFactory.getInstance []
  MidletExitProcessorFactory.instance_f)
(fn MidletExitProcessorFactory.getExitInstance [self midlet]
  (if (or (AppletUtil.isAppletLoader midlet) (J2MEUtil.isJ2ME))
    (do
      (Processor.getInstance))
    (do
      (MidletExitProcessor.new midlet))))
(set MidletExitProcessorFactory.instance_f (MidletExitProcessorFactory.new))
MidletExitProcessorFactory

