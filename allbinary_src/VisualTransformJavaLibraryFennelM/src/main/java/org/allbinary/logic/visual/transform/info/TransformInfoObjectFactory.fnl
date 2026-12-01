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
(var TransformInfoObjectFactory {})
(tset package.loaded "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory" TransformInfoObjectFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeFactory (java_lazy "org.allbinary.logic.system.loader.AbeFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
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
(set TransformInfoObjectFactory.__index TransformInfoObjectFactory)
(set TransformInfoObjectFactory.className "TransformInfoObjectFactory")
(set TransformInfoObjectFactory.javaClassName "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory")
(fn TransformInfoObjectFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn TransformInfoObjectFactory.getInstance []
  TransformInfoObjectFactory.instance_f)
(set TransformInfoObjectFactory.getInstance__static TransformInfoObjectFactory.getInstance)
(fn TransformInfoObjectFactory._jinit [self]
  (TransformInfoObjectFactory._init_fields self)
  self)
(fn TransformInfoObjectFactory.new [...]
  (var self (setmetatable {} TransformInfoObjectFactory))
  (TransformInfoObjectFactory._jinit self ...)
  self)
(fn TransformInfoObjectFactory.getInstance [self abeClientInformation transformInfoInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORY"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Creating View: ") ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))) self commonStrings.GET_INSTANCE)))
      (var params (java_new_array nil 1))
      (var classes (java_new_array nil 1))
      (tset classes 1 TransformInfoInterface)
      (tset params 1 transformInfoInterface)
      (var anyType (: (AbeFactory.getInstance) "getInstance" abeClientInformation (transformInfoInterface:getObjectFile) classes params))
      (if (rawequal anyType nil)
        (do
          (if (not (rawequal transformInfoInterface nil))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "\nNo Such View Name: ")
              (stringBuffer:append (transformInfoInterface:getName))
              (stringBuffer:append "\nNo Such View Object: ")
              (stringBuffer:append (transformInfoInterface:getObjectFile))
              (error ((. (require "java.lang.Exception") "new") (tostring stringBuffer)) 0))
            (do
              (error ((. (require "java.lang.Exception") "new") "No Such View Object since transformInfo is null") 0)))))
      (do
        (values "__jreturn" anyType)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed To Get Instance: ")
      (if (not (rawequal transformInfoInterface nil))
        (do
          (set error (.. ((. (require "allbinary_java") "to_string") error) ((. (require "allbinary_java") "to_string") (transformInfoInterface:getName))))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put error self commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set TransformInfoObjectFactory.getInstance__instance TransformInfoObjectFactory.getInstance)
(fn TransformInfoObjectFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (TransformInfoObjectFactory.getInstance__static))
    (do
      (TransformInfoObjectFactory.getInstance__instance ...))))
(set TransformInfoObjectFactory.instance_f (TransformInfoObjectFactory.new))
TransformInfoObjectFactory

