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
(var LicenseInitInfoUtil {})
(tset package.loaded "org.allbinary.business.init.LicenseInitInfoUtil" LicenseInitInfoUtil)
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
(var LicenseInitInfo (java_lazy "org.allbinary.business.init.LicenseInitInfo"))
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
(set LicenseInitInfoUtil.__index LicenseInitInfoUtil)
(set LicenseInitInfoUtil.className "LicenseInitInfoUtil")
(set LicenseInitInfoUtil.javaClassName "org.allbinary.business.init.LicenseInitInfoUtil")
(fn LicenseInitInfoUtil._init_fields [self]
  (set self.INITFILENAME "licenseinitdata.dat")
  (set self.ABOUT "about")
  (set self.PRIVACY_POLICY "privacy_policy")
  (set self.OFFICIAL_ALLBINARY_SERVICES_SERVER "https://services.allbinary.com/LicServ/serverssl.php"))
(fn LicenseInitInfoUtil.getInstance []
  LicenseInitInfoUtil.instance_f)
(fn LicenseInitInfoUtil.setFilePath [self filePath] nil)
(fn LicenseInitInfoUtil._jinit [self]
  (LicenseInitInfoUtil._init_fields self)
  self)
(fn LicenseInitInfoUtil.new [...]
  (var self (setmetatable {} LicenseInitInfoUtil))
  (LicenseInitInfoUtil._jinit self ...)
  self)
(fn LicenseInitInfoUtil.write [self initData] nil)
(fn LicenseInitInfoUtil.read [self]
  (self:readAgain 0))
(fn LicenseInitInfoUtil.readAgain [self initializeCounter]
  (var licenseInitInfo (LicenseInitInfo.new))
  (licenseInitInfo:clearServers)
  (licenseInitInfo:addServer self.OFFICIAL_ALLBINARY_SERVICES_SERVER)
  licenseInitInfo)
(set LicenseInitInfoUtil.instance_f (LicenseInitInfoUtil.new))
LicenseInitInfoUtil

