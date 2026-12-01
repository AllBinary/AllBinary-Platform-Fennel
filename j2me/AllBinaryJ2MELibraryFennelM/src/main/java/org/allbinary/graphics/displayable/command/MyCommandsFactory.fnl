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
;; package org.allbinary.graphics.displayable.command
(var MyCommandsFactory {})
(tset package.loaded "org.allbinary.graphics.displayable.command.MyCommandsFactory" MyCommandsFactory)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set MyCommandsFactory.__index MyCommandsFactory)
(set MyCommandsFactory.className "MyCommandsFactory")
(set MyCommandsFactory.javaClassName "org.allbinary.graphics.displayable.command.MyCommandsFactory")
(fn MyCommandsFactory._init_fields [self]
  (set self.NO_COMMAND (Command.new (. (StringUtil.getInstance) "EMPTY_STRING") (. (StringUtil.getInstance) "EMPTY_STRING") (- 1) (- 1)))
  (set self.GAUGE_CHANGE (Command.new "GAUGE_CHANGE" (. (StringUtil.getInstance) "EMPTY_STRING") Command.ITEM 1))
  (set self.SET_DISPLAYABLE (Command.new "Display" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 2))
  (set self.PAUSE_COMMAND (Command.new "Pause" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 0))
  (set self.RESUME_COMMAND (Command.new "Resume" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 0)))
(fn MyCommandsFactory.getInstance []
  MyCommandsFactory.instance_f)
(fn MyCommandsFactory._jinit [self]
  (MyCommandsFactory._init_fields self)
  self)
(fn MyCommandsFactory.new [...]
  (var self (setmetatable {} MyCommandsFactory))
  (MyCommandsFactory._jinit self ...)
  self)
(set MyCommandsFactory.instance_f (MyCommandsFactory.new))
MyCommandsFactory

