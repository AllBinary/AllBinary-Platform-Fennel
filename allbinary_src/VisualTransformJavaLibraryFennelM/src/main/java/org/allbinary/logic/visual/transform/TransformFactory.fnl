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
;; package org.allbinary.logic.visual.transform
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TransformFactory {})
(tset package.loaded "org.allbinary.logic.visual.transform.TransformFactory" TransformFactory)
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
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var TransformInfoEntity (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntity"))
(var TransformInfoEntityBuilder (java_lazy "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var TransformInfoData (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoData"))
(var TransformInfoHttpFactory (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var TransformInfoObjectFactory (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set TransformFactory.__index TransformFactory)
(set TransformFactory.className "TransformFactory")
(set TransformFactory.javaClassName "org.allbinary.logic.visual.transform.TransformFactory")
(fn TransformFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn TransformFactory.getInstance []
  TransformFactory.instance_f)
(set TransformFactory.getInstance__static TransformFactory.getInstance)
(fn TransformFactory._jinit [self]
  (TransformFactory._init_fields self)
  self)
(fn TransformFactory.new [...]
  (var self (setmetatable {} TransformFactory))
  (TransformFactory._jinit self ...)
  self)
(fn TransformFactory.getInstance_j3_1 [self abeClientInformation viewName ownerTransformInfoInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Creating Transform: ") ((. (require "allbinary_java") "to_string") viewName)) self self.commonStrings.GET_INSTANCE)))
      (var ownerTransformInfoHttpInterface ownerTransformInfoInterface)
      (var transformInfoEntity (TransformInfoEntityBuilder.getInstance))
      (var transformInfoInterface (transformInfoEntity:get viewName (ownerTransformInfoHttpInterface:getPropertiesHashMap) (ownerTransformInfoHttpInterface:getPageContext)))
      (if (rawequal transformInfoInterface nil)
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "No Such View In DB: ") ((. (require "allbinary_java") "to_string") viewName))) 0)))
      (transformInfoInterface:setChild)
      (var anyType (: (TransformInfoObjectFactory.getInstance) "getInstance" abeClientInformation transformInfoInterface))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Created Transform: ") ((. (require "allbinary_java") "to_string") viewName)) self self.commonStrings.GET_INSTANCE)))
      (do
        (values "__jreturn" anyType)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn TransformFactory.getInstance_j3_2 [self abeClientInformation propertiesHashMap pageContext]
  (var (try_ok try_error try_value) (pcall (fn []
      (var transformInfoData (TransformInfoData.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Creating Transform: ") ((. (require "allbinary_java") "to_string") (propertiesHashMap:get transformInfoData.NAME))) self self.commonStrings.GET_INSTANCE)))
      (var transformInfoEntity (TransformInfoEntityBuilder.getInstance))
      (var transformInfoInterface (transformInfoEntity:get (propertiesHashMap:get transformInfoData.NAME) propertiesHashMap pageContext))
      (if (not (rawequal transformInfoInterface nil))
        (do
          (transformInfoInterface:override propertiesHashMap))
        (do
          (set transformInfoInterface (TransformInfoHttpFactory.getInstance propertiesHashMap pageContext))))
      (var anyType (: (TransformInfoObjectFactory.getInstance) "getInstance" abeClientInformation transformInfoInterface))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Created Transform: ") ((. (require "allbinary_java") "to_string") (propertiesHashMap:get transformInfoData.NAME))) self self.commonStrings.GET_INSTANCE)))
      (do
        (values "__jreturn" anyType)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Failed To Get Instance: ")
          (stringBuffer:append (propertiesHashMap:get (. (TransformInfoData.getInstance) "NAME")))
          (stringBuffer:append "->TransformFactory")
          (self.logUtil:put (tostring stringBuffer) self self.commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn TransformFactory.getInstance_j2 [self abeClientInformation transformInfoInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Creating Transform: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "getInstance(TransformInfoInterface)")))
      (var anyType (: (TransformInfoObjectFactory.getInstance) "getInstance" abeClientInformation transformInfoInterface))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Created Transform: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self "getInstance(TransformInfoInterface)")))
      (do
        (values "__jreturn" anyType)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getInstance(TransformInfoInterface)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn TransformFactory.getInstance [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:getInstance_j3 ...))
    (do
      (if (= count 2)
        (do
          (self:getInstance_j2 ...))
        (do
          (error (.. "No method getInstance takes " (.. count " arguments")))
          (values))))))
(set TransformFactory.getInstance__jdispatcher TransformFactory.getInstance)
(fn TransformFactory.getInstance_j3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "TransformInfoInterface")))
    (do
      (TransformFactory.getInstance_j3_1 self ...))
    (do
      (TransformFactory.getInstance_j3_2 self ...))))
(set TransformFactory.getInstance__instance TransformFactory.getInstance)
(fn TransformFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (TransformFactory.getInstance__static))
    (do
      (TransformFactory.getInstance__instance ...))))
(set TransformFactory.instance_f (TransformFactory.new))
TransformFactory

