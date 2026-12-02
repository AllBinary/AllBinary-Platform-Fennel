;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 leIIgal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.transform.template.customizer.bodies.title
(var TitleBodyValidation {})
(tset package.loaded "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation" TitleBodyValidation)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var DomData (java_lazy "org.allbinary.data.tree.dom.DomData"))
(var DomNodeHelper (java_lazy "org.allbinary.data.tree.dom.DomNodeHelper"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlData (java_lazy "org.allbinary.logic.communication.sql.AbSqlData"))
(var Validation (require "org.allbinary.logic.control.validate.Validation"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var BodyData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData"))
(var TitleData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData"))
(var TitleNotRequiredValidation (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleNotRequiredValidation"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set TitleBodyValidation.__index TitleBodyValidation)
(set TitleBodyValidation.className "TitleBodyValidation")
(set TitleBodyValidation.javaClassName "org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation")
(setmetatable TitleBodyValidation {"__index" Validation})
(set TitleBodyValidation.java_implements " DomNodeInterface ")
(do
  (set TitleBodyValidation.java_interfaces (fn []
      [DomNodeInterface])))
(fn TitleBodyValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.body nil)
    (do
      (set self.body nil)))
  (if (= self.titleValidation nil)
    (do
      (set self.titleValidation nil))))
(fn TitleBodyValidation._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (TitleBodyValidation._new0 self ...)) (= count 1)
    (do
      (TitleBodyValidation._new1 self ...))
    (do
      (error (.. "No constructor of TitleBodyValidation takes " (.. count " arguments")))
      (values))))
(fn TitleBodyValidation.new [...]
  (var self (setmetatable {} TitleBodyValidation))
  (TitleBodyValidation._jinit self ...)
  self)
(fn TitleBodyValidation._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Document")))
    (do
      (TitleBodyValidation._new1_1 self ...))
    (do
      (TitleBodyValidation._new1_2 self ...))))
(fn TitleBodyValidation._new0 [self]
  (java_super_init Validation self)
  (TitleBodyValidation._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)))
  (var stringUtil (StringUtil.getInstance))
  (set self.body stringUtil.EMPTY_STRING)
  (set self.titleValidation (TitleNotRequiredValidation.new))
  self)
(fn TitleBodyValidation._new1_1 [self document]
  (java_super_init Validation self)
  (TitleBodyValidation._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF self.commonStrings.CONSTRUCTOR self "Constructor(document)")))
  (var nodeList (document:getElementsByTagName (. (BodyData.getInstance) "NAME")))
  (for [index 0 (- (nodeList:getLength) 1)]
    (var aBodyNode (nodeList:item index))
    (var aBodyValueNode (DomSearchHelper.getNode DomData.VALUE (aBodyNode:getChildNodes)))
    (set self.body (DomNodeHelper.getTextNodeValue aBodyValueNode))
    (var titleNode (DomSearchHelper.getNode (. (TitleData.getInstance) "NAME") (aBodyNode:getChildNodes)))
    (set self.titleValidation (TitleNotRequiredValidation.new titleNode))
    (if (> index 1)
      (do
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
          (do
            (self.logUtil:putF "To Many Body Nodes" self self.commonStrings.CONSTRUCTOR))))))
  self)
(fn TitleBodyValidation._new1_2 [self hashMap]
  (java_super_init Validation self)
  (TitleBodyValidation._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF self.commonStrings.START self "Constructor(hashmap)")))
  (self:getFormData hashMap)
  self)
(fn TitleBodyValidation.getFormData [self hashMap]
  (set self.body (hashMap:get (. (BodyData.getInstance) "NAME")))
  (set self.titleValidation (TitleNotRequiredValidation.new hashMap)))
(do
  (java_overload TitleBodyValidation "getFormData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn TitleBodyValidation.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var isValid true)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF "TitleBodyValidation" self self.commonStrings.IS_VALID)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidNotRequired" self.body (. (BodyData.getInstance) "MIN") AbSqlData.MAXBLOB)))
        (do
          (set isValid false)))
      (if (not (pick-values 1 (self.titleValidation:isValid)))
        (do
          (set isValid false)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TitleBodyValidation: ") ((. (require "allbinary_java") "to_string") isValid)) self self.commonStrings.IS_VALID)))
      (do
        (values "__jreturn" isValid)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to validate form" self self.commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TitleBodyValidation "isValid" 0)
(fn TitleBodyValidation.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (do
        (stringBuffer:append "Error: Data submitted is < ")
        (stringBuffer:appendint (java_int (. (BodyData.getInstance) "MIN")))
        (stringBuffer:append " or > ")
        (stringBuffer:appendint (java_int AbSqlData.MAXBLOB)))
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
      "Error Validating Form")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TitleBodyValidation "validationInfo" 0)
(fn TitleBodyValidation.toValidationInfoDoc [self]
  nil)
(java_overload TitleBodyValidation "toValidationInfoDoc" 0)
(fn TitleBodyValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload TitleBodyValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn TitleBodyValidation.toXmlNode [self document]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Title Body: ") ((. (require "allbinary_java") "to_string") self.body)) self "toXmlNode(document)")))
  (var node (ModDomHelper.createNameValueNodes document (. (BodyData.getInstance) "NAME") self.body))
  (node:appendChild (self.titleValidation:toXmlNode document))
  node)
(do
  (java_overload TitleBodyValidation "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
TitleBodyValidation

