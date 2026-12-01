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
(var InitInfoInterface {})
(tset package.loaded "org.allbinary.business.init.InitInfoInterface" InitInfoInterface)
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
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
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
(set InitInfoInterface.__index InitInfoInterface)
(set InitInfoInterface.className "InitInfoInterface")
(set InitInfoInterface.javaClassName "org.allbinary.business.init.InitInfoInterface")
(fn InitInfoInterface.isTesting [self]
  (error "abstract method isTesting")
  (values))
(fn InitInfoInterface.getTesting [self]
  (error "abstract method getTesting")
  (values))
(fn InitInfoInterface.getTestHtmlPath [self]
  (error "abstract method getTestHtmlPath")
  (values))
(fn InitInfoInterface.getMainPath [self]
  (error "abstract method getMainPath")
  (values))
(fn InitInfoInterface.setTesting [self value]
  (error "abstract method setTesting")
  (values))
(fn InitInfoInterface.setTestHtmlPath [self value]
  (error "abstract method setTestHtmlPath")
  (values))
(fn InitInfoInterface.setMainPath [self value]
  (error "abstract method setMainPath")
  (values))
(fn InitInfoInterface.isTestingValid [self testing]
  (error "abstract method isTestingValid")
  (values))
(fn InitInfoInterface.isTestHtmlPathValid [self value]
  (error "abstract method isTestHtmlPathValid")
  (values))
(fn InitInfoInterface.isMainPathValid [self value]
  (error "abstract method isMainPathValid")
  (values))
InitInfoInterface

