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
(var DisplayInBrowserContraints {})
(tset package.loaded "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints" DisplayInBrowserContraints)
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
(var Node (java_lazy "org.w3c.dom.Node"))
(var DisplayInBrowserContraintsInterface (require "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface"))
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
(set DisplayInBrowserContraints.__index DisplayInBrowserContraints)
(set DisplayInBrowserContraints.className "DisplayInBrowserContraints")
(set DisplayInBrowserContraints.javaClassName "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints")
(set DisplayInBrowserContraints.java_implements " DisplayInBrowserContraintsInterface ")
(do
  (set DisplayInBrowserContraints.java_interfaces (fn []
      [DisplayInBrowserContraintsInterface])))
(fn DisplayInBrowserContraints._init_fields [self]
  (if (= self.frameable nil)
    (do
      (set self.frameable false)))
  (if (= self.mountable nil)
    (do
      (set self.mountable false)))
  (if (= self.quickFrameable nil)
    (do
      (set self.quickFrameable false)))
  (if (= self.mountedLink nil)
    (do
      (set self.mountedLink nil))))
(fn DisplayInBrowserContraints._jinit [self node]
  (DisplayInBrowserContraints._init_fields self)
  self)
(fn DisplayInBrowserContraints.new [...]
  (var self (setmetatable {} DisplayInBrowserContraints))
  (DisplayInBrowserContraints._jinit self ...)
  self)
(fn DisplayInBrowserContraints.isMountable [self]
  self.mountable)
(fn DisplayInBrowserContraints.setMountable [self mountable]
  (set self.mountable mountable))
(fn DisplayInBrowserContraints.isFrameable [self]
  self.frameable)
(fn DisplayInBrowserContraints.setFrameable [self frameable]
  (set self.frameable frameable))
(fn DisplayInBrowserContraints.isQuickFrameable [self]
  self.quickFrameable)
(fn DisplayInBrowserContraints.setQuickFrameable [self quickFrameable]
  (set self.quickFrameable quickFrameable))
(fn DisplayInBrowserContraints.getMountedLink [self]
  self.mountedLink)
(fn DisplayInBrowserContraints.setMountedLink [self mountedLink]
  (set self.mountedLink mountedLink))
DisplayInBrowserContraints

