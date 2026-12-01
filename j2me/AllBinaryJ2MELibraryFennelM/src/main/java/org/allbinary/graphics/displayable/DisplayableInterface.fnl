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
;; package org.allbinary.graphics.displayable
(var DisplayableInterface {})
(tset package.loaded "org.allbinary.graphics.displayable.DisplayableInterface" DisplayableInterface)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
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
(set DisplayableInterface.__index DisplayableInterface)
(set DisplayableInterface.className "DisplayableInterface")
(set DisplayableInterface.javaClassName "org.allbinary.graphics.displayable.DisplayableInterface")
(fn DisplayableInterface.addCommand [self cmd]
  (error "abstract method addCommand")
  (values))
(fn DisplayableInterface.getHeight [self]
  (error "abstract method getHeight")
  (values))
(fn DisplayableInterface.getWidth [self]
  (error "abstract method getWidth")
  (values))
(fn DisplayableInterface.removeCommand [self cmd]
  (error "abstract method removeCommand")
  (values))
(fn DisplayableInterface.setCommandListener [self l]
  (error "abstract method setCommandListener")
  (values))
DisplayableInterface

