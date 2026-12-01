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
(var WeblisketFinder {})
(tset package.loaded "org.allbinary.business.init.WeblisketFinder" WeblisketFinder)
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
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var SubDirectory (java_lazy "org.allbinary.logic.io.file.directory.SubDirectory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set WeblisketFinder.__index WeblisketFinder)
(set WeblisketFinder.className "WeblisketFinder")
(set WeblisketFinder.javaClassName "org.allbinary.business.init.WeblisketFinder")
(fn WeblisketFinder._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.subDirectory (SubDirectory.getInstance)))
(fn WeblisketFinder.getInstance []
  WeblisketFinder.instance_f)
(fn WeblisketFinder._jinit [self]
  (WeblisketFinder._init_fields self)
  self)
(fn WeblisketFinder.new [...]
  (var self (setmetatable {} WeblisketFinder))
  (WeblisketFinder._jinit self ...)
  self)
(fn WeblisketFinder.findAll [self path]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "findAll")
      (do
        (values "__jreturn" (self.subDirectory:search WeblisketFinder.KEY (AbFile.createAbFile path)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "findAll" e)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "findAll" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn WeblisketFinder.getInstallationPath [self file]
  (var (try_ok try_error try_value) (pcall (fn []
      (var filePath (file:getPath))
      (var end_ (- (or (string.find filePath WeblisketFinder.KEY 1 true) 0) 1))
      (if (< end_ 0)
        (do
          (do
            (values "__jreturn" nil)))
        (do
          (do
            (values "__jreturn" (string.sub filePath (+ 0 1) end_))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRELOADERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getInstallationPath" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn WeblisketFinder.main [args]
  (var stringUtil (StringUtil.getInstance))
  (var vector (: (WeblisketFinder.getInstance) "findAll" stringUtil.EMPTY_STRING))
  (print (vector:size))
  (values))
(set WeblisketFinder.instance_f (WeblisketFinder.new))
(set WeblisketFinder.KEY "installerdata.dat")
WeblisketFinder

