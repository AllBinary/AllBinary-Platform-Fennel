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
;; package org.allbinary.graphics.displayable.screen
(var ScreenRepaintProcessorFactory {})
(tset package.loaded "org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory" ScreenRepaintProcessorFactory)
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
(var Displayable (java_lazy "javax.microedition.lcdui.Displayable"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var ScreenRepaintProcessor (java_lazy "org.allbinary.graphics.displayable.screen.ScreenRepaintProcessor"))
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
(set ScreenRepaintProcessorFactory.__index ScreenRepaintProcessorFactory)
(set ScreenRepaintProcessorFactory.className "ScreenRepaintProcessorFactory")
(set ScreenRepaintProcessorFactory.javaClassName "org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory")
(fn ScreenRepaintProcessorFactory.getInstance []
  ScreenRepaintProcessorFactory.instance_f)
(fn ScreenRepaintProcessorFactory._jinit [self]
  self)
(fn ScreenRepaintProcessorFactory.new [...]
  (var self (setmetatable {} ScreenRepaintProcessorFactory))
  (ScreenRepaintProcessorFactory._jinit self ...)
  self)
(fn ScreenRepaintProcessorFactory.create [self displayable]
  (if (not (pick-values 1 (J2MEUtil.isJ2ME)))
    (do
      (ScreenRepaintProcessor.new displayable))
    (do
      (Processor.getInstance))))
(set ScreenRepaintProcessorFactory.instance_f (ScreenRepaintProcessorFactory.new))
ScreenRepaintProcessorFactory

