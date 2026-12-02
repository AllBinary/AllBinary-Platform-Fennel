;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; II
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.transform.template.customizer.includes.meta
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MetasValidation {})
(tset package.loaded "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetasValidation" MetasValidation)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Validation (require "org.allbinary.logic.control.validate.Validation"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var HtmlMetaAttributeDataFactory (java_lazy "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory"))
(var HtmlMetaAttributeValuesData (java_lazy "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData"))
(var HtmlMetasData (java_lazy "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetasData"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var MetaValidation (java_lazy "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation"))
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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set MetasValidation.__index MetasValidation)
(set MetasValidation.className "MetasValidation")
(set MetasValidation.javaClassName "org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetasValidation")
(setmetatable MetasValidation {"__index" Validation})
(set MetasValidation.java_implements " DomNodeInterface ")
(do
  (set MetasValidation.java_interfaces (fn []
      [DomNodeInterface])))
(fn MetasValidation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.storeFrontInterface nil)
    (do
      (set self.storeFrontInterface nil)))
  (if (= self.metaValidationVector nil)
    (do
      (set self.metaValidationVector nil))))
(fn MetasValidation._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (MetasValidation._new1 self ...))
    (do
      (error (.. "No constructor of MetasValidation takes " (.. count " arguments")))
      (values))))
(fn MetasValidation.new [...]
  (var self (setmetatable {} MetasValidation))
  (MetasValidation._jinit self ...)
  self)
(fn MetasValidation._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (= (type java_a1) "string")))
    (do
      (MetasValidation._new1_1 self ...))
    (do
      (MetasValidation._new1_2 self ...))))
(fn MetasValidation._new1_1 [self storeName]
  (java_super_init Validation self)
  (MetasValidation._init_fields self)
  (set self.storeFrontInterface (StoreFrontFactory.getInstance storeName))
  (set self.metaValidationVector (BasicArrayListD.new))
  (var contentValue (.. ((. (require "allbinary_java") "to_string") (self.storeFrontInterface:getName)) ((. (require "allbinary_java") "to_string") " E-Commerce Site")))
  (var keywordsMetaValidation (MetaValidation.new (. (HtmlMetaAttributeDataFactory.getInstance) "NAME") "Keywords" (. (HtmlMetaAttributeValuesData.getInstance) "KEYWORDS") contentValue))
  (var abstractMetaValidation (MetaValidation.new (. (HtmlMetaAttributeDataFactory.getInstance) "NAME") "Abstract" (. (HtmlMetaAttributeValuesData.getInstance) "ABSTRACT") contentValue))
  (var descriptionMetaValidation (MetaValidation.new (. (HtmlMetaAttributeDataFactory.getInstance) "NAME") "Description" (. (HtmlMetaAttributeValuesData.getInstance) "DESCRIPTION") contentValue))
  (self.metaValidationVector:add keywordsMetaValidation)
  (self.metaValidationVector:add abstractMetaValidation)
  (self.metaValidationVector:add descriptionMetaValidation)
  self)
(fn MetasValidation._new1_2 [self document]
  (java_super_init Validation self)
  (MetasValidation._init_fields self)
  (error ((. (require "java.lang.Exception") "new") (. (CommonStrings.getInstance) "NOT_IMPLEMENTED")) 0)
  self)
(fn MetasValidation.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var valid true)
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
(java_overload MetasValidation "isValid" 0)
(fn MetasValidation.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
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
(java_overload MetasValidation "validationInfo" 0)
(fn MetasValidation.toValidationInfoDoc [self]
  nil)
(java_overload MetasValidation "toValidationInfoDoc" 0)
(fn MetasValidation.toValidationInfoNode [self document]
  nil)
(do
  (java_overload MetasValidation "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn MetasValidation.toXmlNode [self document]
  (var node (document:createElement (. (HtmlMetasData.getInstance) "NAME")))
  (var metaArray (self.metaValidationVector:toArrayType (java_new_array nil (self.metaValidationVector:size))))
  (var size (or metaArray.n (length metaArray)))
  (for [i 0 (- size 1)]
    (var metaValidation (. metaArray (+ i 1)))
    (node:appendChild (metaValidation:toXmlNode document)))
  node)
(do
  (java_overload MetasValidation "toXmlNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
MetasValidation

