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
;; package admin.taghelpers
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HelperFactory {})
(tset package.loaded "admin.taghelpers.HelperFactory" HelperFactory)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeFactory (java_lazy "org.allbinary.logic.system.loader.AbeFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set HelperFactory.__index HelperFactory)
(set HelperFactory.className "HelperFactory")
(set HelperFactory.javaClassName "admin.taghelpers.HelperFactory")
(fn HelperFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn HelperFactory._jinit [self]
  (HelperFactory._init_fields self)
  self)
(fn HelperFactory.new [...]
  (var self (setmetatable {} HelperFactory))
  (HelperFactory._jinit self ...)
  self)
(fn HelperFactory.getInstance_j5_1 [abeClientInformation factoryName className hashMap httpServletRequest]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var params (java_new_array nil 2))
      (var classes (java_new_array nil 2))
      (var abeFactory (AbeFactory.getInstance))
      (tset classes 1 (getmetatable hashMap))
      (tset classes 2 (abeFactory:getClass abeClientInformation "javax.servlet.http.HttpServletRequest"))
      (tset params 1 hashMap)
      (tset params 2 httpServletRequest)
      (var anyType (abeFactory:getInstance abeClientInformation className classes params))
      (do
        (values "__jreturn" anyType)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed To Get Instance Args: HashMap=") ((. (require "allbinary_java") "to_string") (tostring hashMap)))) ((. (require "allbinary_java") "to_string") " HttpServletRequest="))) ((. (require "allbinary_java") "to_string") httpServletRequest)))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERFACTORYERROR"))
        (do
          (logUtil:put error (.. ((. (require "allbinary_java") "to_string") factoryName) ((. (require "allbinary_java") "to_string") "->HelperFactory")) "getInstance(String, String, HashMap, PageContext)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn HelperFactory.getInstance_j5_2 [abeClientInformation factoryName className hashMap pageContext]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var params (java_new_array nil 2))
      (var classes (java_new_array nil 2))
      (var abeFactory (AbeFactory.getInstance))
      (tset classes 1 (getmetatable hashMap))
      (tset classes 2 (abeFactory:getClass abeClientInformation "javax.servlet.jsp.PageContext"))
      (tset params 1 hashMap)
      (tset params 2 pageContext)
      (var anyType (abeFactory:getInstance abeClientInformation className classes params))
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
          (var error (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed To Get Instance Args: HashMap=") ((. (require "allbinary_java") "to_string") (tostring hashMap)))) ((. (require "allbinary_java") "to_string") " PageContext="))) ((. (require "allbinary_java") "to_string") pageContext)))
          (logUtil:put error (.. ((. (require "allbinary_java") "to_string") factoryName) ((. (require "allbinary_java") "to_string") "->HelperFactory")) "getInstance(String, String, HashMap, PageContext)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn HelperFactory.getInstance_j6 [abeClientInformation factoryName className hashMap specialhashMap pageContext]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var params (java_new_array nil 3))
      (var classes (java_new_array nil 3))
      (var abeFactory (AbeFactory.getInstance))
      (tset classes 1 (getmetatable hashMap))
      (tset classes 2 (getmetatable specialhashMap))
      (tset classes 3 (abeFactory:getClass abeClientInformation "javax.servlet.jsp.PageContext"))
      (tset params 1 hashMap)
      (tset params 2 specialhashMap)
      (tset params 3 pageContext)
      (var anyType (abeFactory:getInstance abeClientInformation className classes params))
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
          (var error (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed To Get Instance Args: HashMap=") ((. (require "allbinary_java") "to_string") (tostring hashMap)))) ((. (require "allbinary_java") "to_string") " PageContext="))) ((. (require "allbinary_java") "to_string") pageContext)))
          (logUtil:put error (.. ((. (require "allbinary_java") "to_string") factoryName) ((. (require "allbinary_java") "to_string") "->HelperFactory")) "getInstance(String, String, HashMap, PageContext)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn HelperFactory.getInstance_j3 [abeClientInformation factoryName className]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AbeFactory.getInstance) "getInstance" abeClientInformation className))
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
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:put commonStrings.EXCEPTION (.. ((. (require "allbinary_java") "to_string") factoryName) ((. (require "allbinary_java") "to_string") "->HelperFactory")) "getInstance(String, String, HashMap, PageContext)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn HelperFactory.getInstance [...]
  (var count (select "#" ...))
  (if (= count 5)
    (do
      (HelperFactory.getInstance_j5 ...))
    (do
      (if (= count 6)
        (do
          (HelperFactory.getInstance_j6 ...))
        (do
          (if (= count 3)
            (do
              (HelperFactory.getInstance_j3 ...))
            (do
              (error (.. "No method getInstance takes " (.. count " arguments")))
              (values))))))))
(set HelperFactory.getInstance__jdispatcher HelperFactory.getInstance)
(fn HelperFactory.getInstance_j5 [...]
  (var (java_a1 java_a2 java_a3 java_a4 java_a5) ...)
  (if (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string"))) (or (= java_a4 nil) (java_is java_a4 "HashMap"))) (or (= java_a5 nil) (java_is java_a5 "HttpServletRequest")))
    (do
      (HelperFactory.getInstance_j5_1 ...))
    (do
      (HelperFactory.getInstance_j5_2 ...))))
HelperFactory

