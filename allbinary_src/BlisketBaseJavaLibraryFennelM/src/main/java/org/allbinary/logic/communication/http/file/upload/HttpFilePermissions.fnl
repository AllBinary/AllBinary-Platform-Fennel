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
;; package org.allbinary.logic.communication.http.file.upload
(var HttpFilePermissions {})
(tset package.loaded "org.allbinary.logic.communication.http.file.upload.HttpFilePermissions" HttpFilePermissions)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicUserRoleFactory (java_lazy "org.allbinary.business.user.role.BasicUserRoleFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var FileUploadData (java_lazy "org.allbinary.logic.communication.http.file.upload.FileUploadData"))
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
(set HttpFilePermissions.__index HttpFilePermissions)
(set HttpFilePermissions.className "HttpFilePermissions")
(set HttpFilePermissions.javaClassName "org.allbinary.logic.communication.http.file.upload.HttpFilePermissions")
(fn HttpFilePermissions._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.file nil)
    (do
      (set self.file nil)))
  (set self.userRoles (BasicArrayListD.new)))
(fn HttpFilePermissions._jinit [self fullPath]
  (HttpFilePermissions._init_fields self)
  (set self.file (AbFile.createAbFileFromAbPath (AbPath.new (fullPath:toFileSystemString) (. (FileUploadData.getInstance) "FILE"))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Loading Privileges: ") ((. (require "allbinary_java") "to_string") (fullPath:toFileSystemString))) self self.commonStrings.CONSTRUCTOR)))
  (if (self:isFile)
    (do
      (self.userRoles:add (. (BasicUserRoleFactory.getInstance) "ADMINISTRATOR"))))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "User Roles: ") ((. (require "allbinary_java") "to_string") self.userRoles)) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn HttpFilePermissions.new [...]
  (var self (setmetatable {} HttpFilePermissions))
  (HttpFilePermissions._jinit self ...)
  self)
(fn HttpFilePermissions.isFile [self]
  (self.file:isFile))
(fn HttpFilePermissions.getUserRoles [self]
  self.userRoles)
HttpFilePermissions

