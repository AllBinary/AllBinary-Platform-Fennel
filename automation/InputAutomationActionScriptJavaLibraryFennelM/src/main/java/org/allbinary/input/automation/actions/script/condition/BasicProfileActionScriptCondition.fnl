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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_8) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_8 true) (set jf_val_8 true))))))
      (when (not jf_ret_8)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_20 false)
        (var jf_val_20 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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
  (if (= self.profileActionProcessorInterfaceVector_pBasicProfileActionScriptCondition nil)
    (do
      (set self.profileActionProcessorInterfaceVector_pBasicProfileActionScriptCondition nil)))
  (if (= self.profileActionConditionInterfaceVector_pBasicProfileActionScriptCondition nil)
    (do
      (set self.profileActionConditionInterfaceVector_pBasicProfileActionScriptCondition nil))))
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
  (do
    (var index 0)
    (while (< index (nodeList:getLength))
      (var actionItemNode (nodeList:item index))
      (if (rawequal (actionItemNode:getNodeType) Node.ELEMENT_NODE)
        (do
          (if (rawequal (or (or (and (< (actionItemNode:getNodeName) GenericProfileActionScriptConditionData.NAME) (- 1)) (and (> (actionItemNode:getNodeName) GenericProfileActionScriptConditionData.NAME) 1)) 0) 0)
            (do
              (self:addCondition (ProfileActionScriptConditionFactory.getInstance actionItemNode))) (rawequal (or (or (and (< (actionItemNode:getNodeName) GenericProfileActionScriptInputData.NAME) (- 1)) (and (> (actionItemNode:getNodeName) GenericProfileActionScriptInputData.NAME) 1)) 0) 0)
            (do
              (self:addProcessor (ProfileActionScriptInputFactory.getInstance actionItemNode))) (rawequal (or (or (and (< (actionItemNode:getNodeName) GenericProfileActionScriptOutputData.NAME) (- 1)) (and (> (actionItemNode:getNodeName) GenericProfileActionScriptOutputData.NAME) 1)) 0) 0)
            (do
              (self:addProcessor (ProfileActionScriptOutputFactory.getInstance actionItemNode))))))
      (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  self)
(fn BasicProfileActionScriptCondition.addProcessorNodes [self node]
  (var nodeList (node:getChildNodes))
  (do
    (var index 0)
    (while (< index (nodeList:getLength))
      (var processorActionItemNode (nodeList:item index))
      (if (rawequal (or (or (and (< (processorActionItemNode:getNodeName) GenericProfileActionScriptInputData.NAME) (- 1)) (and (> (processorActionItemNode:getNodeName) GenericProfileActionScriptInputData.NAME) 1)) 0) 0)
        (do
          (self:addProcessor (ProfileActionScriptInputFactory.getInstance processorActionItemNode))) (rawequal (or (or (and (< (processorActionItemNode:getNodeName) GenericProfileActionScriptOutputData.NAME) (- 1)) (and (> (processorActionItemNode:getNodeName) GenericProfileActionScriptOutputData.NAME) 1)) 0) 0)
        (do
          (self:addProcessor (ProfileActionScriptOutputFactory.getInstance processorActionItemNode))))
      (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
(do
  (java_overload BasicProfileActionScriptCondition "addProcessorNodes" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Node")))) "ClassOrInterfaceType:Node"))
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
(java_overload BasicProfileActionScriptCondition "init" 0 nil "")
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
(java_overload BasicProfileActionScriptCondition "getConditionJPopupMenu" 0 nil "")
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
(java_overload BasicProfileActionScriptCondition "getInputJPopupMenu" 0 nil "")
(fn BasicProfileActionScriptCondition.getOutputJPopupMenu [self]
  (var jMenu (JMenu.new self.NEW_OUTPUT))
  (var jMenuItemImage (JMenuItem.new self.NEW_IMAGE_OUTPUT))
  (jMenuItemImage:addActionListener self)
  (jMenu:add jMenuItemImage)
  jMenu)
(java_overload BasicProfileActionScriptCondition "getOutputJPopupMenu" 0 nil "")
(fn BasicProfileActionScriptCondition.addProcessor [self profileActionProcessorInterface]
  (self.logUtil:putF self.commonStrings.START self "addInput")
  (: (self:getProfileActionProcessorInterfaceVector) "add" profileActionProcessorInterface)
  (self:add profileActionProcessorInterface)
  (values))
(do
  (java_overload BasicProfileActionScriptCondition "addProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptProcessorInterface")))) "ClassOrInterfaceType:ProfileActionScriptProcessorInterface"))
(fn BasicProfileActionScriptCondition.removeProcessor [self profileActionProcessorInterface]
  (self.logUtil:putF self.commonStrings.START self "removeInput")
  (: (self:getProfileActionProcessorInterfaceVector) "remove" profileActionProcessorInterface)
  (self:remove profileActionProcessorInterface)
  (values))
(do
  (java_overload BasicProfileActionScriptCondition "removeProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptProcessorInterface")))) "ClassOrInterfaceType:ProfileActionScriptProcessorInterface"))
(fn BasicProfileActionScriptCondition.removeCondition [self profileActionScriptNodeInterface]
  (self.logUtil:putF self.commonStrings.START self "removeCondition")
  (: (self:getProfileActionConditionInterfaceVector) "remove" profileActionScriptNodeInterface)
  (self:remove profileActionScriptNodeInterface)
  (values))
(do
  (java_overload BasicProfileActionScriptCondition "removeCondition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptNodeInterface")))) "ClassOrInterfaceType:ProfileActionScriptNodeInterface"))
(fn BasicProfileActionScriptCondition.addCondition [self profileActionScriptNodeInterface]
  (self.logUtil:putF self.commonStrings.START self "addCondition")
  (: (self:getProfileActionConditionInterfaceVector) "add" profileActionScriptNodeInterface)
  (self:add profileActionScriptNodeInterface)
  (values))
(do
  (java_overload BasicProfileActionScriptCondition "addCondition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProfileActionScriptNodeInterface")))) "ClassOrInterfaceType:ProfileActionScriptNodeInterface"))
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
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn BasicProfileActionScriptCondition.getProfileActionConditionInterfaceVector [self]
  self.profileActionConditionInterfaceVector_pBasicProfileActionScriptCondition)
(java_overload BasicProfileActionScriptCondition "getProfileActionConditionInterfaceVector" 0 nil "")
(fn BasicProfileActionScriptCondition.setProfileActionConditionInterfaceVector [self profileActionConditionInterfaceVector]
  (set self.profileActionConditionInterfaceVector_pBasicProfileActionScriptCondition profileActionConditionInterfaceVector))
(do
  (java_overload BasicProfileActionScriptCondition "setProfileActionConditionInterfaceVector" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put "Error" self "actionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload BasicProfileActionScriptCondition "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn BasicProfileActionScriptCondition.getProfileActionProcessorInterfaceVector [self]
  self.profileActionProcessorInterfaceVector_pBasicProfileActionScriptCondition)
(java_overload BasicProfileActionScriptCondition "getProfileActionProcessorInterfaceVector" 0 nil "")
(fn BasicProfileActionScriptCondition.setProfileActionProcessorInterfaceVector [self profileActionProcessorInterfaceVector]
  (set self.profileActionProcessorInterfaceVector_pBasicProfileActionScriptCondition profileActionProcessorInterfaceVector))
(do
  (java_overload BasicProfileActionScriptCondition "setProfileActionProcessorInterfaceVector" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
(fn BasicProfileActionScriptCondition.updateTree [self]
  (: (: (JTreeInterfaceFactory.getInstance) "getJTreeInterface") "updateJTree")
  (var treePath (TreePath.new self))
  (: (: (: (JTreeInterfaceFactory.getInstance) "getJTreeInterface") "getActionScriptJTree") "expandPath" treePath)
  (values))
(java_overload BasicProfileActionScriptCondition "updateTree" 0 nil "")
(fn BasicProfileActionScriptCondition.shouldProcess [self frame]
  (var jf_ret_81 false)
  (var jf_val_81 nil)
  (var profileActionConditionInterfaceVector (self:getProfileActionConditionInterfaceVector))
  (var size (profileActionConditionInterfaceVector:size))
  (for [index 0 (- size 1) &until jf_ret_81]
    (var profileActionScriptConditionInterface (profileActionConditionInterfaceVector:get index))
    (if (not (pick-values 1 (profileActionScriptConditionInterface:shouldProcess frame)))
      (do
        (set jf_ret_81 true) (set jf_val_81 false))))
  (if jf_ret_81 jf_val_81
    (do
    true)))
(do
  (java_overload BasicProfileActionScriptCondition "shouldProcess" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Long"))
(fn BasicProfileActionScriptCondition.process [self frame]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" "Start - Processing ") "appendint" (: (self:getProfileActionProcessorInterfaceVector) "size")) "append" " inputs")) self self.commonStrings.PROCESS)
  (var profileActionProcessorInterfaceVector (self:getProfileActionProcessorInterfaceVector))
  (var size (profileActionProcessorInterfaceVector:size))
  (for [index 0 (- size 1)]
    (var profileActionScriptProcessorInterface (profileActionProcessorInterfaceVector:get index))
    (profileActionScriptProcessorInterface:process frame)))
(do
  (java_overload BasicProfileActionScriptCondition "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Long"))
BasicProfileActionScriptCondition

