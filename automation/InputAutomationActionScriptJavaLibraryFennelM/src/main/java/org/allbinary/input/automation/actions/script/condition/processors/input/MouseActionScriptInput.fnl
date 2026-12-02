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
;; package org.allbinary.input.automation.actions.script.condition.processors.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MouseActionScriptInput {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput" MouseActionScriptInput)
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
(var Point (java_lazy "java.awt.Point"))
(var InputEvent (java_lazy "java.awt.event.InputEvent"))
(var HashMap (java_lazy "java.util.HashMap"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var BasicProfileActionScriptInput (require "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput"))
(var MouseActionScriptInputInterface (require "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface"))
(var MouseActionScriptInputData (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData"))
(var MouseActionScriptInputJPanel (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel"))
(var MouseInputAutomationProcessor (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor"))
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
(set MouseActionScriptInput.__index MouseActionScriptInput)
(set MouseActionScriptInput.className "MouseActionScriptInput")
(set MouseActionScriptInput.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput")
(setmetatable MouseActionScriptInput {"__index" BasicProfileActionScriptInput})
(set MouseActionScriptInput.java_implements " MouseActionScriptInputInterface ")
(do
  (set MouseActionScriptInput.java_interfaces (fn []
      [MouseActionScriptInputInterface])))
(fn MouseActionScriptInput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.point nil)
    (do
      (set self.point nil)))
  (if (= self.buttons nil)
    (do
      (set self.buttons 0)))
  (if (= self.mouseActionScriptInputJPanel nil)
    (do
      (set self.mouseActionScriptInputJPanel nil))))
(fn MouseActionScriptInput._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (MouseActionScriptInput._new1 self ...)) (= count 0)
    (do
      (MouseActionScriptInput._new0 self ...))
    (do
      (error (.. "No constructor of MouseActionScriptInput takes " (.. count " arguments")))
      (values))))
(fn MouseActionScriptInput.new [...]
  (var self (setmetatable {} MouseActionScriptInput))
  (MouseActionScriptInput._jinit self ...)
  self)
(fn MouseActionScriptInput._new1 [self node]
  (java_super_init BasicProfileActionScriptInput self MouseActionScriptInput.NAME node)
  (MouseActionScriptInput._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (set self.point (Point.new))
  (var actionNode (DomSearchHelper.getNode MouseActionScriptInputData.NAME (node:getChildNodes)))
  (if (not (rawequal actionNode nil))
    (do
      (var nodeList (actionNode:getChildNodes))
      (for [index 0 (- (nodeList:getLength) 1)]
        (var childNode (nodeList:item index))
        (if (rawequal (: (childNode:getNodeName) "compareTo" MouseActionScriptInputData.BUTTONS) 0)
          (do
            (var buttons (DomNodeHelper.getTextNodeValue childNode))
            (self:setButtonClicks ((. (require "allbinary_java") "number_value") (tostring buttons) "intValue"))) (rawequal (: (childNode:getNodeName) "compareTo" MouseActionScriptInputData.MOVE) 0)
          (do
            (var mouseXNode (DomSearchHelper.getNode MouseActionScriptInputData.MOVE_X (childNode:getChildNodes)))
            (var mouseXString (DomNodeHelper.getTextNodeValue mouseXNode))
            (var mouseXInteger (tostring mouseXString))
            (var mouseYNode (DomSearchHelper.getNode MouseActionScriptInputData.MOVE_Y (childNode:getChildNodes)))
            (var mouseYString (DomNodeHelper.getTextNodeValue mouseYNode))
            (var mouseYInteger (tostring mouseYString))
            (var newPoint (Point.new ((. (require "allbinary_java") "number_value") mouseXInteger "intValue") ((. (require "allbinary_java") "number_value") mouseYInteger "intValue")))
            (self:setPoint newPoint))
          (do
            (error ((. (require "java.lang.Exception") "new") "Action Script Input Unknown Node") 0)))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Action Script Input Node Null") 0)))
  (self:setAllowsChildren false)
  (set self.mouseActionScriptInputJPanel (MouseActionScriptInputJPanel.new self))
  self)
(fn MouseActionScriptInput._new0 [self]
  (java_super_init BasicProfileActionScriptInput self MouseActionScriptInput.NAME)
  (MouseActionScriptInput._init_fields self)
  (set self.point (Point.new))
  (self:setAllowsChildren false)
  (set self.mouseActionScriptInputJPanel (MouseActionScriptInputJPanel.new self))
  self)
(fn MouseActionScriptInput.setPoint [self point]
  (set self.point point))
(do
  (java_overload MouseActionScriptInput "setPoint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Point"))))))
(fn MouseActionScriptInput.getPoint [self]
  self.point)
(java_overload MouseActionScriptInput "getPoint" 0)
(fn MouseActionScriptInput.getButtonClicks [self]
  self.buttons)
(java_overload MouseActionScriptInput "getButtonClicks" 0)
(fn MouseActionScriptInput.setButtonClicks [self buttons]
  (set self.buttons buttons))
(do
  (java_overload MouseActionScriptInput "setButtonClicks" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn MouseActionScriptInput.showDialog [self]
  (: (self.mouseActionScriptInputJPanel:getMouseActionJDialog) "setVisible" true)
  (values))
(java_overload MouseActionScriptInput "showDialog" 0)
(fn MouseActionScriptInput.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put MouseActionScriptInputData.BUTTONS (tostring (self:getButtonClicks)))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "HashMap: ") ((. (require "allbinary_java") "to_string") (tostring hashMap))) self "toHashMap()")
  hashMap)
(java_overload MouseActionScriptInput "toHashMap" 0)
(fn MouseActionScriptInput.toXmlNode [self document]
  (var node ((java_super BasicProfileActionScriptInput "toXmlNode" 1) self document))
  (var mouseNode (ModDomHelper.createNodeWithValueNodes document MouseActionScriptInputData.NAME (self:toHashMap)))
  (node:appendChild mouseNode)
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put MouseActionScriptInputData.MOVE_X (tostring (. (self:getPoint) "x")))
  (hashMap:put MouseActionScriptInputData.MOVE_Y (tostring (. (self:getPoint) "y")))
  (mouseNode:appendChild (ModDomHelper.createNodeWithValueNodes document MouseActionScriptInputData.MOVE hashMap))
  node)
(do
  (java_overload MouseActionScriptInput "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn MouseActionScriptInput.process [self frame]
  (MouseInputAutomationProcessor.process self)
  (values))
(do
  (java_overload MouseActionScriptInput "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn MouseActionScriptInput.log [self]
  (var buttonStringBuffer (StringMaker.new))
  (buttonStringBuffer:append "1: ")
  (var booleanFactory (BooleanFactory.getInstance))
  (if (not (rawequal (band (self:getButtonClicks) InputEvent.BUTTON1_MASK) 0))
    (do
      (buttonStringBuffer:append booleanFactory.TRUE_STRING))
    (do
      (buttonStringBuffer:append booleanFactory.FALSE_STRING)))
  (buttonStringBuffer:append " 2: ")
  (if (not (rawequal (band (self:getButtonClicks) InputEvent.BUTTON2_MASK) 0))
    (do
      (buttonStringBuffer:append booleanFactory.TRUE_STRING))
    (do
      (buttonStringBuffer:append booleanFactory.FALSE_STRING)))
  (buttonStringBuffer:append " 3: ")
  (if (not (rawequal (band (self:getButtonClicks) InputEvent.BUTTON3_MASK) 0))
    (do
      (buttonStringBuffer:append booleanFactory.TRUE_STRING))
    (do
      (buttonStringBuffer:append booleanFactory.FALSE_STRING)))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Input Type: ") ((. (require "allbinary_java") "to_string") (: (self:getInputRobotInterface) "getName")))) ((. (require "allbinary_java") "to_string") " Point: "))) ((. (require "allbinary_java") "to_string") (self:getPoint)))) ((. (require "allbinary_java") "to_string") " Buttons Clicked: "))) ((. (require "allbinary_java") "to_string") (tostring buttonStringBuffer))) self "log")
  (values))
(java_overload MouseActionScriptInput "log" 0)
(set MouseActionScriptInput.NAME "Mouse")
MouseActionScriptInput

