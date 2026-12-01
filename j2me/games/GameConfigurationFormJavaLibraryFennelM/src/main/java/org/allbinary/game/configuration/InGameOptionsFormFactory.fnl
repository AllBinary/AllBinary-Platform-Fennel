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
(var InGameOptionsFormFactory {})
(tset package.loaded "org.allbinary.game.configuration.InGameOptionsFormFactory" InGameOptionsFormFactory)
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
(var Init (java_lazy "org.allbinary.init.Init"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var InGameOptionsForm (java_lazy "org.allbinary.game.configuration.InGameOptionsForm"))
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
(set InGameOptionsFormFactory.__index InGameOptionsFormFactory)
(set InGameOptionsFormFactory.className "InGameOptionsFormFactory")
(set InGameOptionsFormFactory.javaClassName "org.allbinary.game.configuration.InGameOptionsFormFactory")
(fn InGameOptionsFormFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.SINGLETON (CommandForm.getNullCommandForm)))
(fn InGameOptionsFormFactory._jinit [self]
  (InGameOptionsFormFactory._init_fields self)
  self)
(fn InGameOptionsFormFactory.new []
  (InGameOptionsFormFactory._jinit (setmetatable {} InGameOptionsFormFactory)))
(fn InGameOptionsFormFactory.getInstance []
  (if (rawequal InGameOptionsFormFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set InGameOptionsFormFactory.instance_f (InGameOptionsFormFactory.new))))
  InGameOptionsFormFactory.instance_f)
(fn InGameOptionsFormFactory.init [self commandListener initInterface title backgrounBasicColor foregroundBasicColor]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal self.SINGLETON (CommandForm.getNullCommandForm))
        (do
          (initInterface:init)
          (set self.SINGLETON (InGameOptionsForm.new commandListener title backgrounBasicColor foregroundBasicColor)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.INIT e))))
(fn InGameOptionsFormFactory.get [self]
  self.SINGLETON)
(set InGameOptionsFormFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
InGameOptionsFormFactory

