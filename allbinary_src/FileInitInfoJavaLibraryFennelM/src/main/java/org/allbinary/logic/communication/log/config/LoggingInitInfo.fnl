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
  (var path (+ (URLGLOBALS.getWebappPath) LoggingInitInfo.PACKAGE))
  (var FILEABPATH (AbPath.new path LoggingInitInfo.INITFILENAME))
  (var file (AbFile.createAbFileFromAbPath FILEABPATH))
  (var document (DomDocumentHelper.create (AbFileLocalInputStream.new file)))
  document)
(fn LoggingInitInfo.write []
  (var (try_ok try_error try_value) (pcall (fn []
      (set LoggingInitInfo.hasRead false))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0))))
(fn LoggingInitInfo.read []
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0))))
(fn LoggingInitInfo.setHasRead [value]
  (set LoggingInitInfo.hasRead value))
(fn LoggingInitInfo.updateIfNeeded []
  (if (not LoggingInitInfo.hasRead)
    (do
      (LoggingInitInfo.read)
      (set LoggingInitInfo.hasRead true)
      (if (rawequal LoggingInitInfo.logConfigInfoList nil)
        (do
          (error ((. (require "java.lang.Exception") "new") "Read Failed") 0))))))
(fn LoggingInitInfo.isValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(tset LoggingInitInfo "set" (fn [logConfigInfoVector]
  (set LoggingInitInfo.logConfigInfoList logConfigInfoVector)))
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
  (var (try_ok try_error try_value) (pcall (fn []
      (var document (LoggingInitInfo.getDoc))
      (do
        (values "__jreturn" (XmlDocumentHelper.toString document))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      "Error")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (set LoggingInitInfo.__tostring (fn [self]
      (self:toString))))
(set LoggingInitInfo.INITFILENAME "logConfig.xml")
(set LoggingInitInfo.PACKAGE (. (PATH_GLOBALS.getInstance) "INIT_PATH"))
(set LoggingInitInfo.logConfigInfoList nil)
(set LoggingInitInfo.hasRead false)
LoggingInitInfo

