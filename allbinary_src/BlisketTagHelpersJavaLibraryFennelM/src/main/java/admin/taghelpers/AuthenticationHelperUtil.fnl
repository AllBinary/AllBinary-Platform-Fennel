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
(var AuthenticationHelperUtil {})
(tset package.loaded "admin.taghelpers.AuthenticationHelperUtil" AuthenticationHelperUtil)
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
(var BasicUserRole (java_lazy "org.allbinary.business.user.role.BasicUserRole"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var HttpFilePermissions (java_lazy "org.allbinary.logic.communication.http.file.upload.HttpFilePermissions"))
(var HttpRequestUtil (java_lazy "org.allbinary.logic.communication.http.request.HttpRequestUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var AuthenticationHelper (java_lazy "admin.taghelpers.AuthenticationHelper"))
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
(set AuthenticationHelperUtil.__index AuthenticationHelperUtil)
(set AuthenticationHelperUtil.className "AuthenticationHelperUtil")
(set AuthenticationHelperUtil.javaClassName "admin.taghelpers.AuthenticationHelperUtil")
(fn AuthenticationHelperUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn AuthenticationHelperUtil._jinit [self]
  (AuthenticationHelperUtil._init_fields self)
  self)
(fn AuthenticationHelperUtil.new []
  (AuthenticationHelperUtil._jinit (setmetatable {} AuthenticationHelperUtil)))
(fn AuthenticationHelperUtil.getInstance []
  AuthenticationHelperUtil.instance_f)
(fn AuthenticationHelperUtil.isAuthorized [self authenticationHelper filePath]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") filePath)) self "isAuthorized()")))
  (var endIndex (: (HttpRequestUtil.getInstance) "getLastSeparatorIndex" filePath))
  (var fullPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) ((. (require "allbinary_java") "to_string") (string.sub filePath (+ 0 1) endIndex))) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var downloadFilePermissions (HttpFilePermissions.new fullPath))
  (var userRoles (downloadFilePermissions:getUserRoles))
  (var userRole (authenticationHelper:getRole))
  (var basicUserRole (userRole:getBasicUserRole))
  (if (userRoles:contains basicUserRole)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF "Authorized" self "isAuthorized()")))
      true)
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Not Authorized: ") ((. (require "allbinary_java") "to_string") (tostring basicUserRole))) self "isAuthorized()")))
      false)))
(set AuthenticationHelperUtil.instance_f (AuthenticationHelperUtil.new))
AuthenticationHelperUtil

