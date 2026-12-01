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
;; package org.allbinary.logic.control.contraints.display.browser
(var DisplayInBrowserContraintsInterface {})
(tset package.loaded "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface" DisplayInBrowserContraintsInterface)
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
(set DisplayInBrowserContraintsInterface.__index DisplayInBrowserContraintsInterface)
(set DisplayInBrowserContraintsInterface.className "DisplayInBrowserContraintsInterface")
(set DisplayInBrowserContraintsInterface.javaClassName "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface")
(fn DisplayInBrowserContraintsInterface.isMountable [self]
  (error "abstract method isMountable")
  (values))
(fn DisplayInBrowserContraintsInterface.isFrameable [self]
  (error "abstract method isFrameable")
  (values))
(fn DisplayInBrowserContraintsInterface.isQuickFrameable [self]
  (error "abstract method isQuickFrameable")
  (values))
(fn DisplayInBrowserContraintsInterface.setMountable [self canBeMounted]
  (error "abstract method setMountable")
  (values))
(fn DisplayInBrowserContraintsInterface.setFrameable [self canBeFramed]
  (error "abstract method setFrameable")
  (values))
(fn DisplayInBrowserContraintsInterface.setQuickFrameable [self canBeQuickFramed]
  (error "abstract method setQuickFrameable")
  (values))
(fn DisplayInBrowserContraintsInterface.setMountedLink [self mountedLink]
  (error "abstract method setMountedLink")
  (values))
(fn DisplayInBrowserContraintsInterface.getMountedLink [self]
  (error "abstract method getMountedLink")
  (values))
DisplayInBrowserContraintsInterface

