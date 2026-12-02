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
;; package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
(var HeadingValidation {})
(tset package.loaded "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation" HeadingValidation)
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
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Validation (require "org.allbinary.logic.control.validate.Validation"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogoData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData"))
(var LogoValidation (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation"))
(var TitleData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData"))
(var TitleValidation (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleValidation"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var HeadingData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingData"))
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
(set HeadingValidation.__index HeadingValidation)
(set HeadingValidation.className "HeadingValidation")
(set HeadingValidation.javaClassName "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation")
(setmetatable HeadingValidation {"__index" Validation})
(set HeadingValidation.java_implements " DomNodeInterface ")
(do
  (set HeadingValidation.java_interfaces (fn []
      [DomNodeInterface])))
(fn HeadingValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.title nil)
    (do
      (set self.title nil)))
  (if (= self.logo nil)
    (do
      (set self.logo nil))))
(fn HeadingValidation._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (HeadingValidation._new0 self ...)) (= count 1)
    (do
      (HeadingValidation._new1 self ...))
    (do
      (error (.. "No constructor of HeadingValidation takes " (.. count " arguments")))
      (values))))
(fn HeadingValidation.new [...]
  (var self (setmetatable {} HeadingValidation))
  (HeadingValidation._jinit self ...)
  self)
(fn HeadingValidation._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Document")))
    (do
      (HeadingValidation._new1_1 self ...))
    (do
      (HeadingValidation._new1_2 self ...))))
(fn HeadingValidation._new0 [self]
  (java_super_init Validation self)
  (HeadingValidation._init_fields self)
  (set self.title (TitleValidation.new))
  (set self.logo (LogoValidation.new))
  self)
(fn HeadingValidation._new1_1 [self document]
  (java_super_init Validation self)
  (HeadingValidation._init_fields self)
  (var headingNodeList (document:getElementsByTagName HeadingData.NAME))
  (var titleNode (DomSearchHelper.getNode (. (TitleData.getInstance) "NAME") (: (headingNodeList:item 0) "getChildNodes")))
  (var logoNode (DomSearchHelper.getNode (. (LogoData.getInstance) "NAME") (: (headingNodeList:item 0) "getChildNodes")))
  (set self.title (TitleValidation.new titleNode))
  (set self.logo (LogoValidation.new logoNode))
  self)
(fn HeadingValidation._new1_2 [self hashMap]
  (java_super_init Validation self)
  (HeadingValidation._init_fields self)
  (self:getFormData hashMap)
  self)
(fn HeadingValidation.getFormData [self hashMap]
  (set self.title (TitleValidation.new hashMap))
  (set self.logo (LogoValidation.new hashMap)))
(do
  (java_overload HeadingValidation "getFormData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn HeadingValidation.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var valid true)
      (var titleValid true)
      (var logoValid true)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF self.commonStrings.START self self.commonStrings.IS_VALID)))
      (if (not (pick-values 1 (self.title:isValid)))
        (do
          (set titleValid false)))
      (if (not (pick-values 1 (self.logo:isValid)))
        (do
          (set logoValid false))
        (do
          (self.logo:processLogoFile)))
      (if (and (not titleValid) (not logoValid))
        (do
          (set valid false)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "HeadingValidation: ") ((. (require "allbinary_java") "to_string") valid)) self self.commonStrings.IS_VALID)))
      (do
        (values "__jreturn" valid)))))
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
(java_overload HeadingValidation "isValid" 0)
(fn HeadingValidation.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var valid true)
      (var titleValid true)
      (var logoValid true)
      (var stringBuffer (StringMaker.new))
      (if (not (pick-values 1 (self.title:isValid)))
        (do
          (set titleValid false)))
      (if (not (pick-values 1 (self.logo:isValid)))
        (do
          (set logoValid false)))
      (if (and (not titleValid) (not logoValid))
        (do
          (set valid false)))
      (if (not valid)
        (do
          (stringBuffer:append "Include a title and/or logo for the header.")))
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
      "Error Validating Form")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload HeadingValidation "validationInfo" 0)
(fn HeadingValidation.toValidationInfoDoc [self]
  nil)
(java_overload HeadingValidation "toValidationInfoDoc" 0)
(fn HeadingValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload HeadingValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn HeadingValidation.toXmlNode [self document]
  (var node (document:createElement HeadingData.NAME))
  (node:appendChild (self.logo:toXmlNode document))
  (node:appendChild (self.title:toXmlNode document))
  node)
(do
  (java_overload HeadingValidation "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
HeadingValidation

