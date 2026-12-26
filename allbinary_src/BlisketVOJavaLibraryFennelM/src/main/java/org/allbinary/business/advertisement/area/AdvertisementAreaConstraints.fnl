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
;; package org.allbinary.business.advertisement.area
(var AdvertisementAreaConstraints {})
(tset package.loaded "org.allbinary.business.advertisement.area.AdvertisementAreaConstraints" AdvertisementAreaConstraints)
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
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var DisplayInBrowserContraints (java_lazy "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints"))
(var DisplayInBrowserContraintsInterface (java_lazy "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface"))
(var TwoDimensionalConstraint (java_lazy "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint"))
(var TwoDimensionalConstraintInterface (java_lazy "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var AdvertisementAreaConstraintsInterface (require "org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface"))
(var AdvertisementAreaData (java_lazy "org.allbinary.business.advertisement.area.AdvertisementAreaData"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set AdvertisementAreaConstraints.__index AdvertisementAreaConstraints)
(set AdvertisementAreaConstraints.className "AdvertisementAreaConstraints")
(set AdvertisementAreaConstraints.javaClassName "org.allbinary.business.advertisement.area.AdvertisementAreaConstraints")
(set AdvertisementAreaConstraints.java_implements " AdvertisementAreaConstraintsInterface ")
(do
  (set AdvertisementAreaConstraints.java_interfaces (fn []
      [AdvertisementAreaConstraintsInterface])))
(fn AdvertisementAreaConstraints._init_fields [self]
  (if (= self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints nil)
    (do
      (set self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints nil)))
  (if (= self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints nil)
    (do
      (set self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints nil))))
(fn AdvertisementAreaConstraints._jinit [self document]
  (AdvertisementAreaConstraints._init_fields self)
  (var node (DomSearchHelper.getNode (. (AdvertisementAreaData.getInstance) "NAME") (document:getChildNodes)))
  (set self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints (DisplayInBrowserContraints.new node))
  (set self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints (TwoDimensionalConstraint.new node))
  self)
(fn AdvertisementAreaConstraints.new [...]
  (var self (setmetatable {} AdvertisementAreaConstraints))
  (AdvertisementAreaConstraints._jinit self ...)
  self)
(fn AdvertisementAreaConstraints.setDisplayInBrowserContraints [self displayInBrowserContraintsInterface]
  (set self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints displayInBrowserContraintsInterface))
(fn AdvertisementAreaConstraints.getTwoDimensionContraints_j1 [self twoDimensionConstraintsInterface]
  (set self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints twoDimensionConstraintsInterface))
(fn AdvertisementAreaConstraints.getDisplayInBrowserContraints [self]
  self.displayInBrowserContraintsInterface_pAdvertisementAreaConstraints)
(fn AdvertisementAreaConstraints.getTwoDimensionContraints_j0 [self]
  self.twoDimensionConstraintsInterface_pAdvertisementAreaConstraints)
(fn AdvertisementAreaConstraints.getTwoDimensionContraints [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getTwoDimensionContraints_j1 ...))
    (do
      (if (= count 0)
        (do
          (self:getTwoDimensionContraints_j0 ...))
        (do
          (error (.. "No method getTwoDimensionContraints takes " (.. count " arguments")))
          (values))))))
(set AdvertisementAreaConstraints.getTwoDimensionContraints__jdispatcher AdvertisementAreaConstraints.getTwoDimensionContraints)
AdvertisementAreaConstraints

