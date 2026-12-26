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
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setStoreName [self value]
  (set self.storeName value)
  (: (self:getPropertiesHashMap) "put" (. (StoreFrontData.getInstance) "NAME") self.storeName)
  (values))
(do
  (java_overload TransformInfoTag "setStoreName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setObjectFile [self value]
  (set self.objectFile value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "OBJECTFILENAME") self.objectFile)
  (values))
(do
  (java_overload TransformInfoTag "setObjectFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setObject [self value]
  (set self.anyType value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "OBJECT") self.anyType)
  (values))
(do
  (java_overload TransformInfoTag "setObject" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setTemplateFile [self value]
  (set self.templateFile value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "TEMPLATEFILENAME") self.templateFile)
  (values))
(do
  (java_overload TransformInfoTag "setTemplateFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setTemplate [self value]
  (set self.template value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "TEMPLATE") self.template)
  (values))
(do
  (java_overload TransformInfoTag "setTemplate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setDataFile [self value]
  (set self.dataFile value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "DATAFILENAME") self.dataFile)
  (values))
(do
  (java_overload TransformInfoTag "setDataFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setData [self value]
  (set self.data value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "DATA") self.data)
  (values))
(do
  (java_overload TransformInfoTag "setData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setObjectConfigFile [self value]
  (set self.objectConfigFile value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "OBJECTCONFIGFILENAME") self.objectConfigFile)
  (values))
(do
  (java_overload TransformInfoTag "setObjectConfigFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setObjectConfig [self value]
  (set self.objectConfig value)
  (: (self:getPropertiesHashMap) "put" (. (TransformInfoData.getInstance) "OBJECTCONFIG") self.objectConfig)
  (values))
(do
  (java_overload TransformInfoTag "setObjectConfig" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.setType [self value]
  (set self.type value)
  (: (self:getPropertiesHashMap) "put" (. (OutputTypeData.getInstance) "NAME") self.type)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
    (do
      (self.logUtil:putF (.. "TransformInfoTag type set: " ((. (require "allbinary_java") "to_string") self.type)) self "setType"))))
(do
  (java_overload TransformInfoTag "setType" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn TransformInfoTag.getName [self]
  self.name_f)
(java_overload TransformInfoTag "getName" 0 nil "")
(fn TransformInfoTag.getObjectFile [self]
  self.objectFile)
(java_overload TransformInfoTag "getObjectFile" 0 nil "")
(fn TransformInfoTag.doStartTag [self]
  (var jf_ret_70 false)
  (var jf_val_70 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" ((java_super ModifyTag "doStartTag" 0) self))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (AbResponseHandler.sendJspTagRedirect self.pageContext e)
          (set jf_ret_70 true) (set jf_val_70 self.SKIP_BODY)))))
  (if jf_ret_70 jf_val_70
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload TransformInfoTag "doStartTag" 0 nil "")
TransformInfoTag

