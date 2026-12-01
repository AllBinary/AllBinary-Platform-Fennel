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
;; package org.allbinary.globals
(var GLOBALS2 {})
(tset package.loaded "org.allbinary.globals.GLOBALS2" GLOBALS2)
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
(set GLOBALS2.__index GLOBALS2)
(set GLOBALS2.className "GLOBALS2")
(set GLOBALS2.javaClassName "org.allbinary.globals.GLOBALS2")
(fn GLOBALS2._jinit [self]
  self)
(fn GLOBALS2.new []
  (GLOBALS2._jinit (setmetatable {} GLOBALS2)))
(set GLOBALS2.GETCURRENTLOCATION "Get Current Location")
(set GLOBALS2.GETCURRENTHOMELOCATION "Get Current Home Location")
(set GLOBALS2.GENERATEALLSTORES "Generate All Stores")
(set GLOBALS2.LICENSEAGREEMENT "License Agreement")
(set GLOBALS2.CREATEDATABASES "Create Databases")
(set GLOBALS2.VIEWNAME "VIEW_NAME")
(set GLOBALS2.SETSHIPPINGTYPE "Set Shipping Type")
(set GLOBALS2.VIEWSUMMARY "View Summary")
(set GLOBALS2.SET "Set")
(set GLOBALS2.SELECT "Select")
(set GLOBALS2.SELECTNEW "Select New")
(set GLOBALS2.SELECTEXISTING "Select Existing")
(set GLOBALS2.PROCESS "Process")
(set GLOBALS2.LOGINSUCCESS "Login Successful")
(set GLOBALS2.LOGINFAILED "Login Failed")
(set GLOBALS2.NONE "None")
(set GLOBALS2.TOP "Top")
(set GLOBALS2.LEFT "Left")
(set GLOBALS2.RIGHT "Right")
(set GLOBALS2.BACK "Back")
(set GLOBALS2.BOTTOM "Bottom")
(set GLOBALS2.FRONT "Front")
(set GLOBALS2.AUTHORIZE "Authorize")
(set GLOBALS2.AUTHORIZEANDEVALBODY "Authorize AND EVAL BODY")
(set GLOBALS2.AUTHORIZEANDEVALBODYONERROR "Authorize AND EVAL BODY On Error")
(set GLOBALS2.AUTHORIZEORDEREVALBODYONERROR "Authorize Order Eval On Error")
(set GLOBALS2.AUTHORIZEFORMEVALBODYONERROR "Authorize Form Eval On Error")
(set GLOBALS2.AUTHORIZEORDERANDSKIPBODY "Authorize Order Skip")
(set GLOBALS2.AUTHORIZEORDERANDEVALBODY "Authorize Order Eval")
(set GLOBALS2.EDITPRICING "Edit Pricing")
(set GLOBALS2.UPDATEPRICING "Update Pricing")
(set GLOBALS2.SETPAYMENTMETHOD "Set Payment Method")
(set GLOBALS2.BACKUP "Backup")
(set GLOBALS2.RESTORE "Restore")
(set GLOBALS2.SUMMARY "Summary")
(set GLOBALS2.DESCRIPTION "Description")
(set GLOBALS2.IMG "img")
(set GLOBALS2.HREF "href")
(set GLOBALS2.KEYWORD "keyword")
(set GLOBALS2.TYPE "TYPE")
(set GLOBALS2.DATA "DATA")
(set GLOBALS2.NUM "NUM")
(set GLOBALS2.PRICE "PRICE")
(set GLOBALS2.REGISTER "Register")
(set GLOBALS2.CHECKOUT "Checkout")
(set GLOBALS2.ADMINCOMMAND "AdminCommand")
(set GLOBALS2.PROCESSBODYIFNOTAUTHENTICATED "Not Authenticated")
(set GLOBALS2.PROCESSBODYIFAUTHENTICATED "Authenticated")
(set GLOBALS2.PROCESSTRANSACTION "Process Transaction")
(set GLOBALS2.NEWPASSWORD "New Password")
(set GLOBALS2.CHANGEPASSWORD "Change Password")
(set GLOBALS2.JDBCDRIVER "Jdbc Driver")
(set GLOBALS2.WEBAPPPATH "Webapp Path")
(set GLOBALS2.AMOUNTVALUE "Amount Value")
(set GLOBALS2.GETORDERIDFROMSESSION "Get Order Id From Session")
(set GLOBALS2.SETUPPAYMENTMETHODS "Setup Payment Methods")
(set GLOBALS2.CANCELSTOREFRONT "Cancel Store Front")
(set GLOBALS2.ADJUST "Adjust")
(set GLOBALS2.ISASUBSET "Is a Subset")
(set GLOBALS2.NOTASUBSET "Not a Subset")
(set GLOBALS2.GENERATE "Generate")
(set GLOBALS2.VIEW "View")
(set GLOBALS2.EDIT "Edit")
(set GLOBALS2.NEW "New")
(set GLOBALS2.SEARCH "Search")
GLOBALS2

