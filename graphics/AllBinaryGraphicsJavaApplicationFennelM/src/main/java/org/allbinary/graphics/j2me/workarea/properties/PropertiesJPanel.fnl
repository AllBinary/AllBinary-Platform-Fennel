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
;; package org.allbinary.graphics.j2me.workarea.properties
(var PropertiesJPanel {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel" PropertiesJPanel)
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
(var swing (java_lazy "javax.swing"))
(var Font (java_lazy "java.awt.Font"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set PropertiesJPanel.__index PropertiesJPanel)
(set PropertiesJPanel.className "PropertiesJPanel")
(set PropertiesJPanel.javaClassName "org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel")
(setmetatable PropertiesJPanel {"__index" JPanel})
(fn PropertiesJPanel._init_fields [self]
  (if (= self.rotateJButton nil)
    (do
      (set self.rotateJButton nil)))
  (if (= self.copyVerticalJButton nil)
    (do
      (set self.copyVerticalJButton nil)))
  (if (= self.leftJButton nil)
    (do
      (set self.leftJButton nil)))
  (if (= self.rotateJPanel nil)
    (do
      (set self.rotateJPanel nil)))
  (if (= self.angleJTextField nil)
    (do
      (set self.angleJTextField nil)))
  (if (= self.workAreaPropertiesJPanel nil)
    (do
      (set self.workAreaPropertiesJPanel nil)))
  (if (= self.modifierJPanel nil)
    (do
      (set self.modifierJPanel nil)))
  (if (= self.upJButton nil)
    (do
      (set self.upJButton nil)))
  (if (= self.jPanel8 nil)
    (do
      (set self.jPanel8 nil)))
  (if (= self.downJButton nil)
    (do
      (set self.downJButton nil)))
  (if (= self.jPanel7 nil)
    (do
      (set self.jPanel7 nil)))
  (if (= self.rightJButton nil)
    (do
      (set self.rightJButton nil)))
  (if (= self.copyHorizontalJButton nil)
    (do
      (set self.copyHorizontalJButton nil))))
(fn PropertiesJPanel._jinit [self]
  (java_super_init JPanel self)
  (PropertiesJPanel._init_fields self)
  (self:initComponents)
  self)
(fn PropertiesJPanel.new [...]
  (var self (setmetatable {} PropertiesJPanel))
  (PropertiesJPanel._jinit self ...)
  self)
(tset PropertiesJPanel "set" (fn [self panel]
  (self.workAreaPropertiesJPanel:add panel)
  (self:repaint)
  (values)))
(do
  (java_overload PropertiesJPanel "set" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel"))))))
(fn PropertiesJPanel.initComponents [self]
  (set self.workAreaPropertiesJPanel (JPanel.new))
  (set self.modifierJPanel (JPanel.new))
  (set self.copyVerticalJButton (JButton.new))
  (set self.copyHorizontalJButton (JButton.new))
  (set self.rotateJPanel (JPanel.new))
  (set self.rotateJButton (JButton.new))
  (set self.angleJTextField (JTextField.new))
  (set self.jPanel7 (JPanel.new))
  (set self.upJButton (JButton.new))
  (set self.downJButton (JButton.new))
  (set self.jPanel8 (JPanel.new))
  (set self.leftJButton (JButton.new))
  (set self.rightJButton (JButton.new))
  (self:setLayout (GridLayout.new 2 1))
  (self.workAreaPropertiesJPanel:setLayout (GridLayout.new))
  (self:add self.workAreaPropertiesJPanel)
  (self.modifierJPanel:setLayout (GridLayout.new 6 0))
  (self.copyVerticalJButton:setFont (Font.new "Dialog" 0 10))
  (self.copyVerticalJButton:setText "Copy Vertical")
  (self.modifierJPanel:add self.copyVerticalJButton)
  (self.copyHorizontalJButton:setFont (Font.new "Dialog" 0 10))
  (self.copyHorizontalJButton:setText "Copy Horizontal")
  (self.modifierJPanel:add self.copyHorizontalJButton)
  (self.rotateJPanel:setLayout (GridLayout.new 1 2))
  (self.rotateJButton:setFont (Font.new "Dialog" 0 10))
  (self.rotateJButton:setText "Rotate")
  (self.rotateJPanel:add self.rotateJButton)
  (self.angleJTextField:setText "Angle")
  (self.rotateJPanel:add self.angleJTextField)
  (self.modifierJPanel:add self.rotateJPanel)
  (self.jPanel7:setLayout (GridLayout.new 1 2))
  (self.upJButton:setFont (Font.new "Dialog" 0 10))
  (self.upJButton:setText "Up")
  (self.jPanel7:add self.upJButton)
  (self.downJButton:setFont (Font.new "Dialog" 0 10))
  (self.downJButton:setText "Down")
  (self.jPanel7:add self.downJButton)
  (self.modifierJPanel:add self.jPanel7)
  (self.jPanel8:setLayout (GridLayout.new 1 2))
  (self.leftJButton:setFont (Font.new "Dialog" 0 10))
  (self.leftJButton:setText "Left")
  (self.jPanel8:add self.leftJButton)
  (self.rightJButton:setFont (Font.new "Dialog" 0 10))
  (self.rightJButton:setText "Right")
  (self.jPanel8:add self.rightJButton)
  (self.modifierJPanel:add self.jPanel8)
  (self:add self.modifierJPanel)
  (values))
(java_overload PropertiesJPanel "initComponents" 0)
PropertiesJPanel

