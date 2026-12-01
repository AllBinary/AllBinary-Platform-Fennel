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
;; package org.allbinary.logic.system.loader
(var AbeFactory {})
(tset package.loaded "org.allbinary.logic.system.loader.AbeFactory" AbeFactory)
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
(var Constructor (java_lazy "java.lang.reflect.Constructor"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ConstructorUtil (java_lazy "org.allbinary.logic.java.anyType.ConstructorUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbKeys (java_lazy "org.allbinary.logic.system.security.AbKeys"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbeClassLoader (java_lazy "org.allbinary.logic.system.loader.AbeClassLoader"))
(var WebappClassLoaderInfo (java_lazy "org.allbinary.logic.system.loader.WebappClassLoaderInfo"))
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
(set AbeFactory.__index AbeFactory)
(set AbeFactory.className "AbeFactory")
(set AbeFactory.javaClassName "org.allbinary.logic.system.loader.AbeFactory")
(fn AbeFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.useCustomLoader false))
(fn AbeFactory.getInstance []
  AbeFactory.instance_f)
(set AbeFactory.getInstance__static AbeFactory.getInstance)
(fn AbeFactory._jinit [self]
  (AbeFactory._init_fields self)
  self)
(fn AbeFactory.new [...]
  (var self (setmetatable {} AbeFactory))
  (AbeFactory._jinit self ...)
  self)
(fn AbeFactory.getInstance_j2 [self abeClientInformation className]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (: (self:getClass abeClientInformation className) "newInstance"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Failure for: ") ((. (require "allbinary_java") "to_string") className)) self "getInstance(classname)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AbeFactory.getInstance_j4 [self abeClientInformation className classes params]
  (var constructor nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var parent (WebappClassLoaderInfo.getLoader))
      (if self.useCustomLoader
        (do
          (var loader (AbeClassLoader.new parent (: (AbKeys.getInstance) "getKey" abeClientInformation className)))
          (var myClass (loader:loadClass className))
          (set constructor (myClass:getConstructor classes))
          (do
            (values "__jreturn" (constructor:newInstance params))))
        (do
          (var myClass (parent:loadClass className))
          (set constructor (myClass:getConstructor classes))
          (do
            (values "__jreturn" (constructor:newInstance params))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Failure for: ")
          (stringBuffer:append className)
          (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
          (stringBuffer:append (ConstructorUtil.view constructor (. (CommonSeps.getInstance) "NEW_LINE")))
          (self.logUtil:put (tostring stringBuffer) self "getInstance(className,params)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AbeFactory.getInstance [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:getInstance_j2 ...))
    (do
      (if (= count 4)
        (do
          (self:getInstance_j4 ...))
        (do
          (error (.. "No method getInstance takes " (.. count " arguments")))
          (values))))))
(set AbeFactory.getInstance__jdispatcher AbeFactory.getInstance)
(set AbeFactory.getInstance__instance AbeFactory.getInstance)
(fn AbeFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (AbeFactory.getInstance__static))
    (do
      (AbeFactory.getInstance__instance ...))))
(fn AbeFactory.getClass [self abeClientInformation className]
  (var (try_ok try_error try_value) (pcall (fn []
      (var parent (WebappClassLoaderInfo.getLoader))
      (if self.useCustomLoader
        (do
          (var loader (AbeClassLoader.new parent (: (AbKeys.getInstance) "getKey" abeClientInformation className)))
          (var c (loader:loadClass className))
          (do
            (values "__jreturn" c)))
        (do
          (var c (parent:loadClass className))
          (do
            (values "__jreturn" c)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Failure for: ") ((. (require "allbinary_java") "to_string") className)) self "getClass(className)" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set AbeFactory.instance_f (AbeFactory.new))
AbeFactory

