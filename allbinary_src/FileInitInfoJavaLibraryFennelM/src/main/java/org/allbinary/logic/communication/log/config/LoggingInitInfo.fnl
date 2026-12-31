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
;; package org.allbinary.logic.communication.log.config
(var LoggingInitInfo {})
(tset package.loaded "org.allbinary.logic.communication.log.config.LoggingInitInfo" LoggingInitInfo)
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
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var AbFileLocalInputStream (java_lazy "org.allbinary.logic.io.AbFileLocalInputStream"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var LogConfig (java_lazy "org.allbinary.logic.communication.log.config.LogConfig"))
(var LogConfigData (java_lazy "org.allbinary.logic.communication.log.config.LogConfigData"))
(var LogConfigsData (java_lazy "org.allbinary.logic.communication.log.config.LogConfigsData"))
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
(set LoggingInitInfo.__index LoggingInitInfo)
(set LoggingInitInfo.className "LoggingInitInfo")
(set LoggingInitInfo.javaClassName "org.allbinary.logic.communication.log.config.LoggingInitInfo")
(fn LoggingInitInfo._jinit [self]
  self)
(fn LoggingInitInfo.new [...]
  (var self (setmetatable {} LoggingInitInfo))
  (LoggingInitInfo._jinit self ...)
  self)
(fn LoggingInitInfo.getDoc []
  (do
    (if (= LoggingInitInfo.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var path (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") LoggingInitInfo.PACKAGE)))
    (var FILEABPATH (AbPath.new path LoggingInitInfo.INITFILENAME))
    (var file (AbFile.createAbFileFromAbPath FILEABPATH))
    (var document (DomDocumentHelper.create (AbFileLocalInputStream.new file)))
    document))
(fn LoggingInitInfo.write []
  (do
    (if (= LoggingInitInfo.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (set LoggingInitInfo.hasRead false))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (error e 0)))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn LoggingInitInfo.read []
  (do
    (if (= LoggingInitInfo.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var (try_ok try_error try_value) (pcall (fn []
      (var document (LoggingInitInfo.getDoc))
      (var logConfigsNodeList (document:getElementsByTagName (. (LogConfigsData.getInstance) "NAME")))
      (var logConfigsNode (logConfigsNodeList:item 0))
      (var logConfigNodeVector (DomSearchHelper.getAllNodes (. (LogConfigData.getInstance) "NAME") (logConfigsNode:getChildNodes)))
      (set LoggingInitInfo.logConfigInfoList (BasicArrayListD.new))
      (var size (logConfigNodeVector:size))
      (for [i 0 (- size 1)]
        (var node (logConfigNodeVector:get i))
        (var logConfigInfo (LogConfig.new node))
        (LoggingInitInfo.logConfigInfoList:add logConfigInfo)))))
    (if (not try_ok)
      (do
        (set try_error ((. (require "allbinary_java") "throwable") try_error))
        (if ((. (require "allbinary_java") "catches") try_error "Exception")
          (do
            (set try_ok true)
            (var e try_error)
            (error e 0)))))
    (if (not try_ok)
      (do
        (error try_error 0)))))
(fn LoggingInitInfo.setHasRead [value]
  (do
    (if (= LoggingInitInfo.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set LoggingInitInfo.hasRead value)))
(fn LoggingInitInfo.updateIfNeeded []
  (do
    (if (= LoggingInitInfo.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not LoggingInitInfo.hasRead)
      (do
        (LoggingInitInfo.read)
        (set LoggingInitInfo.hasRead true)
        (if (rawequal LoggingInitInfo.logConfigInfoList nil)
          (do
            (error ((. (require "java.lang.Exception") "new") "Read Failed") 0)))))))
(fn LoggingInitInfo.isValid [self]
  (var jf_ret_30 false)
  (var jf_val_30 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_30 true) (set jf_val_30 false)))))
  (if jf_ret_30 jf_val_30
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(tset LoggingInitInfo "set" (fn [logConfigInfoVector]
  (do
    (if (= LoggingInitInfo.CLASS_LOCK_OBJECT nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set LoggingInitInfo.logConfigInfoList logConfigInfoVector))))
(fn LoggingInitInfo.get []
  (LoggingInitInfo.updateIfNeeded)
  LoggingInitInfo.logConfigInfoList)
(fn LoggingInitInfo.getTypeNameList []
  (LoggingInitInfo.updateIfNeeded)
  (var allLogTypeVector (BasicArrayListD.new))
  (var size (LoggingInitInfo.logConfigInfoList:size))
  (for [index 0 (- size 1)]
    (var logConfigInfo (. LoggingInitInfo.logConfigInfoList.objectArray (+ index 1)))
    (var logTypeVector (logConfigInfo:getTypeVector))
    (if (logConfigInfo:isEnabled)
      (do
        (allLogTypeVector:addAllList logTypeVector))))
  allLogTypeVector)
(fn LoggingInitInfo.getTypeList []
  (LoggingInitInfo.updateIfNeeded)
  (var allLogTypeVector (BasicArrayListD.new))
  (var size (LoggingInitInfo.logConfigInfoList:size))
  (for [index 0 (- size 1)]
    (var logConfigInfo (. LoggingInitInfo.logConfigInfoList.objectArray (+ index 1)))
    (var logTypeVector (logConfigInfo:getTypeVector))
    (if (logConfigInfo:isEnabled)
      (do
        (allLogTypeVector:addAllList logTypeVector))))
  allLogTypeVector)
(fn LoggingInitInfo.getNumberOfLogConfigs [self]
  (LoggingInitInfo.logConfigInfoList:size))
(fn LoggingInitInfo.toString [self]
  (var jf_ret_39 false)
  (var jf_val_39 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var document (LoggingInitInfo.getDoc))
      (do
        (values "__jreturn" (XmlDocumentHelper.toString document))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (set jf_ret_39 true) (set jf_val_39 "Error")))))
  (if jf_ret_39 jf_val_39
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(do
  (set LoggingInitInfo.__tostring (fn [self]
      (self:toString))))
(set LoggingInitInfo.CLASS_LOCK_OBJECT {})
(set LoggingInitInfo.INITFILENAME "logConfig.xml")
(set LoggingInitInfo.PACKAGE (. (PATH_GLOBALS.getInstance) "INIT_PATH"))
(set LoggingInitInfo.logConfigInfoList nil)
(set LoggingInitInfo.hasRead false)
LoggingInitInfo

