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
;; package org.allbinary.input.automation.osgi
(var DesktopBundle {})
(tset package.loaded "org.allbinary.input.automation.osgi.DesktopBundle" DesktopBundle)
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
(var JDialog (java_lazy "javax.swing.JDialog"))
(var Bundle (java_lazy "org.osgi.framework.Bundle"))
(var BundleContext (java_lazy "org.osgi.framework.BundleContext"))
(var InputAutomationBundleActivator (java_lazy "bundle.input.automation.InputAutomationBundleActivator"))
(var BasicTextJDialog (java_lazy "org.allbinary.gui.dialog.BasicTextJDialog"))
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
(set DesktopBundle.__index DesktopBundle)
(set DesktopBundle.className "DesktopBundle")
(set DesktopBundle.javaClassName "org.allbinary.input.automation.osgi.DesktopBundle")
(fn DesktopBundle._init_fields [self]
  (if (= self.bundle nil)
    (do
      (set self.bundle nil))))
(fn DesktopBundle._jinit [self]
  (DesktopBundle._init_fields self)
  (var bundleContext (InputAutomationBundleActivator.getBundleContext))
  (if (not (rawequal bundleContext nil))
    (do
      (var bundleArray (bundleContext:getBundles))
      (for [index 0 (- (or bundleArray.n (length bundleArray)) 1)]
        (var bundle (. bundleArray (+ index 1)))
        (var symbolicName (bundle:getSymbolicName))
        (if (rawequal (or (or (and (< symbolicName DesktopBundle.DESKTOP_SYMBOLIC_NAME) (- 1)) (and (> symbolicName DesktopBundle.DESKTOP_SYMBOLIC_NAME) 1)) 0) 0)
          (do
            (set self.bundle bundle)))))
    (do
      (var textJDialog (BasicTextJDialog.new "BundlContext is Null"))
      (textJDialog:setVisible true)))
  self)
(fn DesktopBundle.new [...]
  (var self (setmetatable {} DesktopBundle))
  (DesktopBundle._jinit self ...)
  self)
(fn DesktopBundle.start [self]
  (self.bundle:start)
  (values))
(set DesktopBundle.DESKTOP_SYMBOLIC_NAME "org.knopflerfish.bundle.desktop")
DesktopBundle

