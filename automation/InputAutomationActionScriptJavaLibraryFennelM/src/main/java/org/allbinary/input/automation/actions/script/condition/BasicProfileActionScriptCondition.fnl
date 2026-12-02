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
;; package org.allbinary.input.automation.actions.script.condition
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicProfileActionScriptCondition {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition" BasicProfileActionScriptCondition)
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
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var JMenu (java_lazy "javax.swing.JMenu"))
(var JMenuItem (java_lazy "javax.swing.JMenuItem"))
(var TreePath (java_lazy "javax.swing.tree.TreePath"))
(var JTreeInterfaceFactory (java_lazy "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory"))
(var ProfileActionScriptItem (require "org.allbinary.input.automation.actions.script.ProfileActionScriptItem"))
(var ProfileActionScriptNodeInterface (java_lazy "org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface"))
(var ProfileActionScriptProcessorInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface"))
(var GenericProfileActionScriptInputData (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData"))
(var KeyboardActionScriptInput (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput"))
(var MouseActionScriptInput (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput"))
(var ProfileActionScriptInputFactory (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory"))
(var GenericProfileActionScriptOutputData (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData"))
(var ImageActionScriptOutput (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput"))
(var ProfileActionScriptOutputFactory (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var ProfileActionScriptConditionInterface (require "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface"))
(var AlwaysActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition"))
(var ColorAtActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition"))
(var GenericProfileActionScriptConditionData (java_lazy "org.allbinary.input.automation.actions.script.condition.GenericProfileActionScriptConditionData"))
(var ProfileActionScriptConditionFactory (java_lazy "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory"))
(var TimeIntervalActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition"))
(fn java_instanceof [object class]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_6) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_6 true) (set jf_val_6 true)))
    (when (not jf_ret_6)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_6 jf_val_6
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_8 true) (set jf_val_8 true))))))
          (if jf_ret_8 jf_val_8
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (var class class)
  (while (and (not jf_ret_10) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_10 true) (set jf_val_10 true)))
    (when (not jf_ret_10)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_10 true) (set jf_val_10 true)))
      (when (not jf_ret_10)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_10 true) (set jf_val_10 true))))))
        (when (not jf_ret_10)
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
  (if jf_ret_10 jf_val_10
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
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_19) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_19 true) (set jf_val_19 method)))
    (when (not jf_ret_19)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_19 true) (set jf_val_19 method)))
      (when (not jf_ret_19)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_19 jf_val_19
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
(set BasicProfileActionScriptCondition.__index BasicProfileActionScriptCondition)
(set BasicProfileActionScriptCondition.className "BasicProfileActionScriptCondition")
(set BasicProfileActionScriptCondition.javaClassName "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition")
(setmetatable BasicProfileActionScriptCondition {"__index" ProfileActionScriptItem})
(set BasicProfileActionScriptCondition.java_implements " ProfileActionScriptConditionInterface ")
(do
  (set BasicProfileActionScriptCondition.java_interfaces (fn []
      [ProfileActionScriptConditionInterface])))
(fn BasicProfileActionScriptCondition._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.profileActionProcessorInterfaceVector nil)
    (do
      (set self.profileActionProcessorInterfaceVector nil)))
  (if (= self.profileActionConditionInterfaceVector nil)
    (do
      (set self.profileActionConditionInterfaceVector nil))))
(fn BasicProfileActionScriptCondition._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (BasicProfileActionScriptCondition._new2 self ...)) (= count 1)
    (do
      (BasicProfileActionScriptCondition._new1 self ...))
    (do
      (error (.. "No constructor of BasicProfileActionScriptCondition takes " (.. count " arguments")))
      (values))))
(fn BasicProfileActionScriptCondition.new [...]
  (var self (setmetatable {} BasicProfileActionScriptCondition))
  (BasicProfileActionScriptCondition._jinit self ...)
  self)
(fn BasicProfileActionScriptCondition._new2 [self label node]
  (java_super_init ProfileActionScriptItem self label node)
  (BasicProfileActionScriptCondition._init_fields self)
  (self:init)
  (var nodeList (node:getChildNodes))
  (for [index 0 (- (nodeList:getLength) 1)]
    (var actionItemNode (nodeList:item index))
    (if (rawequal (actionItemNode:getNodeType) Node.ELEMENT_NODE)
      (do
        (if (rawequal (: (actionItemNode:getNodeName) "compareTo" GenericProfileActionScriptConditionData.NAME) 0)
          (do
            (self:addCondition (ProfileActionScriptConditionFactory.getInstance actionItemNode))) (rawequal (: (actionItemNode:getNodeName) "compareTo" GenericProfileActionScriptInputData.NAME) 0)
          (do
            (self:addProcessor (ProfileActionScriptInputFactory.getInstance actionItemNode))) (rawequal (: (actionItemNode:getNodeName) "compareTo" GenericProfileActionScriptOutputData.NAME) 0)
          (do
            (self:addProcessor (ProfileActionScriptOutputFactory.getInstance actionItemNode)))))))
  self)
(fn BasicProfileActionScriptCondition.addProcessorNodes [self node]
  (var nodeList (node:getChildNodes))
  (for [index 0 (- (nodeList:getLength) 1)]
    (var processorActionItemNode (nodeList:item index))
    (if (rawequal (: (processorActionItemNode:getNodeName) "compareTo" GenericProfileActionScriptInputData.NAME) 0)
      (do
        (self:addProcessor (ProfileActionScriptInputFactory.getInstance processorActionItemNode))) (rawequal (: (processorActionItemNode:getNodeName) "compareTo" GenericProfileActionScriptOutputData.NAME) 0)
      (do
        (self:addProcessor (ProfileActionScriptOutputFactory.getInstance processorActionItemNode))))))
(do
  (java_overload BasicProfileActionScriptCondition "addProcessorNodes" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Node"))))))
(fn BasicProfileActionScriptCondition._new1 [self label]
  (java_super_init ProfileActionScriptItem self label)
  (BasicProfileActionScriptCondition._init_fields self)
  (self:init)
  self)
(fn BasicProfileActionScriptCondition.init [self]
  (self:setProfileActionProcessorInterfaceVector (BasicArrayListD.new))
  (self:setProfileActionConditionInterfaceVector (BasicArrayListD.new))
  (: (self:getJPopupMenu) "add" (self:getConditionJPopupMenu))
  (: (self:getJPopupMenu) "add" (self:getInputJPopupMenu))
  (: (self:getJPopupMenu) "add" (self:getOutputJPopupMenu))
  (values))
(java_overload BasicProfileActionScriptCondition "init" 0)
(fn BasicProfileActionScriptCondition.getConditionJPopupMenu [self]
  (var jMenu (JMenu.new self.NEW_CONDITION))
  (var jMenuItemColorAt (JMenuItem.new self.NEW_COLOR_AT))
  (var jMenuItemAlways (JMenuItem.new self.NEW_ALWAYS))
  (var jMenuItemTimeInterval (JMenuItem.new self.NEW_TIME_INTERVAL))
  (jMenuItemColorAt:addActionListener self)
  (jMenuItemAlways:addActionListener self)
  (jMenuItemTimeInterval:addActionListener self)
  (jMenu:add jMenuItemColorAt)
  (jMenu:add jMenuItemAlways)
  (jMenu:add jMenuItemTimeInterval)
  jMenu)
(java_overload BasicProfileActionScriptCondition "getConditionJPopupMenu" 0)
(fn BasicProfileActionScriptCondition.getInputJPopupMenu [self]
  (var jMenu (JMenu.new self.NEW_INPUT))
  (var jMenuItemKey (JMenuItem.new self.NEW_KEY_INPUT))
  (var jMenuItemMouse (JMenuItem.new self.NEW_MOUSE_INPUT))
  (var jMenuItemJoystick (JMenuItem.new self.NEW_JOYSTICK_INPUT))
  (jMenuItemKey:addActionListener self)
  (jMenuItemMouse:addActionListener self)
  (jMenuItemJoystick:addActionListener self)
  (jMenu:add jMenuItemKey)
  (jMenu:add jMenuItemMouse)
  (jMenu:add jMenuItemJoystick)
  jMenu)
(java_overload BasicProfileActionScriptCondition "getInputJPopupMenu" 0)
(fn BasicProfileActionScriptCondition.getOutputJPopupMenu [self]
  (var jMenu (JMenu.new self.NEW_OUTPUT))
  (var jMenuItemImage (JMenuItem.new self.NEW_IMAGE_OUTPUT))
  (jMenuItemImage:addActionListener self)
  (jMenu:add jMenuItemImage)
  jMenu)
(java_overload BasicProfileActionScriptCondition "getOutputJPopupMenu" 0)
(fn BasicProfileActionScriptCondition.addProcessor [self profileActionProcessorInterface]
  (self.logUtil:putF self.commonStrings.START self "addInput")
  (: (self:getProfileActionProcessorInterfaceVector) "add" profileActionProcessorInterface)
  (self:add profileActionProcessorInterface)
  (values))
(do
  (java_overload BasicProfileActionScriptCondition "addProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptProcessorInterface"))))))
(fn BasicProfileActionScriptCondition.removeProcessor [self profileActionProcessorInterface]
  (self.logUtil:putF self.commonStrings.START self "removeInput")
  (: (self:getProfileActionProcessorInterfaceVector) "remove" profileActionProcessorInterface)
  (self:remove profileActionProcessorInterface)
  (values))
(do
  (java_overload BasicProfileActionScriptCondition "removeProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptProcessorInterface"))))))
(fn BasicProfileActionScriptCondition.removeCondition [self profileActionScriptNodeInterface]
  (self.logUtil:putF self.commonStrings.START self "removeCondition")
  (: (self:getProfileActionConditionInterfaceVector) "remove" profileActionScriptNodeInterface)
  (self:remove profileActionScriptNodeInterface)
  (values))
(do
  (java_overload BasicProfileActionScriptCondition "removeCondition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptNodeInterface"))))))
(fn BasicProfileActionScriptCondition.addCondition [self profileActionScriptNodeInterface]
  (self.logUtil:putF self.commonStrings.START self "addCondition")
  (: (self:getProfileActionConditionInterfaceVector) "add" profileActionScriptNodeInterface)
  (self:add profileActionScriptNodeInterface)
  (values))
(do
  (java_overload BasicProfileActionScriptCondition "addCondition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptNodeInterface"))))))
(fn BasicProfileActionScriptCondition.toXmlNode [self document]
  (var node (document:createElement GenericProfileActionScriptConditionData.NAME))
  (var profileActionConditionInterfaceVector (self:getProfileActionConditionInterfaceVector))
  (var size (profileActionConditionInterfaceVector:size))
  (for [index 0 (- size 1)]
    (var profileActionConditionInterface (profileActionConditionInterfaceVector:get index))
    (node:appendChild (profileActionConditionInterface:toXmlNode document)))
  (var profileActionProcessorInterfaceVector (self:getProfileActionProcessorInterfaceVector))
  (var size2 (profileActionProcessorInterfaceVector:size))
  (for [index 0 (- size2 1)]
    (var profileActionProcessorInterface (profileActionProcessorInterfaceVector:get index))
    (node:appendChild (profileActionProcessorInterface:toXmlNode document)))
  node)
(do
  (java_overload BasicProfileActionScriptCondition "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn BasicProfileActionScriptCondition.getProfileActionConditionInterfaceVector [self]
  self.profileActionConditionInterfaceVector)
(java_overload BasicProfileActionScriptCondition "getProfileActionConditionInterfaceVector" 0)
(fn BasicProfileActionScriptCondition.setProfileActionConditionInterfaceVector [self profileActionConditionInterfaceVector]
  (set self.profileActionConditionInterfaceVector profileActionConditionInterfaceVector))
(do
  (java_overload BasicProfileActionScriptCondition "setProfileActionConditionInterfaceVector" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn BasicProfileActionScriptCondition.actionPerformed [self actionEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super ProfileActionScriptItem "actionPerformed" 1) self actionEvent)
      (if (rawequal (: (actionEvent:getActionCommand) "compareTo" self.DELETE) 0)
        (do
          (if (java_instanceof (self:getParent) ProfileActionScriptNodeInterface)
            (do
              (var profileActionScriptNodeInterface (self:getParent))
              (profileActionScriptNodeInterface:removeCondition self)
              (: (: (JTreeInterfaceFactory.getInstance) "getJTreeInterface") "updateJTree")))) (rawequal (: (actionEvent:getActionCommand) "compareTo" self.NEW_COLOR_AT) 0)
        (do
          (self:addCondition (ColorAtActionScriptCondition.new))
          (self:updateTree)) (rawequal (: (actionEvent:getActionCommand) "compareTo" self.NEW_ALWAYS) 0)
        (do
          (self:addCondition (AlwaysActionScriptCondition.new))
          (self:updateTree)) (rawequal (: (actionEvent:getActionCommand) "compareTo" self.NEW_TIME_INTERVAL) 0)
        (do
          (self:addCondition (TimeIntervalActionScriptCondition.new))
          (self:updateTree)) (rawequal (: (actionEvent:getActionCommand) "compareTo" self.NEW_KEY_INPUT) 0)
        (do
          (self:addProcessor (KeyboardActionScriptInput.new))
          (self:updateTree)) (rawequal (: (actionEvent:getActionCommand) "compareTo" self.NEW_MOUSE_INPUT) 0)
        (do
          (self:addProcessor (MouseActionScriptInput.new))
          (self:updateTree)) (rawequal (: (actionEvent:getActionCommand) "compareTo" self.NEW_IMAGE_OUTPUT) 0)
        (do
          (self:addProcessor (ImageActionScriptOutput.new))
          (self:updateTree))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put "Error" self "actionPerformed" e))))
(do
  (java_overload BasicProfileActionScriptCondition "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn BasicProfileActionScriptCondition.getProfileActionProcessorInterfaceVector [self]
  self.profileActionProcessorInterfaceVector)
(java_overload BasicProfileActionScriptCondition "getProfileActionProcessorInterfaceVector" 0)
(fn BasicProfileActionScriptCondition.setProfileActionProcessorInterfaceVector [self profileActionProcessorInterfaceVector]
  (set self.profileActionProcessorInterfaceVector profileActionProcessorInterfaceVector))
(do
  (java_overload BasicProfileActionScriptCondition "setProfileActionProcessorInterfaceVector" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn BasicProfileActionScriptCondition.updateTree [self]
  (: (: (JTreeInterfaceFactory.getInstance) "getJTreeInterface") "updateJTree")
  (var treePath (TreePath.new self))
  (: (: (: (JTreeInterfaceFactory.getInstance) "getJTreeInterface") "getActionScriptJTree") "expandPath" treePath)
  (values))
(java_overload BasicProfileActionScriptCondition "updateTree" 0)
(fn BasicProfileActionScriptCondition.shouldProcess [self frame]
  (var jf_ret_69 false)
  (var jf_val_69 nil)
  (var profileActionConditionInterfaceVector (self:getProfileActionConditionInterfaceVector))
  (var size (profileActionConditionInterfaceVector:size))
  (for [index 0 (- size 1) &until jf_ret_69]
    (var profileActionScriptConditionInterface (profileActionConditionInterfaceVector:get index))
    (if (not (pick-values 1 (profileActionScriptConditionInterface:shouldProcess frame)))
      (do
        (set jf_ret_69 true) (set jf_val_69 false))))
  (if jf_ret_69 jf_val_69
    (do
    true)))
(do
  (java_overload BasicProfileActionScriptCondition "shouldProcess" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn BasicProfileActionScriptCondition.process [self frame]
  (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" "Start - Processing ") "appendint" (: (self:getProfileActionProcessorInterfaceVector) "size")) "append" " inputs")) self self.commonStrings.PROCESS)
  (var profileActionProcessorInterfaceVector (self:getProfileActionProcessorInterfaceVector))
  (var size (profileActionProcessorInterfaceVector:size))
  (for [index 0 (- size 1)]
    (var profileActionScriptProcessorInterface (profileActionProcessorInterfaceVector:get index))
    (profileActionScriptProcessorInterface:process frame)))
(do
  (java_overload BasicProfileActionScriptCondition "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
BasicProfileActionScriptCondition

