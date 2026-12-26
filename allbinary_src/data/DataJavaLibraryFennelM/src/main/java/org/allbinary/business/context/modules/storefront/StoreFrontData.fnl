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

