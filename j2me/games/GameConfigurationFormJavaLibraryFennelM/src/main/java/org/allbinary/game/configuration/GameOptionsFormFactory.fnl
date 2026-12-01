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
;; package org.allbinary.game.configuration
(var GameOptionsFormFactory {})
(tset package.loaded "org.allbinary.game.configuration.GameOptionsFormFactory" GameOptionsFormFactory)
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
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var CommandForm (java_lazy "org.allbinary.graphics.displayable.screen.CommandForm"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameOptionsForm (java_lazy "org.allbinary.game.configuration.GameOptionsForm"))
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
(set GameOptionsFormFactory.__index GameOptionsFormFactory)
(set GameOptionsFormFactory.className "GameOptionsFormFactory")
(set GameOptionsFormFactory.javaClassName "org.allbinary.game.configuration.GameOptionsFormFactory")
(fn GameOptionsFormFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn GameOptionsFormFactory._jinit [self]
  (GameOptionsFormFactory._init_fields self)
  self)
(fn GameOptionsFormFactory.new [...]
  (var self (setmetatable {} GameOptionsFormFactory))
  (GameOptionsFormFactory._jinit self ...)
  self)
(fn GameOptionsFormFactory.getInstance []
  GameOptionsFormFactory.instance_f)
(fn GameOptionsFormFactory.init [self commandListener title backgrounBasicColor foregroundBasicColor]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (GameOptionsForm.new commandListener title backgrounBasicColor foregroundBasicColor))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.INIT e)
      (CommandForm.getNullCommandForm))
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set GameOptionsFormFactory.instance_f (GameOptionsFormFactory.new))
GameOptionsFormFactory

