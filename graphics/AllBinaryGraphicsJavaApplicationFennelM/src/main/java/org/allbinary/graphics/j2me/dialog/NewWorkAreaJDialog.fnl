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
;; package org.allbinary.graphics.j2me.dialog
(var NewWorkAreaJDialog {})
(tset package.loaded "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog" NewWorkAreaJDialog)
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
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var GraphicsException (java_lazy "org.allbinary.graphics.j2me.GraphicsException"))
(var MyFrame (java_lazy "org.allbinary.graphics.j2me.MyFrame"))
(var WorkAreaJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel"))
(var WorkAreaJPanelInterface (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface"))
(var Frame (java_lazy "java.awt.Frame"))
(var WindowAdapter (java_lazy "java.awt.event.WindowAdapter"))
(var WindowEvent (java_lazy "java.awt.event.WindowEvent"))
(var JDialog (java_lazy "javax.swing.JDialog"))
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
(set NewWorkAreaJDialog.__index NewWorkAreaJDialog)
(set NewWorkAreaJDialog.className "NewWorkAreaJDialog")
(set NewWorkAreaJDialog.javaClassName "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog")
(setmetatable NewWorkAreaJDialog {"__index" JDialog})
(fn NewWorkAreaJDialog._init_fields [self]
  (if (= self.parent nil)
    (do
      (set self.parent nil)))
  (if (= self.dimension nil)
    (do
      (set self.dimension nil)))
  (if (= self.xSizeJTextField nil)
    (do
      (set self.xSizeJTextField nil)))
  (if (= self.ySizeJTextField nil)
    (do
      (set self.ySizeJTextField nil)))
  (if (= self.nameJTextField nil)
    (do
      (set self.nameJTextField nil))))
(fn NewWorkAreaJDialog._jinit [self parent modal dimension newName]
  (java_super_init JDialog self parent modal)
  (NewWorkAreaJDialog._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:initComponents)
      (set self.parent parent)
      (set self.xSizeJTextField (JTextField.new "12"))
      (set self.ySizeJTextField (JTextField.new "12"))
      (set self.nameJTextField (JTextField.new newName))
      (set self.dimension dimension)
      (var submitButton (JButton.new "Ok"))
      (submitButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (var (try_ok try_error try_value) (pcall (fn []
      (: (or (and self.disposeNewDialog self) java_outer_self) "disposeNewDialog")
      (values))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e))))))))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
      (self:setSize 150 100)
      (: (self:getContentPane) "setLayout" (GridLayout.new 5 2))
      (: (self:getContentPane) "add" (JLabel.new "Please enter"))
      (: (self:getContentPane) "add" (JLabel.new " the size."))
      (: (self:getContentPane) "add" (JLabel.new "Name:"))
      (: (self:getContentPane) "add" self.nameJTextField)
      (: (self:getContentPane) "add" (JLabel.new "X: "))
      (: (self:getContentPane) "add" self.xSizeJTextField)
      (: (self:getContentPane) "add" (JLabel.new "Y: "))
      (: (self:getContentPane) "add" self.ySizeJTextField)
      (: (self:getContentPane) "add" submitButton)
      (self:show)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  self)
(fn NewWorkAreaJDialog.new [...]
  (var self (setmetatable {} NewWorkAreaJDialog))
  (NewWorkAreaJDialog._jinit self ...)
  self)
(fn NewWorkAreaJDialog.disposeNewDialog [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var canvasWidth (self.xSizeJTextField:getText))
      (var canvasHeight (self.ySizeJTextField:getText))
      (var newName (self.nameJTextField:getText))
      (if (rawequal newName nil)
        (do
          (error (GraphicsException.new "No Name" self "disposeNewDialog") 0)))
      (var workAreaJPanel (WorkAreaJPanel.new newName self.dimension ((. (require "allbinary_java") "number_value") canvasWidth "intValue") ((. (require "allbinary_java") "number_value") canvasHeight "intValue")))
      (workAreaJPanel:setLayout (GridLayout.new 1 1))
      (self.parent:add workAreaJPanel)
      (self:dispose)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0))))
(java_overload NewWorkAreaJDialog "disposeNewDialog" 0)
(fn NewWorkAreaJDialog.initComponents [self]
  (self:addWindowListener ((fn []
      (var java_outer_self self)
      (var o (or (and WindowAdapter.new (WindowAdapter.new)) (setmetatable {} {"__index" WindowAdapter})))
      (fn o.windowClosing [self evt]
        (: (or (and self.closeDialog self) java_outer_self) "closeDialog" evt)
        (values))
      (java_overload o "windowClosing" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))))
      o)))
  (self:pack)
  (values))
(java_overload NewWorkAreaJDialog "initComponents" 0)
(fn NewWorkAreaJDialog.closeDialog [self evt]
  (self:setVisible false)
  (self:dispose)
  (values))
(do
  (java_overload NewWorkAreaJDialog "closeDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent"))))))
(fn NewWorkAreaJDialog.main [args]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (NewWorkAreaJDialog.new (MyFrame.new) true (Dimension.new 100 100) "testing") "show")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e))))))))
NewWorkAreaJDialog

