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
(var JDialog (java_lazy "javax.swing.JDialog"))
(var Bundle (java_lazy "org.osgi.framework.Bundle"))
(var BundleContext (java_lazy "org.osgi.framework.BundleContext"))
(var InputAutomationBundleActivator (java_lazy "bundle.input.automation.InputAutomationBundleActivator"))
(var BasicTextJDialog (java_lazy "org.allbinary.gui.dialog.BasicTextJDialog"))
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
(set DesktopBundle.__index DesktopBundle)
(set DesktopBundle.className "DesktopBundle")
(set DesktopBundle.javaClassName "org.allbinary.input.automation.osgi.DesktopBundle")
(fn DesktopBundle._init_fields [self]
  (if (= self.bundle_pDesktopBundle nil)
    (do
      (set self.bundle_pDesktopBundle nil))))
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
            (set self.bundle_pDesktopBundle bundle)))))
    (do
      (var textJDialog (BasicTextJDialog.new "BundlContext is Null"))
      (textJDialog:setVisible true)))
  self)
(fn DesktopBundle.new [...]
  (var self (setmetatable {} DesktopBundle))
  (DesktopBundle._jinit self ...)
  self)
(fn DesktopBundle.start [self]
  (self.bundle_pDesktopBundle:start)
  (values))
(set DesktopBundle.DESKTOP_SYMBOLIC_NAME "org.knopflerfish.bundle.desktop")
DesktopBundle

