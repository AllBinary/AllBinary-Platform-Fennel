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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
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
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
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
(set AbeClassLoader.__index AbeClassLoader)
(set AbeClassLoader.className "AbeClassLoader")
(set AbeClassLoader.javaClassName "org.allbinary.logic.system.loader.AbeClassLoader")
(setmetatable AbeClassLoader {"__index" ClassLoader})
(fn AbeClassLoader._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abCryptUtil_pAbeClassLoader (AbCryptUtil.getInstance))
  (set self.LOAD_CLASS_pAbeClassLoader "loadClass")
  (set self.ENCRYPTED_EXTENSION_pAbeClassLoader (.. ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "EXTENSION_SEP")) "abc"))
  (if (= self.key_pAbeClassLoader nil)
    (do
      (set self.key_pAbeClassLoader nil))))
(fn AbeClassLoader._jinit [self parent key]
  (java_super_init ClassLoader self parent)
  (AbeClassLoader._init_fields self)
  (set self.key_pAbeClassLoader key)
  (set AbeClassLoader.PATH (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) "WEB-INF/classes/"))
  self)
(fn AbeClassLoader.new [...]
  (var self (setmetatable {} AbeClassLoader))
  (AbeClassLoader._jinit self ...)
  self)
(fn AbeClassLoader.findLoadedClass1 [self name]
  (AbeClassLoader.classes:get name))
(do
  (java_overload AbeClassLoader "findLoadedClass1" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn AbeClassLoader.loadClass_j1 [self name]
  (do
    (if (= self nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:loadClass name false)))
(fn AbeClassLoader.loadClass_j2 [self name resolve]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
  (do
    (if (= self nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var loadedWith "findLoadedClass1")
    (var logBuffer (LogBuffer.new))
    (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_43 false)
      (var jf_pack_43 nil)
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
              (set try_error ((. (require "allbinary_java") "throwable") try_error))
              (if ((. (require "allbinary_java") "catches") try_error "ClassNotFoundException")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (logBuffer:add (LogFactory.getInstance (.. "Failed to Load Class: " (.. ((. (require "allbinary_java") "to_string") name) (.. "\nwith: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader e))) ((. (require "allbinary_java") "catches") try_error "Exception")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (logBuffer:add (LogFactory.getInstance (.. "Failed to Load Class: " (.. ((. (require "allbinary_java") "to_string") name) (.. "\nwith: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader e))) ((. (require "allbinary_java") "catches") try_error "NoClassDefFoundError")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (logBuffer:add (LogFactory.getInstanceF (.. "NoClassDefFoundError Failed Loaded Class: " (.. ((. (require "allbinary_java") "to_string") name) (.. "\nwith: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader))))))
          (if (not try_ok)
            (do
              (error try_error 0)))
          (if (and try_ok (= try_error "__jreturn"))
            (do
              (set jf_ret_43 true) (set jf_pack_43 (table.pack try_error try_value))))
          (when (not jf_ret_43)
            (var classBytes (self:loadClassBytesFromFile name))
            (if (rawequal classBytes nil)
              (do
                (error ((. (require "java.lang.ClassNotFoundException") "new") (.. "My Bytes not loaded for: " (.. ((. (require "allbinary_java") "to_string") name) (.. "\nwith: " "loadClassBytes")))) 0)))
            (set myClass (self:defineClass name classBytes 0 (or classBytes.n (length classBytes))))
            (if (rawequal myClass nil)
              (do
                (error ((. (require "java.lang.ClassNotFoundException") "new") (.. "My Class Not Defineable for: " (.. ((. (require "allbinary_java") "to_string") name) (.. "\nwith: " "loadClassBytes")))) 0)))
            (AbeClassLoader.classes:put name myClass)))
        (do
          (logBuffer:add (LogFactory.getInstanceF (.. "Already Loaded: " (.. ((. (require "allbinary_java") "to_string") name) (.. "\nwith: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader))))
      (if jf_ret_43 (if jf_pack_43 (table.unpack jf_pack_43 1 jf_pack_43.n))
        (do
        (self:resolveClass myClass)
        (do
          (values "__jreturn" myClass)))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
              (do
                (logBuffer:logAll)
                (self.logUtil:put (.. "Failure loading: " (.. ((. (require "allbinary_java") "to_string") name) (.. "\nwith: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader e)))
            (set jf_ret_42 true) (set jf_val_42 nil)))))
    (if jf_ret_42 jf_val_42
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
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
      (set cname (.. ((. (require "allbinary_java") "to_string") AbeClassLoader.PATH) (.. ((. (require "allbinary_java") "to_string") (name:replace "." (. (AbPathData.getInstance) "SEPARATORCHAR"))) ((. (require "allbinary_java") "to_string") self.ENCRYPTED_EXTENSION_pAbeClassLoader))))
      (set in_ (FileInputStream.new cname))
      (var decrypted (self.abCryptUtil_pAbeClassLoader:decrypt in_ self.key_pAbeClassLoader))
      (do
        (values "__jreturn" decrypted)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "IOException")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
            (do
              (self.logUtil:put (.. "(Before LogBuffer Output) Failure loading Encrypted: " (.. ((. (require "allbinary_java") "to_string") name) (.. " File: " ((. (require "allbinary_java") "to_string") cname)))) "AbeClassLoader" "loadClassBytes" e)))
          (: (StreamUtil.getInstance) "close" in_)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var loadedWith "loadClassBytes")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
            (do
              (self.logUtil:put (.. "(Before LogBuffer Output) Failed to Loaded Class: " (.. ((. (require "allbinary_java") "to_string") name) (.. " File: " (.. ((. (require "allbinary_java") "to_string") cname) (.. "\nwith: " ((. (require "allbinary_java") "to_string") loadedWith)))))) self "loadClassBytes" e)))) ((. (require "allbinary_java") "catches") try_error "NoClassDefFoundError")
        (do
          (set try_ok true)
          (var e try_error)
          (var loadedWith "loadClassBytes")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
            (do
              (self.logUtil:putF (.. "(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: " (.. ((. (require "allbinary_java") "to_string") name) (.. " File: " (.. ((. (require "allbinary_java") "to_string") cname) (.. "\nwith: " ((. (require "allbinary_java") "to_string") loadedWith)))))) self "loadClassBytes")))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (do
      nil)))
(do
  (java_overload AbeClassLoader "loadClassBytesFromFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn AbeClassLoader.oldLoadClass [self name resolve]
  (var jf_ret_50 false)
  (var jf_val_50 nil)
  (do
    (if (= self nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var loadedWith "findLoadedClass1")
    (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_51 false)
      (var jf_pack_51 nil)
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
              (set try_error ((. (require "allbinary_java") "throwable") try_error))
              (if ((. (require "allbinary_java") "catches") try_error "ClassNotFoundException")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADER"))
                    (do
                      (self.logUtil:putF (.. "Failed Loaded Class: " (.. ((. (require "allbinary_java") "to_string") name) (.. " with: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader)))) ((. (require "allbinary_java") "catches") try_error "Exception")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADER"))
                    (do
                      (self.logUtil:putF (.. "Failed Loaded Class: " (.. ((. (require "allbinary_java") "to_string") name) (.. " with: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader)))) ((. (require "allbinary_java") "catches") try_error "NoClassDefFoundError")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADER"))
                    (do
                      (self.logUtil:putF (.. "Failed Loaded Class: " (.. ((. (require "allbinary_java") "to_string") name) (.. " with: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader)))))))
          (if (not try_ok)
            (do
              (error try_error 0)))
          (if (and try_ok (= try_error "__jreturn"))
            (do
              (set jf_ret_51 true) (set jf_pack_51 (table.pack try_error try_value))))
          (when (not jf_ret_51)
            (set loadedWith "loadClassBytes")
            (var classBytes (self:loadClassBytesFromFile name))
            (if (rawequal classBytes nil)
              (do
                (error ((. (require "java.lang.ClassNotFoundException") "new") (.. "Bytes not loaded for: " ((. (require "allbinary_java") "to_string") name))) 0)))
            (set myClass (self:defineClass name classBytes 0 (or classBytes.n (length classBytes))))
            (if (rawequal myClass nil)
              (do
                (error ((. (require "java.lang.ClassNotFoundException") "new") (.. "Class Not Defineable for: " ((. (require "allbinary_java") "to_string") name))) 0)))
            (AbeClassLoader.classes:put name myClass)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADER"))
            (do
              (self.logUtil:putF (.. "Already Loaded: " (.. ((. (require "allbinary_java") "to_string") name) (.. " with: " ((. (require "allbinary_java") "to_string") loadedWith)))) self self.LOAD_CLASS_pAbeClassLoader)))))
      (if jf_ret_51 (if jf_pack_51 (table.unpack jf_pack_51 1 jf_pack_51.n))
        (do
        (self:resolveClass myClass)
        (do
          (values "__jreturn" myClass)))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "LOADERERROR"))
              (do
                (self.logUtil:put (.. "Failure loading: " ((. (require "allbinary_java") "to_string") name)) "AbeClassLoader" self.LOAD_CLASS_pAbeClassLoader e)))
            (set jf_ret_50 true) (set jf_val_50 nil)))))
    (if jf_ret_50 jf_val_50
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(do
  (java_overload AbeClassLoader "oldLoadClass" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (type java_a2) "boolean"))) "ClassOrInterfaceType:String,BOOLEAN:"))
(set AbeClassLoader.classes (: (StdUtil.getInstance) "createHashMap"))
(set AbeClassLoader.PATH nil)
AbeClassLoader

