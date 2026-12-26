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
(var Node (java_lazy "org.w3c.dom.Node"))
(var DisplayInBrowserContraintsInterface (require "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface"))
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
(set DisplayInBrowserContraints.__index DisplayInBrowserContraints)
(set DisplayInBrowserContraints.className "DisplayInBrowserContraints")
(set DisplayInBrowserContraints.javaClassName "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints")
(set DisplayInBrowserContraints.java_implements " DisplayInBrowserContraintsInterface ")
(do
  (set DisplayInBrowserContraints.java_interfaces (fn []
      [DisplayInBrowserContraintsInterface])))
(fn DisplayInBrowserContraints._init_fields [self]
  (if (= self.frameable_pDisplayInBrowserContraints nil)
    (do
      (set self.frameable_pDisplayInBrowserContraints false)))
  (if (= self.mountable_pDisplayInBrowserContraints nil)
    (do
      (set self.mountable_pDisplayInBrowserContraints false)))
  (if (= self.quickFrameable_pDisplayInBrowserContraints nil)
    (do
      (set self.quickFrameable_pDisplayInBrowserContraints false)))
  (if (= self.mountedLink_pDisplayInBrowserContraints nil)
    (do
      (set self.mountedLink_pDisplayInBrowserContraints nil))))
(fn DisplayInBrowserContraints._jinit [self node]
  (DisplayInBrowserContraints._init_fields self)
  self)
(fn DisplayInBrowserContraints.new [...]
  (var self (setmetatable {} DisplayInBrowserContraints))
  (DisplayInBrowserContraints._jinit self ...)
  self)
(fn DisplayInBrowserContraints.isMountable [self]
  self.mountable_pDisplayInBrowserContraints)
(fn DisplayInBrowserContraints.setMountable [self mountable]
  (set self.mountable_pDisplayInBrowserContraints mountable))
(fn DisplayInBrowserContraints.isFrameable [self]
  self.frameable_pDisplayInBrowserContraints)
(fn DisplayInBrowserContraints.setFrameable [self frameable]
  (set self.frameable_pDisplayInBrowserContraints frameable))
(fn DisplayInBrowserContraints.isQuickFrameable [self]
  self.quickFrameable_pDisplayInBrowserContraints)
(fn DisplayInBrowserContraints.setQuickFrameable [self quickFrameable]
  (set self.quickFrameable_pDisplayInBrowserContraints quickFrameable))
(fn DisplayInBrowserContraints.getMountedLink [self]
  self.mountedLink_pDisplayInBrowserContraints)
(fn DisplayInBrowserContraints.setMountedLink [self mountedLink]
  (set self.mountedLink_pDisplayInBrowserContraints mountedLink))
DisplayInBrowserContraints

