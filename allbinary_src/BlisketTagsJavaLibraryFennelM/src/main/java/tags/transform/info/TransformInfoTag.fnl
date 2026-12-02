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
;; package tags.transform.info
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TransformInfoTag {})
(tset package.loaded "tags.transform.info.TransformInfoTag" TransformInfoTag)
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
(var JspTagException (java_lazy "javax.servlet.jsp.JspTagException"))
(var TagHelperFactoryInterface (java_lazy "admin.taghelpers.TagHelperFactoryInterface"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var AbResponseHandler (java_lazy "org.allbinary.logic.communication.http.request.AbResponseHandler"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var OutputTypeData (java_lazy "org.allbinary.logic.io.OutputTypeData"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoRequestHelperFactory (java_lazy "taghelpers.transform.info.TransformInfoRequestHelperFactory"))
(var ModifyTag (require "tags.ModifyTag"))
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
(set TransformInfoTag.__index TransformInfoTag)
(set TransformInfoTag.className "TransformInfoTag")
(set TransformInfoTag.javaClassName "tags.transform.info.TransformInfoTag")
(setmetatable TransformInfoTag {"__index" ModifyTag})
(fn TransformInfoTag._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.objectFile nil)
    (do
      (set self.objectFile nil)))
  (if (= self.anyType nil)
    (do
      (set self.anyType nil)))
  (if (= self.objectConfigFile nil)
    (do
      (set self.objectConfigFile nil)))
  (if (= self.objectConfig nil)
    (do
      (set self.objectConfig nil)))
  (if (= self.templateFile nil)
    (do
      (set self.templateFile nil)))
  (if (= self.template nil)
    (do
      (set self.template nil)))
  (if (= self.dataFile nil)
    (do
      (set self.dataFile nil)))
  (if (= self.data nil)
    (do
      (set self.data nil)))
  (if (= self.type nil)
    (do
      (set self.type nil))))
(fn TransformInfoTag._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (TransformInfoTag._new0 self ...)) (= count 1)
    (do
      (TransformInfoTag._new1 self ...))
    (do
      (error (.. "No constructor of TransformInfoTag takes " (.. count " arguments")))
      (values))))
(fn TransformInfoTag.new [...]
  (var self (setmetatable {} TransformInfoTag))
  (TransformInfoTag._jinit self ...)
  self)
(fn TransformInfoTag._new0 [self]
  (java_super_init ModifyTag self (TransformInfoRequestHelperFactory.new))
  (TransformInfoTag._init_fields self)
  self)
(fn TransformInfoTag._new1 [self tagHelperFactoryInterface]
  (java_super_init ModifyTag self tagHelperFactoryInterface)
  (TransformInfoTag._init_fields self)
  self)
(fn TransformInfoTag.setName [self value]
  (set self.name_f value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "NAME") self.name_f)
  (values))
(do
  (java_overload TransformInfoTag "setName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setStoreName [self value]
  (set self.storeName value)
  (: (self:getPropertiesHashMap) "put" (. (StoreFrontData.getInstance) "NAME") self.storeName)
  (values))
(do
  (java_overload TransformInfoTag "setStoreName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setObjectFile [self value]
  (set self.objectFile value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "OBJECTFILENAME") self.objectFile)
  (values))
(do
  (java_overload TransformInfoTag "setObjectFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setObject [self value]
  (set self.anyType value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "OBJECT") self.anyType)
  (values))
(do
  (java_overload TransformInfoTag "setObject" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setTemplateFile [self value]
  (set self.templateFile value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "TEMPLATEFILENAME") self.templateFile)
  (values))
(do
  (java_overload TransformInfoTag "setTemplateFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setTemplate [self value]
  (set self.template value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "TEMPLATE") self.template)
  (values))
(do
  (java_overload TransformInfoTag "setTemplate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setDataFile [self value]
  (set self.dataFile value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "DATAFILENAME") self.dataFile)
  (values))
(do
  (java_overload TransformInfoTag "setDataFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setData [self value]
  (set self.data value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "DATA") self.data)
  (values))
(do
  (java_overload TransformInfoTag "setData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setObjectConfigFile [self value]
  (set self.objectConfigFile value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "OBJECTCONFIGFILENAME") self.objectConfigFile)
  (values))
(do
  (java_overload TransformInfoTag "setObjectConfigFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setObjectConfig [self value]
  (set self.objectConfig value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "OBJECTCONFIG") self.objectConfig)
  (values))
(do
  (java_overload TransformInfoTag "setObjectConfig" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.setType [self value]
  (set self.type value)
  (: (self:getPropertiesHashMap) "put" (. (OutputTypeData.getInstance) "NAME") self.type)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "TransformInfoTag type set: ") ((. (require "allbinary_java") "to_string") self.type)) self "setType"))))
(do
  (java_overload TransformInfoTag "setType" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn TransformInfoTag.getName [self]
  self.name_f)
(java_overload TransformInfoTag "getName" 0)
(fn TransformInfoTag.getObjectFile [self]
  self.objectFile)
(java_overload TransformInfoTag "getObjectFile" 0)
(fn TransformInfoTag.doStartTag [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((java_super ModifyTag "doStartTag" 0) self))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (AbResponseHandler.sendJspTagRedirect self.pageContext e)
      self.SKIP_BODY)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload TransformInfoTag "doStartTag" 0)
TransformInfoTag

