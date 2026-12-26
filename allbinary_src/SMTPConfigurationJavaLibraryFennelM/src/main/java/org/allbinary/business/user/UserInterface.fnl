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
;; package org.allbinary.business.user
(var UserInterface {})
(tset package.loaded "org.allbinary.business.user.UserInterface" UserInterface)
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
(var UserConfigurationInterface (java_lazy "org.allbinary.business.user.modules.configuration.UserConfigurationInterface"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
(var WeblisketSessionInterface (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface"))
(var ValidationInterface (require "org.allbinary.logic.control.validate.ValidationInterface"))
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
(set UserInterface.__index UserInterface)
(set UserInterface.className "UserInterface")
(set UserInterface.javaClassName "org.allbinary.business.user.UserInterface")
(setmetatable UserInterface {"__index" TableMappingInterface})
(do
  (set UserInterface.java_interfaces (fn []
      [TableMappingInterface ValidationInterface])))
(fn UserInterface.setUserName [self value]
  (error "abstract method setUserName")
  (values))
(fn UserInterface.setPrefixName [self value]
  (error "abstract method setPrefixName")
  (values))
(fn UserInterface.setFirstName [self value]
  (error "abstract method setFirstName")
  (values))
(fn UserInterface.setLastName [self value]
  (error "abstract method setLastName")
  (values))
(fn UserInterface.setMiddleName [self value]
  (error "abstract method setMiddleName")
  (values))
(fn UserInterface.setSuffixName [self value]
  (error "abstract method setSuffixName")
  (values))
(fn UserInterface.setCompany [self value]
  (error "abstract method setCompany")
  (values))
(fn UserInterface.setPositionAtCompany [self value]
  (error "abstract method setPositionAtCompany")
  (values))
(fn UserInterface.setMainEmail [self value]
  (error "abstract method setMainEmail")
  (values))
(fn UserInterface.setSecondaryEmail [self value]
  (error "abstract method setSecondaryEmail")
  (values))
(fn UserInterface.setHomePhone [self value]
  (error "abstract method setHomePhone")
  (values))
(fn UserInterface.setCellPhone [self value]
  (error "abstract method setCellPhone")
  (values))
(fn UserInterface.setWorkPhone [self value]
  (error "abstract method setWorkPhone")
  (values))
(fn UserInterface.setOtherContact [self value]
  (error "abstract method setOtherContact")
  (values))
(fn UserInterface.setElectronicContact [self value]
  (error "abstract method setElectronicContact")
  (values))
(fn UserInterface.setFax [self value]
  (error "abstract method setFax")
  (values))
(fn UserInterface.setRole [self aRole]
  (error "abstract method setRole")
  (values))
(fn UserInterface.setEncryption [self value]
  (error "abstract method setEncryption")
  (values))
(fn UserInterface.setSecret [self value]
  (error "abstract method setSecret")
  (values))
(fn UserInterface.setPassword [self value]
  (error "abstract method setPassword")
  (values))
(fn UserInterface.setPermissions [self value]
  (error "abstract method setPermissions")
  (values))
(fn UserInterface.enable [self]
  (error "abstract method enable")
  (values))
(fn UserInterface.setEnable [self enable]
  (error "abstract method setEnable")
  (values))
(fn UserInterface.getUserName [self]
  (error "abstract method getUserName")
  (values))
(fn UserInterface.getPrefixName [self]
  (error "abstract method getPrefixName")
  (values))
(fn UserInterface.getFirstName [self]
  (error "abstract method getFirstName")
  (values))
(fn UserInterface.getLastName [self]
  (error "abstract method getLastName")
  (values))
(fn UserInterface.getMiddleName [self]
  (error "abstract method getMiddleName")
  (values))
(fn UserInterface.getSuffixName [self]
  (error "abstract method getSuffixName")
  (values))
(fn UserInterface.getCompany [self]
  (error "abstract method getCompany")
  (values))
(fn UserInterface.getPositionAtCompany [self]
  (error "abstract method getPositionAtCompany")
  (values))
(fn UserInterface.getMainEmail [self]
  (error "abstract method getMainEmail")
  (values))
(fn UserInterface.getSecondaryEmail [self]
  (error "abstract method getSecondaryEmail")
  (values))
(fn UserInterface.getHomePhone [self]
  (error "abstract method getHomePhone")
  (values))
(fn UserInterface.getCellPhone [self]
  (error "abstract method getCellPhone")
  (values))
(fn UserInterface.getWorkPhone [self]
  (error "abstract method getWorkPhone")
  (values))
(fn UserInterface.getOtherContact [self]
  (error "abstract method getOtherContact")
  (values))
(fn UserInterface.getElectronicContact [self]
  (error "abstract method getElectronicContact")
  (values))
(fn UserInterface.getFax [self]
  (error "abstract method getFax")
  (values))
(fn UserInterface.getRole [self]
  (error "abstract method getRole")
  (values))
(fn UserInterface.getEncryption [self]
  (error "abstract method getEncryption")
  (values))
(fn UserInterface.getSecret [self]
  (error "abstract method getSecret")
  (values))
(fn UserInterface.getPassword [self]
  (error "abstract method getPassword")
  (values))
(fn UserInterface.getPermissions [self]
  (error "abstract method getPermissions")
  (values))
(fn UserInterface.getUserConfigurationInterface [self]
  (error "abstract method getUserConfigurationInterface")
  (values))
(fn UserInterface.setUserConfigurationInterface [self userConfigurationInterface]
  (error "abstract method setUserConfigurationInterface")
  (values))
(fn UserInterface.toPasswordHashMap [self]
  (error "abstract method toPasswordHashMap")
  (values))
(fn UserInterface.validateSession [self weblisketSession]
  (error "abstract method validateSession")
  (values))
(fn UserInterface.updateSession [self weblisketSession]
  (error "abstract method updateSession")
  (values))
(fn UserInterface.isSessionValid [self]
  (error "abstract method isSessionValid")
  (values))
UserInterface

