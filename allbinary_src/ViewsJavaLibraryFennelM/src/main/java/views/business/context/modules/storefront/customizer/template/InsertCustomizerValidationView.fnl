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
;; package views.business.context.modules.storefront.customizer.template
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InsertCustomizerValidationView {})
(tset package.loaded "views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView" InsertCustomizerValidationView)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TransformInfoEntityBuilder (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder"))
(var RequestParams (java_lazy "org.allbinary.logic.communication.http.request.RequestParams"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformFactory (java_lazy "org.allbinary.logic.visual.transform.TransformFactory"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var GeneratorTransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData"))
(var TransformInfo (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfo"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfosData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfosData"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var HttpStoreComponentView (require "views.business.context.modules.storefront.HttpStoreComponentView"))
(var InsertTemplateCustomizerTransformInfoObjectConfig (java_lazy "views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig"))
(var NoTemplateTransformInfoObjectConfig (java_lazy "views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ValidationOnlyTempUtil (java_lazy "views.ValidationOnlyTempUtil"))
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
        (var jf_ret_15 false)
        (var jf_val_15 nil)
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
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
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
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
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
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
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
(set InsertCustomizerValidationView.__index InsertCustomizerValidationView)
(set InsertCustomizerValidationView.className "InsertCustomizerValidationView")
(set InsertCustomizerValidationView.javaClassName "views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView")
(setmetatable InsertCustomizerValidationView {"__index" HttpStoreComponentView})
(set InsertCustomizerValidationView.java_implements " ValidationComponentInterface ")
(do
  (set InsertCustomizerValidationView.java_interfaces (fn []
      [ValidationComponentInterface])))
(fn InsertCustomizerValidationView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.viewName nil)
    (do
      (set self.viewName nil))))
(fn InsertCustomizerValidationView._jinit [self transformInfoInterface]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (InsertCustomizerValidationView._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "View Name: " ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self self.commonStrings.CONSTRUCTOR)))
  (var requestHashMap (: (RequestParams.new (self:getPageContext)) "toHashMap"))
  (set self.viewName (requestHashMap:get (. (TransformInfoData.getInstance) "NAME")))
  self)
(fn InsertCustomizerValidationView.new [...]
  (var self (setmetatable {} InsertCustomizerValidationView))
  (InsertCustomizerValidationView._jinit self ...)
  self)
(fn InsertCustomizerValidationView.isValid [self]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF "Started Validation" self self.commonStrings.IS_VALID)))
      (var isValid true)
      (if (: (StringValidationUtil.getInstance) "isEmpty" self.viewName)
        (do
          (set isValid false))
        (do
          (var objectConfig (NoTemplateTransformInfoObjectConfig.new (self:getTransformInfoInterface) (: (: (self:getTransformInfoInterface) "getObjectConfigInterface") "toXmlDoc")))
          (var componentVector (objectConfig:getGroupTransforms))
          (var size (componentVector:size))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "Pointing ")
              (stringBuffer:appendint (componentVector:size))
              (stringBuffer:append " Components")
              (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
          (for [index 0 (- size 1)]
            (var transformInfo (componentVector:get index))
            (var transformInfoName (transformInfo:getName))
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
              (do
                (self.logUtil:putF (.. "Setting Template Component with ViewName: " ((. (require "allbinary_java") "to_string") transformInfoName)) self self.commonStrings.IS_VALID)))
            (var componentInterface (: (TransformFactory.getInstance) "getInstance" self.abeClientInformation transformInfoName (self:getTransformInfoInterface)))
            (var templateViewObjectConfig (InsertTemplateCustomizerTransformInfoObjectConfig.new (componentInterface:getTransformInfoInterface) (: (: (componentInterface:getTransformInfoInterface) "getObjectConfigInterface") "toXmlDoc")))
            (var storeName (: (self:getTransformInfoInterface) "getStoreName"))
            (var endIndex (- (band (+ (+ (- (or (string.find self.viewName storeName 1 true) 0) 1) (length storeName)) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (var storePrepend (string.sub self.viewName (+ 0 1) endIndex))
            (var viewNamePostfix (string.sub self.viewName (+ endIndex 1) (length self.viewName)))
            (var newViewNameStringBuffer (StringMaker.new))
            (newViewNameStringBuffer:append storePrepend)
            (var commonSeps (CommonSeps.getInstance))
            (var transformInfosData (TransformInfosData.getInstance))
            (if (>= (- (or (string.find transformInfoName transformInfosData.SMALL_PREVIEW 1 true) 0) 1) 0)
              (do
                (newViewNameStringBuffer:append commonSeps.SPACE)
                (newViewNameStringBuffer:append transformInfosData.SMALL_PREVIEW)) (>= (- (or (string.find transformInfoName transformInfosData.PREVIEW 1 true) 0) 1) 0)
              (do
                (newViewNameStringBuffer:append commonSeps.SPACE)
                (newViewNameStringBuffer:append transformInfosData.PREVIEW)))
            (newViewNameStringBuffer:append commonSeps.SPACE)
            (newViewNameStringBuffer:append viewNamePostfix)
            (if (>= (- (or (string.find transformInfoName GeneratorTransformInfoData.NAME 1 true) 0) 1) 0)
              (do
                (newViewNameStringBuffer:append commonSeps.SPACE)
                (newViewNameStringBuffer:append GeneratorTransformInfoData.NAME)))
            (var newViewName ((. (require "allbinary_java") "to_string") newViewNameStringBuffer))
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
              (do
                (var stringBuffer (StringMaker.new))
                (stringBuffer:append "Template Component: ")
                (stringBuffer:append transformInfoName)
                (stringBuffer:append "\n Now Pointing To View Name: ")
                (stringBuffer:append newViewName)
                (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
            (: templateViewObjectConfig "set" newViewName)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
              (do
                (var stringBuffer (StringMaker.new))
                (stringBuffer:append "Template Component: ")
                (stringBuffer:append transformInfoName)
                (stringBuffer:append "\n with ObjectConfig: ")
                (stringBuffer:append ((. (require "allbinary_java") "to_string") templateViewObjectConfig))
                (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
            (: (componentInterface:getTransformInfoInterface) "setObjectConfigInterface" templateViewObjectConfig)
            (var updatedTransformInfoHashMap (: (componentInterface:getTransformInfoInterface) "toHashMap"))
            (: (TransformInfoEntityBuilder.getInstance) "update" updatedTransformInfoHashMap))))
      (do
        (values "__jreturn" isValid)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put "Failed to validate" self self.commonStrings.IS_VALID e)))
          (set jf_ret_35 true) (set jf_val_35 false)))))
  (if jf_ret_35 jf_val_35
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload InsertCustomizerValidationView "isValid" 0 nil "")
(fn InsertCustomizerValidationView.validationInfo [self]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Error: Template Name Is Empty.")
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") stringBuffer))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
          (set jf_ret_38 true) (set jf_val_38 "Error Getting Validation Info")))))
  (if jf_ret_38 jf_val_38
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload InsertCustomizerValidationView "validationInfo" 0 nil "")
(fn InsertCustomizerValidationView.toValidationInfoDoc [self]
  nil)
(java_overload InsertCustomizerValidationView "toValidationInfoDoc" 0 nil "")
(fn InsertCustomizerValidationView.toValidationInfoNode [self document]
  nil)
(do
  (java_overload InsertCustomizerValidationView "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn InsertCustomizerValidationView.view [self]
  (: (ValidationOnlyTempUtil.getInstance) "view" self))
(java_overload InsertCustomizerValidationView "view" 0 nil "")
(fn InsertCustomizerValidationView.getTransformInfoInterface [self]
  ((java_super HttpStoreComponentView "getTransformInfoInterface" 0) self))
(java_overload InsertCustomizerValidationView "getTransformInfoInterface" 0 nil "")
InsertCustomizerValidationView

