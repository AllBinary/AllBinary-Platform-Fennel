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
;; package org.allbinary.business.init
(var InitInfo {})
(tset package.loaded "org.allbinary.business.init.InitInfo" InitInfo)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var BooleanUtil (java_lazy "org.allbinary.logic.java.bool.BooleanUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var InitException (java_lazy "org.allbinary.business.init.InitException"))
(var InitInfoEntity (java_lazy "org.allbinary.business.init.InitInfoEntity"))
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
(set InitInfo.__index InitInfo)
(set InitInfo.className "InitInfo")
(set InitInfo.javaClassName "org.allbinary.business.init.InitInfo")
(fn InitInfo._init_fields [self]
  (set self.lockObject_pInitInfo {})
  (set self.TESTING "TESTING")
  (set self.MAINPATH "MAINPATH")
  (set self.TESTHTMLPATH "TESTHTMLPATH")
  (set self.testing_pInitInfo nil)
  (set self.mainPath_pInitInfo nil)
  (set self.testHtmlPath_pInitInfo nil)
  (set self.hasRead_pInitInfo false))
(fn InitInfo.getInstance []
  InitInfo.instance_f)
(fn InitInfo._jinit [self]
  (InitInfo._init_fields self)
  self)
(fn InitInfo.new [...]
  (var self (setmetatable {} InitInfo))
  (InitInfo._jinit self ...)
  self)
(fn InitInfo.set_j0 [self]
  (do
    (if (= self.lockObject_pInitInfo nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var initInfoEntity (InitInfoEntity.new))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
        (do
          (PreLogUtil.put "created entity" "InitInfo" "set()")))
      (if (not (pick-values 1 (initInfoEntity:is)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (PreLogUtil.put "adding" "InitInfo" "set()")))
          (initInfoEntity:add))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADER"))
            (do
              (PreLogUtil.put "update" "InitInfo" "set()")))
          (initInfoEntity:update)))
      (set self.hasRead_pInitInfo false))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
              (do
                (PreLogUtil.putOE "error" "InitInfo" "set()" e)))))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn InitInfo.set_j1 [self hashMap]
  (do
    (if (= self.lockObject_pInitInfo nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (set self.testing_pInitInfo (hashMap:get self.TESTING))
      (set self.mainPath_pInitInfo (AbPath.new (hashMap:get self.MAINPATH) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (set self.testHtmlPath_pInitInfo (AbPath.new (hashMap:get self.TESTHTMLPATH) (. (StringUtil.getInstance) "EMPTY_STRING"))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
              (do
                (PreLogUtil.putOE "error" "InitInfo" "set()" e)))))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(tset InitInfo "set" (fn [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:set_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:set_j1 ...))
        (do
          (error (.. "No method set takes " (.. count " arguments")))
          (values)))))))
(set InitInfo.set__jdispatcher (. InitInfo "set"))
(fn InitInfo.get [self]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (do
    (if (= self.lockObject_pInitInfo nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (set self.testing_pInitInfo nil)
      (set self.mainPath_pInitInfo nil)
      (set self.testHtmlPath_pInitInfo nil)
      (var initInfoEntity (InitInfoEntity.new))
      (initInfoEntity:get)
      (values))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
              (do
                (PreLogUtil.putOE "error" "InitInfo" "set()" e)))
            (set jf_ret_30 true)))))
    (if jf_ret_30 jf_val_30
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))))))
(fn InitInfo.setHasRead [self value]
  (do
    (if (= self.lockObject_pInitInfo nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.hasRead_pInitInfo value)))
(fn InitInfo.updateIfNeeded [self]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (do
    (if (= self.lockObject_pInitInfo nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (if (not self.hasRead_pInitInfo)
        (do
          (set self.hasRead_pInitInfo true)
          (self:get))))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
              (do
                (PreLogUtil.putOE "error" "InitInfo" "updateIfNeeded()" e)))
            (set jf_ret_33 true)))))
    (if jf_ret_33 jf_val_33
      (do
      (if (not try_ok)
        (do
          (error try_error 0)))))))
(fn InitInfo.isTesting [self]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:updateIfNeeded)
      (do
        (values "__jreturn" (: (BooleanUtil.getInstance) "getFromString" self.testing_pInitInfo))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
            (do
              (PreLogUtil.putOE "error" "InitInfo" "updateIfNeeded()" e)))
          (set jf_ret_35 true) (set jf_val_35 false)))))
  (if jf_ret_35 jf_val_35
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn InitInfo.getTesting [self]
  (self:updateIfNeeded)
  self.testing_pInitInfo)
(fn InitInfo.getTestHtmlPath [self]
  (self:updateIfNeeded)
  (if (not (rawequal self.testHtmlPath_pInitInfo nil))
    (do
      ((. (require "allbinary_java") "to_string") self.testHtmlPath_pInitInfo))
    (do
      nil)))
(fn InitInfo.getMainPath [self]
  (self:updateIfNeeded)
  (if (not (rawequal self.mainPath_pInitInfo nil))
    (do
      ((. (require "allbinary_java") "to_string") self.mainPath_pInitInfo))
    (do
      nil)))
(fn InitInfo.setTesting [self value]
  (set self.testing_pInitInfo value))
(fn InitInfo.setTestHtmlPath [self value]
  (set self.testHtmlPath_pInitInfo value))
(fn InitInfo.setMainPath [self value]
  (set self.mainPath_pInitInfo value))
(fn InitInfo.isMainPathValid [self abPath]
  true)
(fn InitInfo.isTestHtmlPathValid [self abPath]
  true)
(fn InitInfo.isTestingValid [self testing]
  (: (BooleanUtil.getInstance) "isStringBoolean" testing))
(fn InitInfo.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put self.TESTING (self:getTesting))
  (hashMap:put self.MAINPATH (self:getMainPath))
  (hashMap:put self.TESTHTMLPATH (self:getTestHtmlPath))
  hashMap)
(set InitInfo.instance_f (InitInfo.new))
InitInfo

