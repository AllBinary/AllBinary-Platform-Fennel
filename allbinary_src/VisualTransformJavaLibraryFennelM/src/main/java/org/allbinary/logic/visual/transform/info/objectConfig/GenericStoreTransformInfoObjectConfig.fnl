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
;; package org.allbinary.logic.visual.transform.info.objectConfig
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GenericStoreTransformInfoObjectConfig {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig" GenericStoreTransformInfoObjectConfig)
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
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Replace (java_lazy "org.allbinary.logic.string.regex.replace.Replace"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var RootTransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.RootTransformInfoData"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoHttp (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttp"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformTemplateFactory (java_lazy "org.allbinary.logic.visual.transform.template.TransformTemplateFactory"))
(var TransformTemplateInterface (java_lazy "org.allbinary.logic.visual.transform.template.TransformTemplateInterface"))
(var TransformTemplateCustomizerUtil (java_lazy "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoObjectConfig (require "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig"))
(var TransformInfoObjectConfigData (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData"))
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
(set GenericStoreTransformInfoObjectConfig.__index GenericStoreTransformInfoObjectConfig)
(set GenericStoreTransformInfoObjectConfig.className "GenericStoreTransformInfoObjectConfig")
(set GenericStoreTransformInfoObjectConfig.javaClassName "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig")
(setmetatable GenericStoreTransformInfoObjectConfig {"__index" TransformInfoObjectConfig})
(fn GenericStoreTransformInfoObjectConfig._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil))))
(fn GenericStoreTransformInfoObjectConfig._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (GenericStoreTransformInfoObjectConfig._new2 self ...)) (= count 3)
    (do
      (GenericStoreTransformInfoObjectConfig._new3 self ...)) (= count 4)
    (do
      (GenericStoreTransformInfoObjectConfig._new4 self ...))
    (do
      (error (.. "No constructor of GenericStoreTransformInfoObjectConfig takes " (.. count " arguments")))
      (values))))
(fn GenericStoreTransformInfoObjectConfig.new [...]
  (var self (setmetatable {} GenericStoreTransformInfoObjectConfig))
  (GenericStoreTransformInfoObjectConfig._jinit self ...)
  self)
(fn GenericStoreTransformInfoObjectConfig._new2 [self abeClientInformation transformInfoInterface]
  (java_super_init TransformInfoObjectConfig self transformInfoInterface)
  (GenericStoreTransformInfoObjectConfig._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  self)
(fn GenericStoreTransformInfoObjectConfig._new3 [self abeClientInformation transformInfoInterface document]
  (java_super_init TransformInfoObjectConfig self transformInfoInterface document)
  (GenericStoreTransformInfoObjectConfig._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (self:setDocument (self:generate (self:toXmlDoc)))
  self)
(fn GenericStoreTransformInfoObjectConfig._new4 [self abeClientInformation transformInfoInterface name type]
  (java_super_init TransformInfoObjectConfig self transformInfoInterface name type)
  (GenericStoreTransformInfoObjectConfig._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (self:setDocument (self:generate (self:toXmlDoc)))
  self)
(fn GenericStoreTransformInfoObjectConfig.generate_j1 [self objectConfigDocument]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "TransformInfo: ")
      (if (not (rawequal (self:getTransformInfoInterface) nil))
        (do
          (stringBuffer:append (: (self:getTransformInfoInterface) "getName")))
        (do
          (stringBuffer:append "No Owner!?#@")))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "generate()")))
  (var transformInfoHttpStoreInterface (self:getTransformInfoInterface))
  (var objectConfigDocumentString (XmlDocumentHelper.toString objectConfigDocument))
  (var replaceHashMap (self:createReplaceHashMap transformInfoHttpStoreInterface objectConfigDocumentString))
  (self:generate objectConfigDocumentString replaceHashMap))
(fn GenericStoreTransformInfoObjectConfig.createReplaceHashMap [self transformInfoHttpStoreInterface objectConfigDocumentString]
  (var storeName (transformInfoHttpStoreInterface:getStoreName))
  (var hashMap (self:createHashMap transformInfoHttpStoreInterface objectConfigDocumentString))
  (var transformInfoObjectConfigData (TransformInfoObjectConfigData.getInstance))
  (hashMap:put (.. ((. (require "allbinary_java") "to_string") transformInfoObjectConfigData.VARKEY) ((. (require "allbinary_java") "to_string") (. (StoreFrontData.getInstance) "NAME"))) storeName)
  (var pageName (: (TransformTemplateCustomizerUtil.getInstance) "getPageNameHack" (: (self:getTransformInfoInterface) "getName") storeName))
  (hashMap:put (.. ((. (require "allbinary_java") "to_string") transformInfoObjectConfigData.VARKEY) ((. (require "allbinary_java") "to_string") (. (TransformInfoData.getInstance) "PARTIAL"))) pageName)
  hashMap)
(do
  (java_overload GenericStoreTransformInfoObjectConfig "createReplaceHashMap" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "TransformInfoHttp"))) (or (= java_a2 nil) (= (type java_a2) "string")))) "ClassOrInterfaceType:TransformInfoHttp,ClassOrInterfaceType:String"))
(fn GenericStoreTransformInfoObjectConfig.createHashMap [self transformInfoHttpStoreInterface objectConfigDocumentString]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var storeName (transformInfoHttpStoreInterface:getStoreName))
  (var propertiesHashMap (transformInfoHttpStoreInterface:getPropertiesHashMap))
  (var templateNameOverride (: (StringUtil.getInstance) "getNonNull" (propertiesHashMap:get (. (TransformInfoData.getInstance) "PARTIAL"))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "TemplateNameOverride: " ((. (require "allbinary_java") "to_string") templateNameOverride)) self "generate()")))
  (var templateNameStringBuffer (StringMaker.new))
  (templateNameStringBuffer:append storeName)
  (templateNameStringBuffer:append templateNameOverride)
  (templateNameStringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (templateNameStringBuffer:append RootTransformInfoData.NAME)
  (var templateNameKey (.. ((. (require "allbinary_java") "to_string") (. (TransformInfoObjectConfigData.getInstance) "VARKEY")) ((. (require "allbinary_java") "to_string") (. (TransformInfoData.getInstance) "OWNER"))))
  (if (not (rawequal (- (or (string.find objectConfigDocumentString templateNameKey 1 true) 0) 1) (- 1)))
    (do
      (var templateInterface (: (TransformTemplateFactory.getInstance) "getInstance" self.abeClientInformation ((. (require "allbinary_java") "to_string") templateNameStringBuffer) (transformInfoHttpStoreInterface:getPropertiesHashMap) (transformInfoHttpStoreInterface:getPageContext)))
      (var selectedTemplate (templateInterface:getName))
      (hashMap:put templateNameKey selectedTemplate)))
  hashMap)
(do
  (java_overload GenericStoreTransformInfoObjectConfig "createHashMap" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "TransformInfoHttp"))) (or (= java_a2 nil) (= (type java_a2) "string")))) "ClassOrInterfaceType:TransformInfoHttp,ClassOrInterfaceType:String"))
(fn GenericStoreTransformInfoObjectConfig.generate_j2 [self objectConfigDocumentString hashMap]
  (var replace (Replace.new hashMap))
  (var newObjectConfigDocument (DomDocumentHelper.create (replace:all objectConfigDocumentString)))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Final ObjectConfig: " ((. (require "allbinary_java") "to_string") (XmlDocumentHelper.toString newObjectConfigDocument))) self "generate()")))
  newObjectConfigDocument)
(fn GenericStoreTransformInfoObjectConfig.generate [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:generate_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:generate_j2 ...))
        (do
          (var parent (. (getmetatable GenericStoreTransformInfoObjectConfig) "__index"))
          (if parent.generate
            (do
              (parent.generate self ...))
            (do
              (error (.. "No method generate takes " (.. count " arguments")))
              (values))))))))
(set GenericStoreTransformInfoObjectConfig.generate__jdispatcher GenericStoreTransformInfoObjectConfig.generate)
GenericStoreTransformInfoObjectConfig

