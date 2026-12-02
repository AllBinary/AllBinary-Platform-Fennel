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
;; package org.allbinary.game.displayable.canvas
(var CommandRunnable {})
(tset package.loaded "org.allbinary.game.displayable.canvas.CommandRunnable" CommandRunnable)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Runnable (require "java.lang.Runnable"))
(var CommandFormInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.CommandFormInputProcessor"))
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
(set CommandRunnable.__index CommandRunnable)
(set CommandRunnable.className "CommandRunnable")
(set CommandRunnable.javaClassName "org.allbinary.game.displayable.canvas.CommandRunnable")
(set CommandRunnable.java_implements " Runnable ")
(do
  (set CommandRunnable.java_interfaces (fn []
      [Runnable])))
(fn CommandRunnable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.commandFormInputProcessor nil)
    (do
      (set self.commandFormInputProcessor nil)))
  (if (= self.command nil)
    (do
      (set self.command nil))))
(fn CommandRunnable._jinit [self commandFormInputProcessor command]
  (CommandRunnable._init_fields self)
  (set self.commandFormInputProcessor commandFormInputProcessor)
  (set self.command command)
  self)
(fn CommandRunnable.new [...]
  (var self (setmetatable {} CommandRunnable))
  (CommandRunnable._jinit self ...)
  self)
(fn CommandRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (var canvas (self.commandFormInputProcessor:getCanvas))
      (var commandListener (canvas:getCustomCommandListener))
      (commandListener:commandAction self.command canvas)
      (self.logUtil:putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
CommandRunnable

