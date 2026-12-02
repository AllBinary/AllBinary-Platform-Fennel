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
;; package org.allbinary.graphics.displayable
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MyCanvas {})
(tset package.loaded "org.allbinary.graphics.displayable.MyCanvas" MyCanvas)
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
(var Canvas (require "javax.microedition.lcdui.Canvas"))
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var NullCommandListener (java_lazy "javax.microedition.lcdui.NullCommandListener"))
(var MyCommandInterface (java_lazy "org.allbinary.graphics.displayable.command.MyCommandInterface"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var TouchJ2ME (java_lazy "org.allbinary.input.TouchJ2ME"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABStack (java_lazy "org.allbinary.util.ABStack"))
(var DisplayableInterface (require "org.allbinary.graphics.displayable.DisplayableInterface"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set MyCanvas.__index MyCanvas)
(set MyCanvas.className "MyCanvas")
(set MyCanvas.javaClassName "org.allbinary.graphics.displayable.MyCanvas")
(setmetatable MyCanvas {"__index" Canvas})
(set MyCanvas.java_implements " DisplayableInterface MyCommandInterface ")
(do
  (set MyCanvas.java_interfaces (fn []
      [DisplayableInterface MyCommandInterface])))
(fn MyCanvas._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.canvasStrings (CanvasStrings.getInstance))
  (set self.stringUtil (StringUtil.getInstance))
  (set self.displayInfo (DisplayInfoSingleton.getInstance))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.childNameList nil)
    (do
      (set self.childNameList nil)))
  (if (= self.commandStack nil)
    (do
      (set self.commandStack nil)))
  (set self.commandListener NullCommandListener.NULL_COMMAND_LISTENER)
  (if (= self.paused nil)
    (do
      (set self.paused false)))
  (set self.touchME (TouchJ2ME.new)))
(fn MyCanvas._jinit [self name childNameList]
  (java_super_init Canvas self)
  (MyCanvas._init_fields self)
  (self.logUtil:putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR)
  (self.displayInfo:update self self.canvasStrings.CONSTRUCTOR)
  (set self.name_f name)
  (set self.childNameList childNameList)
  (set self.commandStack (: (StdUtil.getInstance) "createStack"))
  self)
(fn MyCanvas.new [...]
  (var self (setmetatable {} MyCanvas))
  (MyCanvas._jinit self ...)
  self)
(fn MyCanvas.getWidth [self]
  ((java_super Canvas "getWidth" 0) self))
(java_overload MyCanvas "getWidth" 0)
(fn MyCanvas.getHeight [self]
  ((java_super Canvas "getHeight" 0) self))
(java_overload MyCanvas "getHeight" 0)
(fn MyCanvas.setFullScreenMode [self mode]
  ((java_super Canvas "setFullScreenMode" 1) self mode)
  (self.displayInfo:update self self.canvasStrings.SET_FULL_SCREEN_MODE)
  (values))
(do
  (java_overload MyCanvas "setFullScreenMode" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn MyCanvas.sizeChanged [self w h]
  (self.displayInfo:update self self.canvasStrings.SIZE_CHANGED)
  (values))
(do
  (java_overload MyCanvas "sizeChanged" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn MyCanvas.getCommandStack [self]
  self.commandStack)
(java_overload MyCanvas "getCommandStack" 0)
(fn MyCanvas.isCommand [self command]
  (self.commandStack:contains command))
(do
  (java_overload MyCanvas "isCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Command"))))))
(fn MyCanvas.addCommand [self command]
  (if (not (pick-values 1 (self.commandStack:contains command)))
    (do
      (self.commandStack:push command)
      ((java_super Canvas "addCommand" 1) self command))))
(do
  (java_overload MyCanvas "addCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Command"))))))
(fn MyCanvas.removeCommand [self command]
  (self.commandStack:removeElement command)
  ((java_super Canvas "removeCommand" 1) self command)
  (values))
(do
  (java_overload MyCanvas "removeCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Command"))))))
(fn MyCanvas.removeAllCommands [self]
  (var size (self.commandStack:size))
  (for [index 0 (- size 1)]
    ((java_super Canvas "removeCommand" 1) self (self.commandStack:pop))))
(java_overload MyCanvas "removeAllCommands" 0)
(fn MyCanvas.setCommandListener [self l]
  ((java_super Canvas "setCommandListener" 1) self l)
  (set self.commandListener l))
(do
  (java_overload MyCanvas "setCommandListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener"))))))
(fn MyCanvas.getCustomCommandListener [self]
  self.commandListener)
(java_overload MyCanvas "getCustomCommandListener" 0)
(fn MyCanvas.isPaused [self]
  self.paused)
(java_overload MyCanvas "isPaused" 0)
(fn MyCanvas.removePauseCommand [self]
  (self:removeCommand (. (MyCommandsFactory.getInstance) "PAUSE_COMMAND"))
  (values))
(java_overload MyCanvas "removePauseCommand" 0)
(fn MyCanvas.pause [self]
  (self.logUtil:putF self.commonStrings.START self self.canvasStrings.PAUSE)
  (self:removePauseCommand)
  (self:addCommand (. (MyCommandsFactory.getInstance) "RESUME_COMMAND"))
  (self:setPaused true)
  (values))
(java_overload MyCanvas "pause" 0)
(fn MyCanvas.unPause [self]
  (self.logUtil:putF self.commonStrings.START self self.canvasStrings.UN_PAUSE)
  (self:removeCommand (. (MyCommandsFactory.getInstance) "RESUME_COMMAND"))
  (self:addCommand (. (MyCommandsFactory.getInstance) "PAUSE_COMMAND"))
  (self:setPaused false)
  (values))
(java_overload MyCanvas "unPause" 0)
(fn MyCanvas.process [self]
  (self.displayInfo:process)
  (values))
(java_overload MyCanvas "process" 0)
(fn MyCanvas.paint [self graphics] nil)
(do
  (java_overload MyCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn MyCanvas.draw [self graphics] nil)
(do
  (java_overload MyCanvas "draw" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn MyCanvas.hasChild [self displayable]
  (self.childNameList:contains displayable.name_f))
(do
  (java_overload MyCanvas "hasChild" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyCanvas"))))))
(fn MyCanvas.destroy [self]
  (self.logUtil:putF "Destroyed MyCanvas" self "destroy")
  (values))
(java_overload MyCanvas "destroy" 0)
(fn MyCanvas.setPaused [self isPaused]
  (set self.paused isPaused))
(do
  (java_overload MyCanvas "setPaused" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn MyCanvas.keyPressedByDevice [self keyCode deviceId] nil)
(do
  (java_overload MyCanvas "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn MyCanvas.keyRepeatedByDevice [self keyCode deviceId] nil)
(do
  (java_overload MyCanvas "keyRepeatedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn MyCanvas.keyReleasedByDevice [self keyCode deviceId] nil)
(do
  (java_overload MyCanvas "keyReleasedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn MyCanvas.pointerDragged [self x y]
  (self.touchME:pointerDragged x y)
  (values))
(do
  (java_overload MyCanvas "pointerDragged" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn MyCanvas.pointerPressed [self x y]
  (self.touchME:pointerPressed x y)
  (values))
(do
  (java_overload MyCanvas "pointerPressed" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn MyCanvas.pointerReleased [self x y]
  (self.touchME:pointerReleased x y)
  (values))
(do
  (java_overload MyCanvas "pointerReleased" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn MyCanvas.nextSong [self nextSongSound leftVolume rightVolume] nil)
(do
  (java_overload MyCanvas "nextSong" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Sound"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
MyCanvas

