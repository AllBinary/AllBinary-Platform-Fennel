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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageActionScriptOutput {})
(tset package.loaded "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput" ImageActionScriptOutput)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var BasicProfileActionScriptOutput (require "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput"))
(var ImageActionScriptOutputInterface (require "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface"))
(var ImageActionScriptOutputData (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData"))
(var ImageActionScriptOutputJPanel (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel"))
(var ImageActionScriptOutputProcessor (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor"))
(var ImageTypes (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes"))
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
(set ImageActionScriptOutput.__index ImageActionScriptOutput)
(set ImageActionScriptOutput.className "ImageActionScriptOutput")
(set ImageActionScriptOutput.javaClassName "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput")
(setmetatable ImageActionScriptOutput {"__index" BasicProfileActionScriptOutput})
(set ImageActionScriptOutput.java_implements " ImageActionScriptOutputInterface ")
(do
  (set ImageActionScriptOutput.java_interfaces (fn []
      [ImageActionScriptOutputInterface])))
(fn ImageActionScriptOutput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.saved_pImageActionScriptOutput false)
  (set self.display_pImageActionScriptOutput false)
  (if (= self.imageTypes_pImageActionScriptOutput nil)
    (do
      (set self.imageTypes_pImageActionScriptOutput nil)))
  (if (= self.actionScriptOutputJPanel_pImageActionScriptOutput nil)
    (do
      (set self.actionScriptOutputJPanel_pImageActionScriptOutput nil))))
(fn ImageActionScriptOutput._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (ImageActionScriptOutput._new1 self ...)) (= count 0)
    (do
      (ImageActionScriptOutput._new0 self ...))
    (do
      (error (.. "No constructor of ImageActionScriptOutput takes " (.. count " arguments")))
      (values))))
(fn ImageActionScriptOutput.new [...]
  (var self (setmetatable {} ImageActionScriptOutput))
  (ImageActionScriptOutput._jinit self ...)
  self)
(fn ImageActionScriptOutput._new1 [self node]
  (java_super_init BasicProfileActionScriptOutput self ImageActionScriptOutput.NAME node)
  (ImageActionScriptOutput._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (var actionNode (DomSearchHelper.getNode ImageActionScriptOutputData.NAME (node:getChildNodes)))
  (if (not (rawequal actionNode nil))
    (do
      (var nodeList (actionNode:getChildNodes))
      (for [index 0 (- (nodeList:getLength) 1)]
        (var childNode (nodeList:item index))
        (if (rawequal (or (or (and (< (childNode:getNodeName) ImageActionScriptOutputData.SAVE) (- 1)) (and (> (childNode:getNodeName) ImageActionScriptOutputData.SAVE) 1)) 0) 0)
          (do
            (var booleanString (DomNodeHelper.getTextNodeValue childNode))
            (self:setSaved booleanString)) (rawequal (or (or (and (< (childNode:getNodeName) ImageActionScriptOutputData.DISPLAY) (- 1)) (and (> (childNode:getNodeName) ImageActionScriptOutputData.DISPLAY) 1)) 0) 0)
          (do
            (var booleanString (DomNodeHelper.getTextNodeValue childNode))
            (self:setSaved booleanString)) (rawequal (or (or (and (< (childNode:getNodeName) ImageActionScriptOutputData.TYPES) (- 1)) (and (> (childNode:getNodeName) ImageActionScriptOutputData.TYPES) 1)) 0) 0)
          (do
            (self:setImageTypes (ImageTypes.new childNode)))
          (do
            (error ((. (require "java.lang.Exception") "new") "Action Script Output Unknown Node") 0)))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Action Script Output Node Null") 0)))
  (self:setAllowsChildren false)
  (set self.actionScriptOutputJPanel_pImageActionScriptOutput (ImageActionScriptOutputJPanel.new self))
  self)
(fn ImageActionScriptOutput._new0 [self]
  (java_super_init BasicProfileActionScriptOutput self ImageActionScriptOutput.NAME)
  (ImageActionScriptOutput._init_fields self)
  (self:setImageTypes (ImageTypes.new))
  (self:setAllowsChildren false)
  (set self.actionScriptOutputJPanel_pImageActionScriptOutput (ImageActionScriptOutputJPanel.new self))
  self)
(fn ImageActionScriptOutput.getActionScriptOutputJPanel [self]
  self.actionScriptOutputJPanel_pImageActionScriptOutput)
(java_overload ImageActionScriptOutput "getActionScriptOutputJPanel" 0 nil "")
(fn ImageActionScriptOutput.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put ImageActionScriptOutputData.DISPLAY (tostring (self:isDisplay)))
  (hashMap:put ImageActionScriptOutputData.SAVE (tostring (self:isSaved)))
  (self.logUtil:putF (.. "HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") hashMap))) self "toHashMap()")
  hashMap)
(java_overload ImageActionScriptOutput "toHashMap" 0 nil "")
(fn ImageActionScriptOutput.toXmlNode [self document]
  (var node ((java_super BasicProfileActionScriptOutput "toXmlNode" 1) self document))
  (var newNode (ModDomHelper.createNodeWithValueNodes document ImageActionScriptOutputData.NAME (self:toHashMap)))
  (newNode:appendChild (: (self:getImageTypes) "toXmlNode" document))
  (node:appendChild newNode)
  node)
(do
  (java_overload ImageActionScriptOutput "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn ImageActionScriptOutput.process [self frame]
  (ImageActionScriptOutputProcessor.process self frame)
  (values))
(do
  (java_overload ImageActionScriptOutput "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Long"))
(fn ImageActionScriptOutput.showDialog [self]
  (: (self.actionScriptOutputJPanel_pImageActionScriptOutput:getCapturedImageActionJDialog) "setVisible" true)
  (values))
(java_overload ImageActionScriptOutput "showDialog" 0 nil "")
(fn ImageActionScriptOutput.isSaved [self]
  self.saved_pImageActionScriptOutput)
(java_overload ImageActionScriptOutput "isSaved" 0 nil "")
(fn ImageActionScriptOutput.setSaved [self saved]
  (set self.saved_pImageActionScriptOutput saved))
(do
  (java_overload ImageActionScriptOutput "setSaved" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn ImageActionScriptOutput.isDisplay [self]
  self.display_pImageActionScriptOutput)
(java_overload ImageActionScriptOutput "isDisplay" 0 nil "")
(fn ImageActionScriptOutput.setDisplay [self display]
  (set self.display_pImageActionScriptOutput display))
(do
  (java_overload ImageActionScriptOutput "setDisplay" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn ImageActionScriptOutput.future_toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append " Is Save: ")
  (stringBuffer:appendboolean (self:isSaved))
  (stringBuffer:append " Is Display: ")
  (stringBuffer:appendboolean (self:isDisplay))
  (stringBuffer:append " ")
  (stringBuffer:append ((. (require "allbinary_java") "to_string") (self:getImageTypes)))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload ImageActionScriptOutput "future_toString" 0 nil "")
(fn ImageActionScriptOutput.log [self]
  (self.logUtil:putF (self:future_toString) self "log")
  (values))
(java_overload ImageActionScriptOutput "log" 0 nil "")
(fn ImageActionScriptOutput.getImageTypes [self]
  self.imageTypes_pImageActionScriptOutput)
(java_overload ImageActionScriptOutput "getImageTypes" 0 nil "")
(fn ImageActionScriptOutput.setImageTypes [self imageTypes]
  (set self.imageTypes_pImageActionScriptOutput imageTypes))
(do
  (java_overload ImageActionScriptOutput "setImageTypes" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageTypes")))) "ClassOrInterfaceType:ImageTypes"))
(set ImageActionScriptOutput.NAME "Captures")
ImageActionScriptOutput

