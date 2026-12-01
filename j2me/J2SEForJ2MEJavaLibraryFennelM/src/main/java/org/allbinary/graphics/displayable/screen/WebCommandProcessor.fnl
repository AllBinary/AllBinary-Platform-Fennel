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
;; package org.allbinary.graphics.displayable.screen
(var WebCommandProcessor {})
(tset package.loaded "org.allbinary.graphics.displayable.screen.WebCommandProcessor" WebCommandProcessor)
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
(var Desktop (java_lazy "java.awt.Desktop"))
(var URI (java_lazy "java.net.URI"))
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AboutCommandProcessor (java_lazy "org.allbinary.graphics.displayable.screen.AboutCommandProcessor"))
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
(set WebCommandProcessor.__index WebCommandProcessor)
(set WebCommandProcessor.className "WebCommandProcessor")
(set WebCommandProcessor.javaClassName "org.allbinary.graphics.displayable.screen.WebCommandProcessor")
(fn WebCommandProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.aboutCommandProcessor (AboutCommandProcessor.getInstance))
  (tset self "list" (BasicArrayListD.new)))
(fn WebCommandProcessor._jinit [self]
  (WebCommandProcessor._init_fields self)
  self)
(fn WebCommandProcessor.new []
  (WebCommandProcessor._jinit (setmetatable {} WebCommandProcessor)))
(fn WebCommandProcessor.getInstance []
  WebCommandProcessor.instance_f)
(fn WebCommandProcessor.process [self midletCommandListener command canvas]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (and (Desktop.isDesktopSupported) (: (Desktop.getDesktop) "isSupported" Desktop.Action.BROWSE))
        (do
          (: (Desktop.getDesktop) "browse" (URI.new (: (. self "list") "removeAt" 0))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.PROCESS e))))
(set WebCommandProcessor.instance_f (WebCommandProcessor.new))
WebCommandProcessor

