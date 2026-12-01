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
;; package org.allbinary.logic.control.workflow
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StoreTagWorkFlowFactory {})
(tset package.loaded "org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory" StoreTagWorkFlowFactory)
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
(var DynamicObjectData (java_lazy "org.allbinary.business.DynamicObjectData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeFactory (java_lazy "org.allbinary.logic.system.loader.AbeFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StoreWorkFlowInterface (java_lazy "org.allbinary.logic.control.workflow.StoreWorkFlowInterface"))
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
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set StoreTagWorkFlowFactory.__index StoreTagWorkFlowFactory)
(set StoreTagWorkFlowFactory.className "StoreTagWorkFlowFactory")
(set StoreTagWorkFlowFactory.javaClassName "org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory")
(fn StoreTagWorkFlowFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn StoreTagWorkFlowFactory.getInstance []
  StoreTagWorkFlowFactory.instance_f)
(set StoreTagWorkFlowFactory.getInstance__static StoreTagWorkFlowFactory.getInstance)
(fn StoreTagWorkFlowFactory._jinit [self]
  (StoreTagWorkFlowFactory._init_fields self)
  self)
(fn StoreTagWorkFlowFactory.new [...]
  (var self (setmetatable {} StoreTagWorkFlowFactory))
  (StoreTagWorkFlowFactory._jinit self ...)
  self)
(fn StoreTagWorkFlowFactory.getInstance [self abeClientInformation propertiesHashMap pageContext]
  (var (try_ok try_error try_value) (pcall (fn []
      (var workFlowClassName (propertiesHashMap:get DynamicObjectData.NAME))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Creating WorkFlow: ")
          (stringBuffer:append workFlowClassName)
          (stringBuffer:append "->")
          (stringBuffer:append (or (. (getmetatable StoreTagWorkFlowFactory.instance_f) "javaClassName") (. (getmetatable StoreTagWorkFlowFactory.instance_f) "className")))
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:putF (tostring stringBuffer) self commonStrings.GET_INSTANCE)))
      (var params (java_new_array nil 2))
      (var classes (java_new_array nil 2))
      (tset classes 1 (getmetatable propertiesHashMap))
      (tset classes 2 (: (AbeFactory.getInstance) "getClass" abeClientInformation "javax.servlet.jsp.PageContext"))
      (tset params 1 propertiesHashMap)
      (tset params 2 pageContext)
      (do
        (values "__jreturn" (: (AbeFactory.getInstance) "getInstance" abeClientInformation workFlowClassName classes params))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (var workFlowClassName (propertiesHashMap:get DynamicObjectData.NAME))
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Error Creating WorkFlow: ")
          (stringBuffer:append workFlowClassName)
          (stringBuffer:append "->")
          (stringBuffer:append (or (. (getmetatable StoreTagWorkFlowFactory.instance_f) "javaClassName") (. (getmetatable StoreTagWorkFlowFactory.instance_f) "className")))
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put (tostring stringBuffer) self commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set StoreTagWorkFlowFactory.getInstance__instance StoreTagWorkFlowFactory.getInstance)
(fn StoreTagWorkFlowFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (StoreTagWorkFlowFactory.getInstance__static))
    (do
      (StoreTagWorkFlowFactory.getInstance__instance ...))))
(set StoreTagWorkFlowFactory.instance_f (StoreTagWorkFlowFactory.new))
StoreTagWorkFlowFactory

