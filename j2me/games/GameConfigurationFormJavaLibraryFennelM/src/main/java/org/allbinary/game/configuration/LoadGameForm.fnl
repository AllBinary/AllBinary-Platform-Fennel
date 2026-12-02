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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var LoadGameForm {})
(tset package.loaded "org.allbinary.game.configuration.LoadGameForm" LoadGameForm)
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
(var Choice (java_lazy "javax.microedition.lcdui.Choice"))
(var ChoiceGroup (java_lazy "javax.microedition.lcdui.ChoiceGroup"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var StringItem (java_lazy "javax.microedition.lcdui.StringItem"))
(var MIDPUtil (java_lazy "org.allbinary.MIDPUtil"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var GamePersistanceSingleton (java_lazy "org.allbinary.game.configuration.persistance.GamePersistanceSingleton"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var CommandForm (require "org.allbinary.graphics.displayable.screen.CommandForm"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set LoadGameForm.__index LoadGameForm)
(set LoadGameForm.className "LoadGameForm")
(set LoadGameForm.javaClassName "org.allbinary.game.configuration.LoadGameForm")
(setmetatable LoadGameForm {"__index" CommandForm})
(fn LoadGameForm._init_fields [self]
  (set self.meUtil (MIDPUtil.getInstance))
  (if (= self.areChoices nil)
    (do
      (set self.areChoices false))))
(fn LoadGameForm._jinit [self commandListener title backgrounBasicColor foregroundBasicColor]
  (java_super_init CommandForm self commandListener title backgrounBasicColor foregroundBasicColor)
  (LoadGameForm._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:update)
  (self:initCommands commandListener)
  self)
(fn LoadGameForm.new [...]
  (var self (setmetatable {} LoadGameForm))
  (LoadGameForm._jinit self ...)
  self)
(fn LoadGameForm.initCommands [self cmdListener]
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (self:removeAllCommands)
  (self:addCommand gameCommandsFactory.LOAD_FILE)
  (self:addCommand gameCommandsFactory.DELETE_FILE)
  (self:addCommand gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload LoadGameForm "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener"))))))
(fn LoadGameForm.update [self]
  (var list_jf (: (GamePersistanceSingleton.getInstance) "getIds"))
  (self:deleteAll)
  (if (> (list_jf:size) 0)
    (do
      (self:add list_jf "Select A Saved Game" Choice.EXCLUSIVE)
      (set self.areChoices true))
    (do
      (self.meUtil:appendItem self (StringItem.new "No Saved Games" (. (StringUtil.getInstance) "EMPTY_STRING") Item.PLAIN))
      (set self.areChoices false)))
  ((java_super CommandForm "update" 0) self)
  (values))
(java_overload LoadGameForm "update" 0)
(fn LoadGameForm.add [self list_jf name option]
  (var choiceGroup (self:getChoiceGroup list_jf name option))
  (if (> (list_jf:size) 0)
    (do
      (choiceGroup:setSelectedIndex 0 true)))
  (self.meUtil:appendItem self choiceGroup)
  (values))
(do
  (java_overload LoadGameForm "add" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number")))))
(fn LoadGameForm.getChoiceGroup [self list_jf name option]
  (var METHOD_NAME "getChoiceGroup")
  (var ADDING_CHOICE "Adding Choice: ")
  (var choiceGroup (ChoiceGroup.new name option (: (StringUtil.getInstance) "getArrayInstance") NullImage.NULL_IMAGE_ARRAY))
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (var anyType (. list_jf.objectArray (+ index 1)))
    (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" ADDING_CHOICE) "append" (tostring anyType))) self METHOD_NAME)
    (choiceGroup:append (tostring anyType) NullImage.NULL_IMAGE))
  choiceGroup)
(do
  (java_overload LoadGameForm "getChoiceGroup" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number")))))
(fn LoadGameForm.getSelectedId [self]
  (if self.areChoices
    (do
      (var choiceGroup (self:get 0))
      (choiceGroup:getSelectedIndex))
    (do
      (- 1))))
(java_overload LoadGameForm "getSelectedId" 0)
(fn LoadGameForm.getSelectedText [self]
  (if self.areChoices
    (do
      (var choiceGroup (self:get 0))
      (var value ((. (require "allbinary_java") "number_value") (tostring (choiceGroup:getString (choiceGroup:getSelectedIndex))) "intValue"))
      value)
    (do
      (- 1))))
(java_overload LoadGameForm "getSelectedText" 0)
LoadGameForm

