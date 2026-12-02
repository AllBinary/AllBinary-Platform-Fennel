;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.view
(var NullEmulatorView {})
(tset package.loaded "org.allbinary.view.NullEmulatorView" NullEmulatorView)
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
(var Displayable (java_lazy "javax.microedition.lcdui.Displayable"))
(var MIDlet (java_lazy "javax.microedition.midlet.MIDlet"))
(var EmulatorViewInterface (require "org.allbinary.view.EmulatorViewInterface"))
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
(set NullEmulatorView.__index NullEmulatorView)
(set NullEmulatorView.className "NullEmulatorView")
(set NullEmulatorView.javaClassName "org.allbinary.view.NullEmulatorView")
(set NullEmulatorView.java_implements " EmulatorViewInterface ")
(do
  (set NullEmulatorView.java_interfaces (fn []
      [EmulatorViewInterface])))
(fn NullEmulatorView._jinit [self]
  self)
(fn NullEmulatorView.new []
  (NullEmulatorView._jinit (setmetatable {} NullEmulatorView)))
(fn NullEmulatorView.setMidlet [self midlet] nil)
(fn NullEmulatorView.onEmulatorInitComplete [self midletActivity] nil)
(fn NullEmulatorView.onSetDisplayable [self displayable] nil)
(set NullEmulatorView.NULL_EMULATOR_VIEW (NullEmulatorView.new))
NullEmulatorView

