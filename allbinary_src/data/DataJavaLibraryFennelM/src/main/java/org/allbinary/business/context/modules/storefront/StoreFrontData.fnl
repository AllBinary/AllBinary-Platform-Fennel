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
;; package org.allbinary.business.context.modules.storefront
(var StoreFrontData {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.StoreFrontData" StoreFrontData)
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
(set StoreFrontData.__index StoreFrontData)
(set StoreFrontData.className "StoreFrontData")
(set StoreFrontData.javaClassName "org.allbinary.business.context.modules.storefront.StoreFrontData")
(fn StoreFrontData._init_fields [self]
  (set self.CANCEL "Cancel Store Front")
  (set self.SELECT "Select Store Front")
  (set self.INSTALL "Install Store Front")
  (set self.INSTALL_COMPLETE "Install Store Front Complete")
  (set self.NAME "STOREFRONT_NAME")
  (set self.CURRENTHOSTNAME "STOREFRONT_CURRENTHOSTNAME")
  (set self.CURRENTHOSTNAMEPATH "STOREFRONT_CURRENTHOSTNAMEPATH")
  (set self.CURRENTHOMEHOSTNAME "STOREFRONT_CURRENTHOMEHOSTNAME")
  (set self.CURRENTHOMEHOSTNAMEPATH "STOREFRONT_CURRENTHOMEHOSTNAMEPATH")
  (set self.HOMEHOSTNAME "STOREFRONT_HOMEHOSTNAME")
  (set self.HOMEHOSTNAMEPATH "STOREFRONT_HOMEHOSTNAMEPATH")
  (set self.HOSTNAME "STOREFRONT_HOSTNAME")
  (set self.HOSTNAMEPATH "STOREFRONT_HOSTNAMEPATH")
  (set self.TESTHOMEHOSTNAME "STOREFRONT_TESTHOMEHOSTNAME")
  (set self.TESTHOMEHOSTNAMEPATH "STOREFRONT_TESTHOMEHOSTNAMEPATH")
  (set self.TESTHOSTNAME "STOREFRONT_TESTHOSTNAME")
  (set self.TESTHOSTNAMEPATH "STOREFRONT_TESTHOSTNAMEPATH")
  (set self.IMAGEPATH "STOREFRONT_IMAGEPATH")
  (set self.STATICPATH "STOREFRONT_STATICPATH")
  (set self.CATEGORYPATH "STOREFRONT_CATEGORYPATH")
  (set self.INVENTORYCONTROL "STOREFRONT_INVENTORYCONTROL")
  (set self.CONFIGURATION "STOREFRONT_CONFIGURATION")
  (set self.SUBSTORES "STOREFRONT_SUBSTORES")
  (set self.TAGLOCATION "STOREFRONT_TAGLOCATION")
  (set self.PACKAGELOCATION "STOREFRONT_PACKAGELOCATION")
  (set self.FTP "STOREFRONT_FTP")
  (set self.FTPPATH "STOREFRONT_FTPPATH")
  (set self.FTPUSERNAME "STOREFRONT_FTPUSERNAME")
  (set self.FTPPASSWORD "STOREFRONT_FTPPASSWORD")
  (set self.TESTFTP "STOREFRONT_TESTFTP")
  (set self.TESTFTPPATH "STOREFRONT_TESTFTPPATH")
  (set self.TESTFTPUSERNAME "STOREFRONT_TESTFTPUSERNAME")
  (set self.TESTFTPPASSWORD "STOREFRONT_TESTFTPPASSWORD")
  (set self.SELECTSTORENAME "STOREFRONT_SELECTSTORENAME"))
(fn StoreFrontData._jinit [self]
  (StoreFrontData._init_fields self)
  self)
(fn StoreFrontData.new []
  (StoreFrontData._jinit (setmetatable {} StoreFrontData)))
(fn StoreFrontData.getInstance []
  StoreFrontData.instance_f)
(set StoreFrontData.instance_f (StoreFrontData.new))
StoreFrontData

