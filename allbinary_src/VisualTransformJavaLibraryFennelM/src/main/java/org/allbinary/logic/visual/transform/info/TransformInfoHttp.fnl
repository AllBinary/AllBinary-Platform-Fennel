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
;; package org.allbinary.logic.visual.transform.info
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TransformInfoHttp {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoHttp" TransformInfoHttp)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var AbContext (java_lazy "org.allbinary.business.context.AbContext"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var FREEBLISKET_PATH_GLOBALS (java_lazy "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var RequestParams (java_lazy "org.allbinary.logic.communication.http.request.RequestParams"))
(var WeblisketSessionInterface (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlData (java_lazy "org.allbinary.logic.communication.sql.AbSqlData"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoObjectConfig (java_lazy "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfo (require "org.allbinary.logic.visual.transform.info.TransformInfo"))
(var TransformInfoHttpInterface (require "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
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
(set TransformInfoHttp.__index TransformInfoHttp)
(set TransformInfoHttp.className "TransformInfoHttp")
(set TransformInfoHttp.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoHttp")
(setmetatable TransformInfoHttp {"__index" TransformInfo})
(set TransformInfoHttp.java_implements " TransformInfoHttpInterface ")
(do
  (set TransformInfoHttp.java_interfaces (fn []
      [TransformInfoHttpInterface])))
(fn TransformInfoHttp._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.abContext_pTransformInfoHttp nil)
    (do
      (set self.abContext_pTransformInfoHttp nil))))
(fn TransformInfoHttp._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (TransformInfoHttp._new3 self ...)) (= count 2)
    (do
      (TransformInfoHttp._new2 self ...)) (= count 1)
    (do
      (TransformInfoHttp._new1 self ...))
    (do
      (error (.. "No constructor of TransformInfoHttp takes " (.. count " arguments")))
      (values))))
(fn TransformInfoHttp.new [...]
  (var self (setmetatable {} TransformInfoHttp))
  (TransformInfoHttp._jinit self ...)
  self)
(fn TransformInfoHttp._new3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))) (or (= java_a2 nil) (java_is java_a2 "PageContext"))) (= (type java_a3) "boolean"))
    (do
      (TransformInfoHttp._new3_1 self ...))
    (do
      (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest"))) (or (= java_a2 nil) (java_is java_a2 "HashMap"))) (or (= java_a3 nil) (java_is java_a3 "PageContext")))
        (do
          (TransformInfoHttp._new3_2 self ...))
        (do
          (TransformInfoHttp._new3_3 self ...))))))
(fn TransformInfoHttp._new3_1 [self propertiesHashMap pageContext crud]
  (java_super_init TransformInfo self)
  (TransformInfoHttp._init_fields self)
  (set self.abContext_pTransformInfoHttp (AbContext.new propertiesHashMap pageContext))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Properties HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") propertiesHashMap))) self "Constructor(HashMap, PageContext, boolean)")))
  (self:override propertiesHashMap)
  self)
(fn TransformInfoHttp._new3_2 [self request propertiesHashMap pageContext]
  (java_super_init TransformInfo self)
  (TransformInfoHttp._init_fields self)
  (set self.abContext_pTransformInfoHttp (AbContext.new propertiesHashMap pageContext))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Properties HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") propertiesHashMap))) self "Constructor(HttpServletRequest, HashMap, PageContext)")))
  (: self "set" (: (RequestParams.new request) "toHashMap"))
  (self:override propertiesHashMap)
  self)
(fn TransformInfoHttp._new3_3 [self databaseHashMap propertiesHashMap pageContext]
  (java_super_init TransformInfo self)
  (TransformInfoHttp._init_fields self)
  (set self.abContext_pTransformInfoHttp (AbContext.new propertiesHashMap pageContext))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Properties HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") propertiesHashMap))) self "Constructor(HashMap, HashMap, PageContext)")))
  (: self "set" databaseHashMap)
  self)
(fn TransformInfoHttp._new2 [self propertiesHashMap pageContext]
  (java_super_init TransformInfo self)
  (TransformInfoHttp._init_fields self)
  (set self.abContext_pTransformInfoHttp (AbContext.new propertiesHashMap pageContext))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Properties HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") propertiesHashMap))) self "Constructor(HashMap, PageContext)")))
  (: self "set" propertiesHashMap)
  self)
(fn TransformInfoHttp._new1 [self parentViewOfThisTransformInfoInterface]
  (java_super_init TransformInfo self)
  (TransformInfoHttp._init_fields self)
  (set self.abContext_pTransformInfoHttp (AbContext.new (parentViewOfThisTransformInfoInterface:getPropertiesHashMap) (parentViewOfThisTransformInfoInterface:getPageContext)))
  self)
(tset TransformInfoHttp "set" (fn [self hashMap]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (self.logUtil:putF (.. "Properties HashMap: " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") hashMap))) self "set()")))
  (var transformInfoData (TransformInfoData.getInstance))
  (self:setName (hashMap:get transformInfoData.NAME))
  (self:setStoreName (hashMap:get (. (StoreFrontData.getInstance) "NAME")))
  (self:setObjectFile (hashMap:get transformInfoData.OBJECTFILENAME))
  (self:setObject (hashMap:get transformInfoData.OBJECT))
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (var objectConfigString (hashMap:get transformInfoData.OBJECTCONFIG))
  (if (stringValidationUtil:isValidRequired objectConfigString 10 AbSqlData.MAXBLOB)
    (do
      (self:setObjectConfig objectConfigString))
    (do
      (self:setObjectConfig ((. (require "allbinary_java") "to_string") (TransformInfoObjectConfig.new self)))))
  (if (not (pick-values 1 (stringValidationUtil:isEmpty (hashMap:get transformInfoData.OBJECTCONFIGFILENAME))))
    (do
      (self:setObjectConfigFile (hashMap:get transformInfoData.OBJECTCONFIGFILENAME))))
  (self:setTemplateFile (hashMap:get transformInfoData.TEMPLATEFILENAME))
  (self:setTemplate (hashMap:get transformInfoData.TEMPLATE))
  (self:setDataFile (hashMap:get transformInfoData.DATAFILENAME))
  (self:setData (hashMap:get transformInfoData.DATA))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
    (do
      (self.logUtil:putF (self:log) self "set()")))))
(do
  (java_overload TransformInfoHttp "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap")))) "ClassOrInterfaceType:HashMap"))
(fn TransformInfoHttp.getWeblisketSession [self]
  (self.abContext_pTransformInfoHttp:getWeblisketSession))
(java_overload TransformInfoHttp "getWeblisketSession" 0 nil "")
(fn TransformInfoHttp.getPageContext [self]
  (self.abContext_pTransformInfoHttp:getPageContext))
(java_overload TransformInfoHttp "getPageContext" 0 nil "")
(fn TransformInfoHttp.getPropertiesHashMap [self]
  (self.abContext_pTransformInfoHttp:getPropertiesHashMap))
(java_overload TransformInfoHttp "getPropertiesHashMap" 0 nil "")
(fn TransformInfoHttp.getTemplateFilePath [self]
  (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))) (self:getTemplateFile)))
(java_overload TransformInfoHttp "getTemplateFilePath" 0 nil "")
(fn TransformInfoHttp.getObjectConfigFilePath [self]
  (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))) (self:getObjectConfigFile)))
(java_overload TransformInfoHttp "getObjectConfigFilePath" 0 nil "")
(fn TransformInfoHttp.getDataFilePath [self]
  (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") (. (FREEBLISKET_PATH_GLOBALS.getInstance) "XSLPATH"))) (self:getDataFile)))
(java_overload TransformInfoHttp "getDataFilePath" 0 nil "")
TransformInfoHttp

