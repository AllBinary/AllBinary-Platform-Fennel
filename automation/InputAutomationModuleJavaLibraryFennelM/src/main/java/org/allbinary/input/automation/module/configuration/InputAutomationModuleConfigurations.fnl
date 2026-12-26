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
;; package org.allbinary.input.automation.module.configuration
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InputAutomationModuleConfigurations {})
(tset package.loaded "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations" InputAutomationModuleConfigurations)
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
(var File (java_lazy "java.io.File"))
(var FileInputStream (java_lazy "java.io.FileInputStream"))
(var HashMap (java_lazy "java.util.HashMap"))
(var List (java_lazy "java.util.List"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var InputAutomationModuleData (java_lazy "org.allbinary.input.automation.module.InputAutomationModuleData"))
(var NewInputAutomationModulesData (java_lazy "org.allbinary.input.automation.module.NewInputAutomationModulesData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var InputAutomationModuleConfiguration (java_lazy "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration"))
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
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
(set InputAutomationModuleConfigurations.__index InputAutomationModuleConfigurations)
(set InputAutomationModuleConfigurations.className "InputAutomationModuleConfigurations")
(set InputAutomationModuleConfigurations.javaClassName "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations")
(fn InputAutomationModuleConfigurations._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.hashMap_pInputAutomationModuleConfigurations nil)
    (do
      (set self.hashMap_pInputAutomationModuleConfigurations nil))))
(fn InputAutomationModuleConfigurations._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (InputAutomationModuleConfigurations._new2 self ...)) (= count 1)
    (do
      (InputAutomationModuleConfigurations._new1 self ...)) (= count 0)
    (do
      (InputAutomationModuleConfigurations._new0 self ...))
    (do
      (error (.. "No constructor of InputAutomationModuleConfigurations takes " (.. count " arguments")))
      (values))))
(fn InputAutomationModuleConfigurations.new [...]
  (var self (setmetatable {} InputAutomationModuleConfigurations))
  (InputAutomationModuleConfigurations._jinit self ...)
  self)
(fn InputAutomationModuleConfigurations._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (java_is java_a2 "File")))
    (do
      (InputAutomationModuleConfigurations._new2_1 self ...))
    (do
      (InputAutomationModuleConfigurations._new2_2 self ...))))
(fn InputAutomationModuleConfigurations._new2_1 [self abeClientInformation file]
  (InputAutomationModuleConfigurations._init_fields self)
  (self:setHashMap (HashMap.new))
  (var bytes (java_typed_array "B" (java_new_array 0 100000)))
  (var idFile (FileInputStream.new file))
  (var length_jf (idFile:read bytes))
  (var data ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) bytes))
  (var endIndex (data:lastIndexOf ">"))
  (var document (DomDocumentHelper.create (string.sub data (+ 0 1) (- (band (+ (+ endIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (var nodeList (document:getElementsByTagName NewInputAutomationModulesData.NAME))
  (if (> (nodeList:getLength) 0)
    (do
      (var nameNodeList (document:getElementsByTagName InputAutomationModuleData.NAME))
      (self.logUtil:putF (.. "Number Of Module(s) Specified: " ((. (require "allbinary_java") "to_string") (nameNodeList:getLength))) self "Contructor")
      (do
        (var index 0)
        (while (< index (nameNodeList:getLength))
          (var node (nameNodeList:item index))
          (self:add (InputAutomationModuleConfiguration.new abeClientInformation node))
          (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
  self)
(fn InputAutomationModuleConfigurations._new2_2 [self abeClientInformation document]
  (InputAutomationModuleConfigurations._init_fields self)
  (self:setHashMap (HashMap.new))
  (var nameNodeList (document:getElementsByTagName InputAutomationModuleData.NAME))
  (self.logUtil:putF (.. "Number Of Module(s) Specified: " ((. (require "allbinary_java") "to_string") (nameNodeList:getLength))) self "Contructor")
  (do
    (var index 0)
    (while (< index (nameNodeList:getLength))
      (var node (nameNodeList:item index))
      (self:add (InputAutomationModuleConfiguration.new abeClientInformation node))
      (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  self)
(fn InputAutomationModuleConfigurations._new1 [self inputAutomationModuleConfigurationList]
  (InputAutomationModuleConfigurations._init_fields self)
  (self:setHashMap (HashMap.new))
  (var size (inputAutomationModuleConfigurationList:size))
  (var inputAutomationModuleConfiguration nil)
  (for [index 0 (- size 1)]
    (set inputAutomationModuleConfiguration (inputAutomationModuleConfigurationList:get index))
    (self:add inputAutomationModuleConfiguration))
  self)
(fn InputAutomationModuleConfigurations._new0 [self]
  (InputAutomationModuleConfigurations._init_fields self)
  (self:setHashMap (HashMap.new))
  self)
(fn InputAutomationModuleConfigurations.add [self inputAutomationModuleConfiguration]
  (: (self:getHashMap) "put" (inputAutomationModuleConfiguration:getClassName) inputAutomationModuleConfiguration)
  (values))
(fn InputAutomationModuleConfigurations.remove [self inputAutomationModuleConfiguration]
  (: (self:getHashMap) "remove" (inputAutomationModuleConfiguration:getClassName))
  (values))
(fn InputAutomationModuleConfigurations.getHashMap [self]
  self.hashMap_pInputAutomationModuleConfigurations)
(fn InputAutomationModuleConfigurations.setHashMap [self hashMap]
  (set self.hashMap_pInputAutomationModuleConfigurations hashMap))
InputAutomationModuleConfigurations

