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
(var KeyboardActionScriptInput {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput" KeyboardActionScriptInput)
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
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var KeySingletonFactory (java_lazy "org.allbinary.input.KeySingletonFactory"))
(var KeyUtil (java_lazy "org.allbinary.input.KeyUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var BasicProfileActionScriptInput (require "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput"))
(var KeyboardActionScriptInputInterface (require "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface"))
(var KeyboardActionScriptInputData (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData"))
(var KeyboardActionScriptInputJPanel (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel"))
(var KeyboardInputAutomationProcessor (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
        (var jf_ret_24 false)
        (var jf_val_24 nil)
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
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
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
      (var jf_brk_29 false)
      (while (and (not jf_brk_29) (= (type current) "table"))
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
            (set jf_brk_29 true)))
        (when (not jf_brk_29)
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
(set KeyboardActionScriptInput.__index KeyboardActionScriptInput)
(set KeyboardActionScriptInput.className "KeyboardActionScriptInput")
(set KeyboardActionScriptInput.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput")
(setmetatable KeyboardActionScriptInput {"__index" BasicProfileActionScriptInput})
(set KeyboardActionScriptInput.java_implements " KeyboardActionScriptInputInterface ")
(do
  (set KeyboardActionScriptInput.java_interfaces (fn []
      [KeyboardActionScriptInputInterface])))
(fn KeyboardActionScriptInput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.keyArray_pKeyboardActionScriptInput [(KeySingletonFactory.getInstance 48)])
  (if (= self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput nil)
    (do
      (set self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput nil)))
  (if (= self.press_pKeyboardActionScriptInput nil)
    (do
      (set self.press_pKeyboardActionScriptInput false)))
  (if (= self.release_pKeyboardActionScriptInput nil)
    (do
      (set self.release_pKeyboardActionScriptInput false)))
  (if (= self.delayBetweenKeys_pKeyboardActionScriptInput nil)
    (do
      (set self.delayBetweenKeys_pKeyboardActionScriptInput 0))))
(fn KeyboardActionScriptInput._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (KeyboardActionScriptInput._new1 self ...)) (= count 0)
    (do
      (KeyboardActionScriptInput._new0 self ...))
    (do
      (error (.. "No constructor of KeyboardActionScriptInput takes " (.. count " arguments")))
      (values))))
(fn KeyboardActionScriptInput.new [...]
  (var self (setmetatable {} KeyboardActionScriptInput))
  (KeyboardActionScriptInput._jinit self ...)
  self)
(fn KeyboardActionScriptInput._new1 [self node]
  (java_super_init BasicProfileActionScriptInput self KeyboardActionScriptInput.NAME node)
  (KeyboardActionScriptInput._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (var actionNode (DomSearchHelper.getNode KeyboardActionScriptInputData.NAME (node:getChildNodes)))
  (if (not (rawequal actionNode nil))
    (do
      (var nodeList (actionNode:getChildNodes))
      (var vector (BasicArrayListD.new))
      (do
        (var index 0)
        (while (< index (nodeList:getLength))
          (var childNode (nodeList:item index))
          (if (= (string.sub (childNode:getNodeName) 1 (length KeyboardActionScriptInputData.KEY)) KeyboardActionScriptInputData.KEY)
            (do
              (var keyString (DomNodeHelper.getTextNodeValue childNode))
              (vector:add ((. (require "java.lang.Integer") "valueOf") keyString))) (rawequal (or (or (and (< (childNode:getNodeName) KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS) (- 1)) (and (> (childNode:getNodeName) KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS) 1)) 0) 0)
            (do
              (var time (DomNodeHelper.getTextNodeValue childNode))
              (self:setDelayBetweenKeys ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") time) "intValue"))) (rawequal (or (or (and (< (childNode:getNodeName) KeyboardActionScriptInputData.PRESS) (- 1)) (and (> (childNode:getNodeName) KeyboardActionScriptInputData.PRESS) 1)) 0) 0)
            (do
              (var value (DomNodeHelper.getTextNodeValue childNode))
              (self:setPress (tostring value))) (rawequal (or (or (and (< (childNode:getNodeName) KeyboardActionScriptInputData.RELEASE) (- 1)) (and (> (childNode:getNodeName) KeyboardActionScriptInputData.RELEASE) 1)) 0) 0)
            (do
              (var value (DomNodeHelper.getTextNodeValue childNode))
              (self:setRelease (tostring value)))
            (do
              (error ((. (require "java.lang.Exception") "new") "Action Script Input Unknown Node") 0)))
          (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (self:setKeyArray (vector:toArrayType (java_new_array nil (vector:size)))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Action Script Input Node Null") 0)))
  (self:setAllowsChildren false)
  (if (and (not (pick-values 1 (self:isPress))) (not (pick-values 1 (self:isRelease))))
    (do
      (self:setNormal)))
  (set self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput (KeyboardActionScriptInputJPanel.new self))
  self)
(fn KeyboardActionScriptInput._new0 [self]
  (java_super_init BasicProfileActionScriptInput self KeyboardActionScriptInput.NAME)
  (KeyboardActionScriptInput._init_fields self)
  (if (and (not (pick-values 1 (self:isPress))) (not (pick-values 1 (self:isRelease))))
    (do
      (self:setNormal)))
  (self:setAllowsChildren false)
  (self:setTime 120)
  (set self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput (KeyboardActionScriptInputJPanel.new self))
  self)
(fn KeyboardActionScriptInput.getDelayBetweenKeys [self]
  self.delayBetweenKeys_pKeyboardActionScriptInput)
(java_overload KeyboardActionScriptInput "getDelayBetweenKeys" 0 nil "")
(fn KeyboardActionScriptInput.setDelayBetweenKeys [self delayBetweenKeys]
  (set self.delayBetweenKeys_pKeyboardActionScriptInput delayBetweenKeys))
(do
  (java_overload KeyboardActionScriptInput "setDelayBetweenKeys" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn KeyboardActionScriptInput.isPress [self]
  self.press_pKeyboardActionScriptInput)
(java_overload KeyboardActionScriptInput "isPress" 0 nil "")
(fn KeyboardActionScriptInput.setPress [self press]
  (set self.press_pKeyboardActionScriptInput press))
(do
  (java_overload KeyboardActionScriptInput "setPress" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn KeyboardActionScriptInput.isRelease [self]
  self.release_pKeyboardActionScriptInput)
(java_overload KeyboardActionScriptInput "isRelease" 0 nil "")
(fn KeyboardActionScriptInput.setRelease [self release]
  (set self.release_pKeyboardActionScriptInput release))
(do
  (java_overload KeyboardActionScriptInput "setRelease" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn KeyboardActionScriptInput.isNormal [self]
  (and (self:isRelease) (self:isPress)))
(java_overload KeyboardActionScriptInput "isNormal" 0 nil "")
(fn KeyboardActionScriptInput.setNormal [self]
  (self:setPress true)
  (self:setRelease true)
  (values))
(java_overload KeyboardActionScriptInput "setNormal" 0 nil "")
(fn KeyboardActionScriptInput.getKeyArray [self]
  self.keyArray_pKeyboardActionScriptInput)
(java_overload KeyboardActionScriptInput "getKeyArray" 0 nil "")
(fn KeyboardActionScriptInput.setKeyArray [self keyArray]
  (if (not (rawequal keyArray nil))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") (or keyArray.n (length keyArray)))) self "setKeyArray")))
  (set self.keyArray_pKeyboardActionScriptInput keyArray))
(do
  (java_overload KeyboardActionScriptInput "setKeyArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:Integer"))
(fn KeyboardActionScriptInput.showDialog [self]
  (: (self.keyboardActionScriptInputJPanel_pKeyboardActionScriptInput:getKeyActionJDialog) "setVisible" true)
  (values))
(java_overload KeyboardActionScriptInput "showDialog" 0 nil "")
(fn KeyboardActionScriptInput.getText [self]
  (self:getText (self:getKeyArray)))
(java_overload KeyboardActionScriptInput "getText" 0 nil "")
(fn KeyboardActionScriptInput.setText [self text]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") text)) self "setText")
  (var integerArray (self:integerArrayValue text))
  (self:setKeyArray integerArray)
  (values))
(do
  (java_overload KeyboardActionScriptInput "setText" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn KeyboardActionScriptInput.getText [integerArray]
  (var index 0)
  (var stringBuffer (StringMaker.new))
  (while (< index (or integerArray.n (length integerArray)))
    (var nextInteger (. integerArray (+ index 1)))
    (if (KeyUtil.isNormallyDisplayed nextInteger)
      (do
        (stringBuffer:append (KeyEvent.getKeyText nextInteger)))
      (do
        (stringBuffer:append (.. "&#" (.. ((. (require "allbinary_java") "to_string") nextInteger) ";")))))
    (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(fn KeyboardActionScriptInput.integerArrayValue [self text]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") text)) self "integerArrayValue")
  (var vector (BasicArrayListD.new))
  (var index 0)
  (while (< index (length text))
    (var jf_go_continue_N69468 false)
    (do
      (var aChar (string.sub text (+ index 1) (+ index 1)))
      (if (rawequal aChar "&")
        (do
          (if (rawequal (string.sub text (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)) "#")
            (do
              (var endIndex (- (or (string.find text ";" (+ (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) true) 0) 1))
              (if (not (rawequal endIndex (- 1)))
                (do
                  (var nextCharString (string.sub text (+ (- (band (+ (+ index 2) 0x80000000) 0xFFFFFFFF) 0x80000000) 1) endIndex))
                  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "NEXT")) (.. " Char String: " ((. (require "allbinary_java") "to_string") nextCharString))) self "integerArrayValue")
                  (vector:add ((. (require "java.lang.Integer") "valueOf") (string.sub nextCharString (+ index 1) (length nextCharString))))
                  (set index (- (band (+ (+ (+ index (length nextCharString)) 3) 0x80000000) 0xFFFFFFFF) 0x80000000))
                  (set jf_go_continue_N69468 true)))))))
      (when (not jf_go_continue_N69468)
        (vector:add (: (KeySingletonFactory.getHashtable) "get" ((. (require "allbinary_java") "to_string") aChar)))
        (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (set jf_go_continue_N69468 false))
  (var integerArray (vector:toArrayType (java_new_array nil (vector:size))))
  integerArray)
(do
  (java_overload KeyboardActionScriptInput "integerArrayValue" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn KeyboardActionScriptInput.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (for [index 0 (- (or (. (self:getKeyArray) "n") (length (self:getKeyArray))) 1)]
    (hashMap:put (.. ((. (require "allbinary_java") "to_string") KeyboardActionScriptInputData.KEY) ((. (require "allbinary_java") "to_string") index)) ((. (require "java.lang.Integer") "toString") (. (self:getKeyArray) (+ index 1)))))
  (hashMap:put KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS ((. (require "java.lang.Integer") "toString") (self:getDelayBetweenKeys)))
  (hashMap:put KeyboardActionScriptInputData.PRESS (tostring (self:isPress)))
  (hashMap:put KeyboardActionScriptInputData.RELEASE (tostring (self:isRelease)))
  (self.logUtil:putF (.. "HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") hashMap))) self "toHashMap()")
  hashMap)
(java_overload KeyboardActionScriptInput "toHashMap" 0 nil "")
(fn KeyboardActionScriptInput.toXmlNode [self document]
  (var node ((java_super BasicProfileActionScriptInput "toXmlNode" 1) self document))
  (node:appendChild (ModDomHelper.createNodeWithValueNodes document KeyboardActionScriptInputData.NAME (self:toHashMap)))
  node)
(do
  (java_overload KeyboardActionScriptInput "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn KeyboardActionScriptInput.process [self frame]
  (KeyboardInputAutomationProcessor.process self)
  (values))
(do
  (java_overload KeyboardActionScriptInput "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Long"))
(fn KeyboardActionScriptInput.log [self]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") self) self "log")
  (values))
(java_overload KeyboardActionScriptInput "log" 0 nil "")
(fn KeyboardActionScriptInput.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring BasicProfileActionScriptInput))
  (stringBuffer:append " Text: ")
  (stringBuffer:append (self:getText))
  (stringBuffer:append " isPress: ")
  (stringBuffer:appendboolean (self:isPress))
  (stringBuffer:append " isRelease: ")
  (stringBuffer:appendboolean (self:isRelease))
  (stringBuffer:append " Between Key Delay: ")
  (stringBuffer:appendint (self:getDelayBetweenKeys))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload KeyboardActionScriptInput "toString" 0 nil "")
(do
  (set KeyboardActionScriptInput.__tostring (fn [self]
      (self:toString))))
(set KeyboardActionScriptInput.NAME "Keyboard")
KeyboardActionScriptInput

