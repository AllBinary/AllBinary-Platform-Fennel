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
;; package org.allbinary.game.commands
(var GameCommandsFactory {})
(tset package.loaded "org.allbinary.game.commands.GameCommandsFactory" GameCommandsFactory)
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
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set GameCommandsFactory.__index GameCommandsFactory)
(set GameCommandsFactory.className "GameCommandsFactory")
(set GameCommandsFactory.javaClassName "org.allbinary.game.commands.GameCommandsFactory")
(fn GameCommandsFactory._init_fields [self]
  (set self.TOGGLE_FULLSCREEN (Command.new "Toggle FullScreen" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.TOGGLE_KEYBOARD (Command.new "Keyboard" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.SET_MENU_DISPLAYABLE (Command.new "Set Menu Displayable" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.APPLICATION_UPDATE (Command.new (. (CommonStrings.getInstance) "UPDATE") (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.DISPLAY_ABOUT (Command.new (. (CanvasStrings.getInstance) "ABOUT") (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 2))
  (set self.OPEN_WEB_URL (Command.new "Open Web URL" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 2))
  (set self.CLOSE_OPTIONS (Command.new "Back" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.DISPLAY_OPTIONS (Command.new (. (CanvasStrings.getInstance) "OPTIONS") (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 2))
  (set self.START_TRACE (Command.new "Start Trace" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.STOP_TRACE (Command.new "Stop Trace" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.DEFAULT_OPTIONS (Command.new "Default" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.SHOW_GAME_CANVAS (Command.new "Back to Game" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.CLOSE_AND_SHOW_GAME_CANVAS (Command.new "Back" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.QUIT_COMMAND (Command.new "Quit" (. (StringUtil.getInstance) "EMPTY_STRING") Command.STOP 1))
  (set self.RESTART_COMMAND (Command.new "Restart" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 0))
  (set self.DISPLAY_SAVE_FORM (Command.new "Save To" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 3))
  (set self.SAVE (Command.new "Save" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 3))
  (set self.DISPLAY_LOAD_FORM (Command.new "Load" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 3))
  (set self.LOAD_FILE (Command.new "Load File" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 3))
  (set self.DELETE_FILE (Command.new "Delete File" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.EXIT_COMMAND (Command.new "Exit" (. (StringUtil.getInstance) "EMPTY_STRING") Command.EXIT 2))
  (set self.EXIT_WITHOUT_PROGRESS_COMMAND (Command.new "Exit Without Progress" (. (StringUtil.getInstance) "EMPTY_STRING") Command.EXIT 2))
  (set self.START_COMMAND (Command.new (. (CommonStrings.getInstance) "START") (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.CONTINUE_COMMAND (Command.new "Continue" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.SELECT_COMMAND (Command.new "Select" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.FEATURE_UPDATE (Command.new "Feature Update" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1))
  (set self.BUY_COMMAND (Command.new "BUY" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 1)))
(fn GameCommandsFactory.getInstance []
  (if (rawequal GameCommandsFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set GameCommandsFactory.instance_f (GameCommandsFactory.new))))
  GameCommandsFactory.instance_f)
(fn GameCommandsFactory._jinit [self]
  (GameCommandsFactory._init_fields self)
  self)
(fn GameCommandsFactory.new [...]
  (var self (setmetatable {} GameCommandsFactory))
  (GameCommandsFactory._jinit self ...)
  self)
(set GameCommandsFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
GameCommandsFactory

