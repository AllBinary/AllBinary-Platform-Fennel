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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GameInputMappingCanvas {})
(tset package.loaded "org.allbinary.game.displayable.canvas.GameInputMappingCanvas" GameInputMappingCanvas)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var PlatformInputMappingFactory (java_lazy "org.allbinary.game.input.PlatformInputMappingFactory"))
(var InputMappingInterface (java_lazy "org.allbinary.game.input.mapping.InputMappingInterface"))
(var PersistentInputMapping (java_lazy "org.allbinary.game.input.mapping.PersistentInputMapping"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var ColorFillBasePaintable (java_lazy "org.allbinary.game.paint.ColorFillBasePaintable"))
(var ColorFillPaintableFactory (java_lazy "org.allbinary.game.paint.ColorFillPaintableFactory"))
(var HelpPaintable (java_lazy "org.allbinary.game.paint.help.HelpPaintable"))
(var InputMappingHelpPaintable (java_lazy "org.allbinary.game.paint.help.InputMappingHelpPaintable"))
(var ProcessPaintable (java_lazy "org.allbinary.graphics.paint.ProcessPaintable"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var GameCommandCanvas (require "org.allbinary.game.displayable.canvas.GameCommandCanvas"))
(var GameInputMappingInstructionsCanvas (java_lazy "org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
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
(set GameInputMappingCanvas.__index GameInputMappingCanvas)
(set GameInputMappingCanvas.className "GameInputMappingCanvas")
(set GameInputMappingCanvas.javaClassName "org.allbinary.game.displayable.canvas.GameInputMappingCanvas")
(setmetatable GameInputMappingCanvas {"__index" GameCommandCanvas})
(set GameInputMappingCanvas.java_implements " InputMappingInterface ")
(do
  (set GameInputMappingCanvas.java_interfaces (fn []
      [InputMappingInterface])))
(fn GameInputMappingCanvas._init_fields [self]
  (if (= self.paintable nil)
    (do
      (set self.paintable nil)))
  (if (= self.helpPaintable nil)
    (do
      (set self.helpPaintable nil)))
  (if (= self.colorFillPaintable nil)
    (do
      (set self.colorFillPaintable nil)))
  (if (= self.inputMapping nil)
    (do
      (set self.inputMapping nil)))
  (set self.NONE (. (GameKeyFactory.getInstance) "NONE"))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (set self.selectedGameKey self.NONE)
  (set self.selectedInput self.NONE)
  (set self.inputFactory (InputFactory.getInstance)))
(fn GameInputMappingCanvas._jinit [self abeClientInformation commandListener allBinaryGameLayerManager helpPaintable]
  (java_super_init GameCommandCanvas self commandListener GameInputMappingCanvas.NAME (allBinaryGameLayerManager:getBackgroundBasicColor) (allBinaryGameLayerManager:getForegroundBasicColor))
  (GameInputMappingCanvas._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (if (rawequal helpPaintable nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Help Paintable Exception") 0)))
  (set self.abeClientInformation abeClientInformation)
  (set self.helpPaintable helpPaintable)
  (set self.inputMapping (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance"))
  (set self.paintable (ProcessPaintable.new))
  (set self.colorFillPaintable (: (ColorFillPaintableFactory.getInstance) "getInstance" (allBinaryGameLayerManager:getBackgroundBasicColor) false))
  self)
(fn GameInputMappingCanvas.new [...]
  (var self (setmetatable {} GameInputMappingCanvas))
  (GameInputMappingCanvas._jinit self ...)
  self)
(fn GameInputMappingCanvas.close [self]
  ((java_super GameCommandCanvas "close" 0) self)
  (self.paintable:process)
  (set self.selectedGameKey self.NONE)
  (set self.selectedInput self.NONE)
  (self:update)
  (values))
(java_overload GameInputMappingCanvas "close" 0)
(fn GameInputMappingCanvas.initCommands [self cmdListener]
  (self:removeAllCommands)
  (self:addCommand (. (GameCommandsFactory.getInstance) "CLOSE_AND_SHOW_GAME_CANVAS"))
  (self:addCommand GameInputMappingCanvas.DEFAULT)
  (self:addCommand GameInputMappingInstructionsCanvas.DISPLAY)
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload GameInputMappingCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener"))))))
(fn GameInputMappingCanvas.keyPressed [self keyCode]
  (self:keyPressedByDevice keyCode 0)
  (values))
(do
  (java_overload GameInputMappingCanvas "keyPressed" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn GameInputMappingCanvas.keyReleased [self keyCode]
  (self:keyReleasedByDevice keyCode 0)
  (values))
(do
  (java_overload GameInputMappingCanvas "keyReleased" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn GameInputMappingCanvas.keyRepeated [self keyCode]
  (self:keyRepeatedByDevice keyCode 0)
  (values))
(do
  (java_overload GameInputMappingCanvas "keyRepeated" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn GameInputMappingCanvas.keyPressedByDevice [self keyCode deviceId]
  (self:addGameKey keyCode false)
  ((java_super GameCommandCanvas "keyPressedByDevice" 2) self keyCode 0)
  (values))
(do
  (java_overload GameInputMappingCanvas "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn GameInputMappingCanvas.addGameKey [self keyCode repeated]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Raw Device Key Code: ") "append" (string.format "%x" keyCode))) self self.gameInputStrings.ADD_KEY_EVENT)
      (var gameKey (self.inputToGameKeyMapping:getInstanceForCanvas self keyCode))
      (var input (self.inputFactory:getInstanceById keyCode))
      (self:processInputMapping gameKey input)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Key Event Error" self self.gameInputStrings.ADD_KEY_EVENT e))))
(do
  (java_overload GameInputMappingCanvas "addGameKey" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "boolean")))))
(fn GameInputMappingCanvas.processInputMapping [self gameKey input]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Start Passed GameKey: ")
  (stringBuffer:append (self.stringUtil:toString gameKey))
  (stringBuffer:append " Input: ")
  (stringBuffer:append (self.stringUtil:toString input))
  (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.PROCESS)
  (if (not (rawequal self.selectedGameKey self.NONE))
    (do
      (self:gameActionCrud gameKey input))
    (do
      (self:setSelectedAction gameKey))))
(do
  (java_overload GameInputMappingCanvas "processInputMapping" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GameKey"))) (or (= java_a2 nil) (java_is java_a2 "Input"))))))
(fn GameInputMappingCanvas.setSelectedAction [self gameKey]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Selected GameKey: ") "append" (self.stringUtil:toString gameKey))) self "setSelectedAction")
  (set self.selectedGameKey gameKey)
  (set self.selectedInput self.NONE)
  (self.helpPaintable:update self.selectedGameKey self.selectedInput)
  (self.repaintBehavior:onChangeRepaint self)
  (values))
(do
  (java_overload GameInputMappingCanvas "setSelectedAction" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameKey"))))))
(fn GameInputMappingCanvas.gameActionCrud [self gameKey input]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Start GameKey: ")
  (stringBuffer:append (self.stringUtil:toString self.selectedGameKey))
  (stringBuffer:append " Input: ")
  (stringBuffer:append (self.stringUtil:toString self.selectedInput))
  (self.logUtil:putF (tostring stringBuffer) self "gameActionCrud")
  (if (rawequal self.selectedInput self.NONE)
    (do
      (var list_jf (: (self.inputMapping:getInputMapping) "getMappedInput" self.selectedGameKey))
      (var isInputAlreadyMappedToSelectedAction (list_jf:contains input))
      (if isInputAlreadyMappedToSelectedAction
        (do
          (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Already Mapped Input: ") "append" (self.stringUtil:toString input))) self "gameActionCrud")
          (set self.selectedInput input)
          (self.helpPaintable:update self.selectedGameKey self.selectedInput)
          (self.repaintBehavior:onChangeRepaint self))
        (do
          (self:addNewMapping gameKey input)))) (self.inputMapping:isDelete input)
    (do
      (self:deleteCurrentMapping))
    (do
      (self:setSelectedAction gameKey))))
(do
  (java_overload GameInputMappingCanvas "gameActionCrud" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GameKey"))) (or (= java_a2 nil) (java_is java_a2 "Input"))))))
(fn GameInputMappingCanvas.addNewMapping [self gameKey input]
  (var METHOD_NAME "addNewMapping")
  (self.logUtil:putF self.commonStrings.START self METHOD_NAME)
  (var isInputAlreadyMapped (: (self.inputMapping:getInputMapping) "isMapped" input))
  (if (and (not isInputAlreadyMapped) (not (pick-values 1 (self.inputMapping:isSystemInput input))))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Add Key Mapping : GameKey: ")
      (stringBuffer:append (self.stringUtil:toString self.selectedGameKey))
      (stringBuffer:append " Input: ")
      (stringBuffer:append (self.stringUtil:toString self.selectedInput))
      (self.logUtil:putF (tostring stringBuffer) self METHOD_NAME)
      (: (self.inputMapping:getInputMapping) "add" self.selectedGameKey input)
      (set self.selectedInput input)
      (self:update))
    (do
      (self.logUtil:putF "Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to" self METHOD_NAME)
      (self:setSelectedAction gameKey))))
(do
  (java_overload GameInputMappingCanvas "addNewMapping" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GameKey"))) (or (= java_a2 nil) (java_is java_a2 "Input"))))))
(fn GameInputMappingCanvas.deleteCurrentMapping [self]
  (var METHOD_NAME "deleteCurrentMapping")
  (var list_jf (: (self.inputMapping:getInputMapping) "getMappedInput" self.selectedGameKey))
  (if (> (list_jf:size) 1)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Start GameKey: ")
      (stringBuffer:append "Remove Key Mapping: GameKey: ")
      (stringBuffer:append (self.stringUtil:toString self.selectedGameKey))
      (stringBuffer:append " Input: ")
      (stringBuffer:append (self.stringUtil:toString self.selectedInput))
      (self.logUtil:putF (tostring stringBuffer) self METHOD_NAME)
      (: (self.inputMapping:getInputMapping) "remove" self.selectedGameKey self.selectedInput)
      (set self.selectedInput self.NONE)
      (self:update))
    (do
      (self.logUtil:putF "Can't Remove Last Key Mapping" self METHOD_NAME))))
(java_overload GameInputMappingCanvas "deleteCurrentMapping" 0)
(fn GameInputMappingCanvas.setDefault [self]
  (self.inputMapping:setDefault self.abeClientInformation)
  (self.helpPaintable:update self.NONE self.NONE)
  (self.repaintBehavior:onChangeRepaint self)
  (values))
(java_overload GameInputMappingCanvas "setDefault" 0)
(fn GameInputMappingCanvas.update [self]
  (self.inputMapping:update self.abeClientInformation)
  (self.helpPaintable:update self.selectedGameKey self.selectedInput)
  (self.repaintBehavior:onChangeRepaint self)
  (values))
(java_overload GameInputMappingCanvas "update" 0)
(fn GameInputMappingCanvas.paint [self graphics]
  (self.colorFillPaintable:paint graphics)
  (self.helpPaintable:paint graphics)
  (self.paintable:paint graphics)
  ((java_super GameCommandCanvas "paint" 1) self graphics)
  (values))
(do
  (java_overload GameInputMappingCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(set GameInputMappingCanvas.NAME "GameInputMappingCanvas")
(set GameInputMappingCanvas.DISPLAY (Command.new "Controls" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 2))
(set GameInputMappingCanvas.DEFAULT (Command.new "Default" (. (StringUtil.getInstance) "EMPTY_STRING") Command.SCREEN 2))
GameInputMappingCanvas

