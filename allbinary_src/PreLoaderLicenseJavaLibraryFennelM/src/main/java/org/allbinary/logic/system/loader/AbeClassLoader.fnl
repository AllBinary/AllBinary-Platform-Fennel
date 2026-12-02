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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AbeClassLoader {})
(tset package.loaded "org.allbinary.logic.system.loader.AbeClassLoader" AbeClassLoader)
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
(var FileInputStream (java_lazy "java.io.FileInputStream"))
(var IOException (java_lazy "java.io.IOException"))
(var Map (java_lazy "java.util.Map"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogBuffer (java_lazy "org.allbinary.logic.communication.log.LogBuffer"))
(var LogFactory (java_lazy "org.allbinary.logic.communication.log.LogFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StreamUtil (java_lazy "org.allbinary.logic.io.StreamUtil"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AbCryptUtil (java_lazy "org.allbinary.logic.system.security.AbCryptUtil"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ClassLoader (require "java.lang.ClassLoader"))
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
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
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
(set AbeClassLoader.__index AbeClassLoader)
(set AbeClassLoader.className "AbeClassLoader")
(set AbeClassLoader.javaClassName "org.allbinary.logic.system.loader.AbeClassLoader")
(setmetatable AbeClassLoader {"__index" ClassLoader})
(fn AbeClassLoader._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abCryptUtil (AbCryptUtil.getInstance))
  (set self.LOAD_CLASS "loadClass")
  (set self.ENCRYPTED_EXTENSION (.. ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "EXTENSION_SEP")) ((. (require "allbinary_java") "to_string") "abc")))
  (if (= self.key nil)
    (do
      (set self.key nil))))
(fn AbeClassLoader._jinit [self parent key]
  (java_super_init ClassLoader self parent)
  (AbeClassLoader._init_fields self)
  (set self.key key)
  (set AbeClassLoader.PATH (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") "WEB-INF/classes/")))
  self)
(fn AbeClassLoader.new [...]
  (var self (setmetatable {} AbeClassLoader))
  (AbeClassLoader._jinit self ...)
  self)
(fn AbeClassLoader.findLoadedClass1 [self name]
  (AbeClassLoader.classes:get name))
(do
  (java_overload AbeClassLoader "findLoadedClass1" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AbeClassLoader.loadClass_j1 [self name]
  (self:loadClass name false))
(fn AbeClassLoader.loadClass_j2 [self name resolve]
  (var loadedWith "findLoadedClass1")
  (var logBuffer (LogBuffer.new))
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_34 false)
      (var jf_pack_34 nil)
      (var myClass (self:findLoadedClass1 name))
      (if (rawequal myClass nil)
        (do
          (var (try_ok try_error try_value) (pcall (fn []
      (set loadedWith "super.loadClass")
      (var normalClass ((java_super ClassLoader "loadClass" 2) self name resolve))
      (if (not (rawequal normalClass nil))
        (do
          (do
            (values "__jreturn" normalClass)))
        (values)))))
          (if (not try_ok)
            (do
              (var e try_error)
              (if (not= (type e) "table")
                (do
                  (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
              (logBuffer:add (LogFactory.getInstance (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed to Load Class: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") "\nwith: "))) ((. (require "allbinary_java") "to_string") loadedWith)) self self.LOAD_CLASS e))))
          (if (and try_ok (= try_error "__jreturn"))
            (do
              (set jf_ret_34 true) (set jf_pack_34 (table.pack try_error try_value))))
          (when (not jf_ret_34)
            (var classBytes (self:loadClassBytesFromFile name))
            (if (rawequal classBytes nil)
              (do
                (error ((. (require "java.lang.ClassNotFoundException") "new") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "My Bytes not loaded for: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") "\nwith: "))) ((. (require "allbinary_java") "to_string") "loadClassBytes"))) 0)))
            (set myClass (self:defineClass name classBytes 0 (or classBytes.n (length classBytes))))
            (if (rawequal myClass nil)
              (do
                (error ((. (require "java.lang.ClassNotFoundException") "new") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "My Class Not Defineable for: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") "\nwith: "))) ((. (require "allbinary_java") "to_string") "loadClassBytes"))) 0)))
            (AbeClassLoader.classes:put name myClass)))
        (do
          (logBuffer:add (LogFactory.getInstanceF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Already Loaded: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") "\nwith: "))) ((. (require "allbinary_java") "to_string") loadedWith)) self self.LOAD_CLASS))))
      (if jf_ret_34 (if jf_pack_34 (table.unpack jf_pack_34 1 jf_pack_34.n))
        (do
        (self:resolveClass myClass)
        (do
          (values "__jreturn" myClass)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
        (do
          (logBuffer:logAll)
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failure loading: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") "\nwith: "))) ((. (require "allbinary_java") "to_string") loadedWith)) self self.LOAD_CLASS e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AbeClassLoader.loadClass [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:loadClass_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:loadClass_j2 ...))
        (do
          (var parent (. (getmetatable AbeClassLoader) "__index"))
          (if parent.loadClass
            (do
              (parent.loadClass self ...))
            (do
              (error (.. "No method loadClass takes " (.. count " arguments")))
              (values))))))))
(set AbeClassLoader.loadClass__jdispatcher AbeClassLoader.loadClass)
(fn AbeClassLoader.loadClassBytesFromFile [self name]
  (var in_ nil)
  (var cname (. (StringUtil.getInstance) "EMPTY_STRING"))
  (var (try_ok try_error try_value) (pcall (fn []
      (set cname (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") AbeClassLoader.PATH) ((. (require "allbinary_java") "to_string") (name:replace "." (. (AbPathData.getInstance) "SEPARATORCHAR"))))) ((. (require "allbinary_java") "to_string") self.ENCRYPTED_EXTENSION)))
      (set in_ (FileInputStream.new cname))
      (var decrypted (self.abCryptUtil:decrypt in_ self.key))
      (do
        (values "__jreturn" decrypted)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "(Before LogBuffer Output) Failure loading Encrypted: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") " File: "))) ((. (require "allbinary_java") "to_string") cname)) "AbeClassLoader" "loadClassBytes" e)))
      (: (StreamUtil.getInstance) "close" in_)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(do
  (java_overload AbeClassLoader "loadClassBytesFromFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AbeClassLoader.oldLoadClass [self name resolve]
  (var loadedWith "findLoadedClass1")
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_42 false)
      (var jf_pack_42 nil)
      (var myClass (self:findLoadedClass1 name))
      (if (rawequal myClass nil)
        (do
          (var (try_ok try_error try_value) (pcall (fn []
      (set loadedWith "super.loadClass")
      (var normalClass ((java_super ClassLoader "loadClass" 2) self name resolve))
      (if (not (rawequal normalClass nil))
        (do
          (do
            (values "__jreturn" normalClass)))
        (values)))))
          (if (not try_ok)
            (do
              (var e try_error)
              (if (not= (type e) "table")
                (do
                  (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADER"))
                (do
                  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed Loaded Class: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") " with: "))) ((. (require "allbinary_java") "to_string") loadedWith)) self self.LOAD_CLASS)))))
          (if (and try_ok (= try_error "__jreturn"))
            (do
              (set jf_ret_42 true) (set jf_pack_42 (table.pack try_error try_value))))
          (when (not jf_ret_42)
            (set loadedWith "loadClassBytes")
            (var classBytes (self:loadClassBytesFromFile name))
            (if (rawequal classBytes nil)
              (do
                (error ((. (require "java.lang.ClassNotFoundException") "new") (.. ((. (require "allbinary_java") "to_string") "Bytes not loaded for: ") ((. (require "allbinary_java") "to_string") name))) 0)))
            (set myClass (self:defineClass name classBytes 0 (or classBytes.n (length classBytes))))
            (if (rawequal myClass nil)
              (do
                (error ((. (require "java.lang.ClassNotFoundException") "new") (.. ((. (require "allbinary_java") "to_string") "Class Not Defineable for: ") ((. (require "allbinary_java") "to_string") name))) 0)))
            (AbeClassLoader.classes:put name myClass)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADER"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Already Loaded: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") " with: "))) ((. (require "allbinary_java") "to_string") loadedWith)) self self.LOAD_CLASS)))))
      (if jf_ret_42 (if jf_pack_42 (table.unpack jf_pack_42 1 jf_pack_42.n))
        (do
        (self:resolveClass myClass)
        (do
          (values "__jreturn" myClass)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Failure loading: ") ((. (require "allbinary_java") "to_string") name)) "AbeClassLoader" self.LOAD_CLASS e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AbeClassLoader "oldLoadClass" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "boolean")))))
(set AbeClassLoader.classes (: (StdUtil.getInstance) "createHashMap"))
(set AbeClassLoader.PATH nil)
AbeClassLoader

