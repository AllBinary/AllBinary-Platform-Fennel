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
;; package views.business.context.modules.storefront.customizer.generic.page
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PageValidationView {})
(tset package.loaded "views.business.context.modules.storefront.customizer.generic.page.PageValidationView" PageValidationView)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var TransformInfoEntity (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntity"))
(var TransformInfoEntityBuilder (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var TransformInfo (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfo"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoObjectConfigInterface (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface"))
(var PageValidation (java_lazy "org.allbinary.logic.visual.transform.template.customizer.page.PageValidation"))
(var TitleData (java_lazy "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var CustomizerUtil (java_lazy "views.business.context.modules.storefront.customizer.CustomizerUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var PageView (require "views.business.context.modules.storefront.customizer.generic.page.PageView"))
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
(set PageValidationView.__index PageValidationView)
(set PageValidationView.className "PageValidationView")
(set PageValidationView.javaClassName "views.business.context.modules.storefront.customizer.generic.page.PageValidationView")
(setmetatable PageValidationView {"__index" PageView})
(set PageValidationView.java_implements " ValidationComponentInterface ")
(do
  (set PageValidationView.java_interfaces (fn []
      [ValidationComponentInterface])))
(fn PageValidationView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn PageValidationView._jinit [self transformInfoInterface]
  (java_super_init PageView self transformInfoInterface)
  (PageValidationView._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "View Name: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "PageViewValidation()")))
  self)
(fn PageValidationView.new [...]
  (var self (setmetatable {} PageValidationView))
  (PageValidationView._jinit self ...)
  self)
(fn PageValidationView.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var isValid true)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF self.commonStrings.START self self.commonStrings.IS_VALID)))
      (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
      (var pageObjectConfigInterface (: (self:getTransformInfoInterface) "getObjectConfigInterface"))
      (var allViewsToBeModifiedVector (pageObjectConfigInterface:getGroupTransforms))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Views To Be Modified: ") ((. (require "allbinary_java") "to_string") (allViewsToBeModifiedVector:size))) self "get(transformInfoInterface)")))
      (var size (allViewsToBeModifiedVector:size))
      (for [index 0 (- size 1)]
        (var transformInfoInterface (allViewsToBeModifiedVector:get index))
        (var viewNameOfViewToBeModified (transformInfoInterface:getName))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
          (do
            (var stringBuffer (StringMaker.new))
            (stringBuffer:append (: (self:getTransformInfoInterface) "getName"))
            (stringBuffer:append " is modifying view: ")
            (stringBuffer:append viewNameOfViewToBeModified)
            (self.logUtil:putF (tostring stringBuffer) self "insert()")))
        (var httpTransformInfoInterface (self:getTransformInfoInterface))
        (var specifiedTransformInfoInterface (transformInfoEntityInterface:get viewNameOfViewToBeModified (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
          (do
            (var stringBuffer (StringMaker.new))
            (stringBuffer:append (: (self:getTransformInfoInterface) "getName"))
            (stringBuffer:append " is adding data to view: ")
            (stringBuffer:append viewNameOfViewToBeModified)
            (self.logUtil:putF (tostring stringBuffer) self "insert()")))
        (var hashMap (: (StdUtil.getInstance) "createHashMap"))
        (var title (: (specifiedTransformInfoInterface:getName) "substring" (: (: (self:getTransformInfoInterface) "getStoreName") "length")))
        (if (rawequal (or (or (and (< title "index") (- 1)) (and (> title "index") 1)) 0) 0)
          (do
            (hashMap:put (. (TitleData.getInstance) "TEXT") (.. ((. (require "allbinary_java") "to_string") (: (self:getTransformInfoInterface) "getStoreName")) ((. (require "allbinary_java") "to_string") " - Home Page"))))
          (do
            (hashMap:put (. (TitleData.getInstance) "TEXT") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (: (self:getTransformInfoInterface) "getStoreName")) ((. (require "allbinary_java") "to_string") " -"))) ((. (require "allbinary_java") "to_string") title)))))
        (var pageValidation (PageValidation.new hashMap))
        (if (rawequal (pageValidation:isValid) false)
          (do
            (set isValid false)))
        (if (rawequal isValid true)
          (do
            (var document (DomDocumentHelper.create))
            (document:appendChild (pageValidation:toXmlNode document))
            (var documentString (XmlDocumentHelper.toString document))
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
              (do
                (var stringBuffer (StringMaker.new))
                (stringBuffer:append viewNameOfViewToBeModified)
                (stringBuffer:append " is changing data in ")
                (stringBuffer:append (tostring (specifiedTransformInfoInterface:getDataFilePath)))
                (stringBuffer:append " to the following data:\n")
                (stringBuffer:append documentString)
                (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.IS_VALID)))
            (: (CustomizerUtil.getInstance) "write" specifiedTransformInfoInterface documentString))))
      (do
        (values "__jreturn" isValid)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Failed to validate" self self.commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PageValidationView "isValid" 0)
(fn PageValidationView.validationInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (var transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
      (var objectConfig (: (self:getTransformInfoInterface) "getObjectConfigInterface"))
      (var httpTransformInfoInterface (self:getTransformInfoInterface))
      (var allViewsToBeModifiedVector (objectConfig:getGroupTransforms))
      (var size (allViewsToBeModifiedVector:size))
      (for [index 0 (- size 1)]
        (var transformInfoInterface (allViewsToBeModifiedVector:get index))
        (var viewNameOfViewToBeModified (transformInfoInterface:getName))
        (var specifiedTransformInfoInterface (transformInfoEntityInterface:get viewNameOfViewToBeModified (httpTransformInfoInterface:getPropertiesHashMap) (httpTransformInfoInterface:getPageContext)))
        (var hashMap (: (StdUtil.getInstance) "createHashMap"))
        (var title (: (specifiedTransformInfoInterface:getName) "substring" (: (: (self:getTransformInfoInterface) "getStoreName") "length")))
        (if (rawequal (or (or (and (< title "index") (- 1)) (and (> title "index") 1)) 0) 0)
          (do
            (hashMap:put (. (TitleData.getInstance) "TEXT") (.. ((. (require "allbinary_java") "to_string") (: (self:getTransformInfoInterface) "getStoreName")) ((. (require "allbinary_java") "to_string") " - Home Page"))))
          (do
            (hashMap:put (. (TitleData.getInstance) "TEXT") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (: (self:getTransformInfoInterface) "getStoreName")) ((. (require "allbinary_java") "to_string") " -"))) ((. (require "allbinary_java") "to_string") title)))))
        (var pageValidation (PageValidation.new hashMap))
        (if (rawequal (pageValidation:isValid) false)
          (do
            (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") "TransformInfo Name for PageValidation:") ((. (require "allbinary_java") "to_string") (specifiedTransformInfoInterface:getName))))
            (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") "PageValidation:") ((. (require "allbinary_java") "to_string") hashMap)))
            (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") "PageValidation Info:") ((. (require "allbinary_java") "to_string") (pageValidation:validationInfo)))))))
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
      "An auto generated page name was invalid.")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload PageValidationView "validationInfo" 0)
(fn PageValidationView.toValidationInfoDoc [self]
  nil)
(java_overload PageValidationView "toValidationInfoDoc" 0)
(fn PageValidationView.toValidationInfoNode [self document]
  nil)
(do
  (java_overload PageValidationView "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn PageValidationView.getTransformInfoInterface [self]
  ((java_super PageView "getTransformInfoInterface" 0) self))
(java_overload PageValidationView "getTransformInfoInterface" 0)
PageValidationView

