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
;; package org.allbinary.data.tree.category
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CategoryLoader {})
(tset package.loaded "org.allbinary.data.tree.category.CategoryLoader" CategoryLoader)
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
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryFactoryInterface (java_lazy "org.allbinary.business.category.CategoryFactoryInterface"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var CategoryProperties (java_lazy "org.allbinary.business.category.properties.CategoryProperties"))
(var CategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CryptFileReader (java_lazy "org.allbinary.logic.control.crypt.file.CryptFileReader"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var CategoryModifierTree (require "org.allbinary.data.tree.category.CategoryModifierTree"))
(var CategoryLoaderInterface (require "org.allbinary.data.tree.category.CategoryLoaderInterface"))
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
(set CategoryLoader.__index CategoryLoader)
(set CategoryLoader.className "CategoryLoader")
(set CategoryLoader.javaClassName "org.allbinary.data.tree.category.CategoryLoader")
(setmetatable CategoryLoader {"__index" CategoryModifierTree})
(set CategoryLoader.java_implements " CategoryLoaderInterface ")
(do
  (set CategoryLoader.java_interfaces (fn []
      [CategoryLoaderInterface])))
(fn CategoryLoader._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CategoryLoader._jinit [self categoryFactoryInterface]
  (java_super_init CategoryModifierTree self categoryFactoryInterface)
  (CategoryLoader._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF self.commonStrings.START self "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")))
  self)
(fn CategoryLoader.new [...]
  (var self (setmetatable {} CategoryLoader))
  (CategoryLoader._jinit self ...)
  self)
(fn CategoryLoader.getDoc [self categoryInterface]
  (var jf_ret_38 false)
  (var jf_val_38 nil)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal (: (categoryInterface:getProperties) "getPath" (categoryInterface:getHierarchy)) nil))
        (do
          (if (rawequal (: (categoryInterface:getHierarchy) "getLevel") 1)
            (do
              (var rootAbFile (AbFile.createAbFileFromAbPath (categoryInterface:getRootFilePath)))
              (if (not (pick-values 1 (rootAbFile:isDirectory)))
                (do
                  (rootAbFile:mkdirs)
                  (if (not (pick-values 1 (rootAbFile:isDirectory)))
                    (do
                      (error ((. (require "java.lang.Exception") "new") "Could Not Create Directory") 0)))
                  (self:save categoryInterface)))))
          (var fileAbPath (categoryInterface:getFilePath))
          (var cryptFileReader (CryptFileReader.new (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION") (. (CategoryData.getInstance) "ENCRYPTED_EXTENSION")))
          (var document (DomDocumentHelper.create (cryptFileReader:get fileAbPath)))
          (do
            (values "__jreturn" document)))
        (do
          (error ((. (require "java.lang.Exception") "new") "Null Category") 0)
          (values))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
              (do
                (var (try_ok try_error try_value) (pcall (fn []
      (categoryInterface:log)
      (values))))
                (if (not try_ok)
                  (do
                    (set try_error ((. (require "allbinary_java") "throwable") try_error))
                    (if ((. (require "allbinary_java") "catches") try_error "Exception")
                      (do
                        (set try_ok true)
                        (var e2 try_error)
                        (self.logUtil:put "Could Not Log Category" self "getDoc" e)))))
                (if (not try_ok)
                  (do
                    (error try_error 0)))
                (self.logUtil:put self.commonStrings.FAILURE self "getDoc" e)))
            (set jf_ret_38 true) (set jf_val_38 nil)))))
    (if jf_ret_38 jf_val_38
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(do
  (java_overload CategoryLoader "getDoc" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface")))) "ClassOrInterfaceType:CategoryInterface"))
(fn CategoryLoader.get_j1_1 [self categoryInterface]
  (var jf_ret_43 false)
  (var jf_val_43 nil)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var document (self:getDoc categoryInterface))
      (var categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) "NAME") (document:getChildNodes)))
      (do
        (values "__jreturn" (self:addProperties categoryInterface (categoryNode:getChildNodes)))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
              (do
                (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
            (set jf_ret_43 true) (set jf_val_43 nil)))))
    (if jf_ret_43 jf_val_43
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(fn CategoryLoader.get_j1_2 [self document]
  (var jf_ret_45 false)
  (var jf_val_45 nil)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) "NAME") (document:getChildNodes)))
      (var loadedCategoryInterface (self.categoryFactoryInterface:getRootInstanceFromNode categoryNode))
      (do
        (values "__jreturn" (self:addProperties loadedCategoryInterface (categoryNode:getChildNodes)))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
              (do
                (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
            (set jf_ret_45 true) (set jf_val_45 nil)))))
    (if jf_ret_45 jf_val_45
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(fn CategoryLoader.get [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:get_j1 ...))
    (do
      (var parent (. (getmetatable CategoryLoader) "__index"))
      (if parent.get
        (do
          (parent.get self ...))
        (do
          (error (.. "No method get takes " (.. count " arguments")))
          (values))))))
(set CategoryLoader.get__jdispatcher CategoryLoader.get)
(fn CategoryLoader.get_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface")))
    (do
      (CategoryLoader.get_j1_1 self ...))
    (do
      (CategoryLoader.get_j1_2 self ...))))
(fn CategoryLoader.getAll_j1_1 [self categoryInterface]
  (var jf_ret_49 false)
  (var jf_val_49 nil)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var document (self:getDoc categoryInterface))
      (do
        (values "__jreturn" (self:getAll document))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
              (do
                (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
            (set jf_ret_49 true) (set jf_val_49 nil)))))
    (if jf_ret_49 jf_val_49
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(fn CategoryLoader.getAll_j1_2 [self document]
  (var jf_ret_51 false)
  (var jf_val_51 nil)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) "NAME") (document:getChildNodes)))
      (var loadedCategoryInterface (self.categoryFactoryInterface:getRootInstanceFromNode categoryNode))
      (do
        (values "__jreturn" (self:addProperties loadedCategoryInterface (categoryNode:getChildNodes)))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
              (do
                (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
            (set jf_ret_51 true) (set jf_val_51 nil)))))
    (if jf_ret_51 jf_val_51
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(fn CategoryLoader.getAll_j2 [self parentCategoryInterface categoryNodeList]
  (var jf_ret_53 false)
  (var jf_val_53 nil)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal categoryNodeList nil))
        (do
          (do
            (var index 0)
            (while (< index (categoryNodeList:getLength))
              (var categoryNode (categoryNodeList:item index))
              (if (and (not (rawequal categoryNode nil)) (rawequal (or (or (and (< (categoryNode:getNodeName) (. (CategoryData.getInstance) "NAME")) (- 1)) (and (> (categoryNode:getNodeName) (. (CategoryData.getInstance) "NAME")) 1)) 0) 0))
                (do
                  (var categoryInterface (self.categoryFactoryInterface:getInstance (: (parentCategoryInterface:getHierarchy) "getRoot") parentCategoryInterface categoryNode))
                  (parentCategoryInterface:addChild categoryInterface)))
              (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
      (do
        (values "__jreturn" parentCategoryInterface)))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
              (do
                (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
            (set jf_ret_53 true) (set jf_val_53 nil)))))
    (if jf_ret_53 jf_val_53
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(fn CategoryLoader.getAll [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getAll_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:getAll_j2 ...))
        (do
          (var parent (. (getmetatable CategoryLoader) "__index"))
          (if parent.getAll
            (do
              (parent.getAll self ...))
            (do
              (error (.. "No method getAll takes " (.. count " arguments")))
              (values))))))))
(set CategoryLoader.getAll__jdispatcher CategoryLoader.getAll)
(fn CategoryLoader.getAll_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface")))
    (do
      (CategoryLoader.getAll_j1_1 self ...))
    (do
      (CategoryLoader.getAll_j1_2 self ...))))
(fn CategoryLoader.addProperties [self loadedCategoryInterface categoryNodeList]
  (var jf_ret_58 false)
  (var jf_val_58 nil)
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal categoryNodeList nil))
        (do
          (do
            (var index 0)
            (while (< index (categoryNodeList:getLength))
              (var categoryNode (categoryNodeList:item index))
              (if (and (not (rawequal categoryNode nil)) (rawequal (or (or (and (< (categoryNode:getNodeName) (. (CategoryData.getInstance) "NAME")) (- 1)) (and (> (categoryNode:getNodeName) (. (CategoryData.getInstance) "NAME")) 1)) 0) 0))
                (do
                  (var categoryPropertiesInterface (CategoryProperties.new categoryNode))
                  (loadedCategoryInterface:addChildProperty categoryPropertiesInterface)))
              (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))))
      (do
        (values "__jreturn" loadedCategoryInterface)))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLLOGGING"))
              (do
                (self.logUtil:put self.commonStrings.FAILURE self self.commonStrings.GET e)))
            (set jf_ret_58 true) (set jf_val_58 nil)))))
    (if jf_ret_58 jf_val_58
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values))))))
(do
  (java_overload CategoryLoader "addProperties" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface"))) (or (= java_a2 nil) (java_is java_a2 "NodeList")))) "ClassOrInterfaceType:CategoryInterface,ClassOrInterfaceType:NodeList"))
CategoryLoader

