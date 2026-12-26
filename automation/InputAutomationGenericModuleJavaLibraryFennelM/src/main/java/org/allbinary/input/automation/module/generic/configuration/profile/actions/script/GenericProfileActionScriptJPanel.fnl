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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GenericProfileActionScriptJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel" GenericProfileActionScriptJPanel)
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
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
(var JPopupMenu (java_lazy "javax.swing.JPopupMenu"))
(var JComponent (java_lazy "javax.swing.JComponent"))
(var DefaultMutableTreeNode (java_lazy "javax.swing.tree.DefaultMutableTreeNode"))
(var DefaultTreeModel (java_lazy "javax.swing.tree.DefaultTreeModel"))
(var TreePath (java_lazy "javax.swing.tree.TreePath"))
(var JTreeInterface (java_lazy "org.allbinary.input.automation.actions.script.JTreeInterface"))
(var CustomTreeNodeInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var MouseAdapter (java_lazy "java.awt.event.MouseAdapter"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var JTree (java_lazy "javax.swing.JTree"))
(var GenericProfileActionScript (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript"))
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_8) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_8 true) (set jf_val_8 true))))))
      (when (not jf_ret_8)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_20 false)
        (var jf_val_20 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set GenericProfileActionScriptJPanel.__index GenericProfileActionScriptJPanel)
(set GenericProfileActionScriptJPanel.className "GenericProfileActionScriptJPanel")
(set GenericProfileActionScriptJPanel.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel")
(setmetatable GenericProfileActionScriptJPanel {"__index" JPanel})
(set GenericProfileActionScriptJPanel.java_implements " JTreeInterface ")
(do
  (set GenericProfileActionScriptJPanel.java_interfaces (fn []
      [JTreeInterface])))
(fn GenericProfileActionScriptJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pGenericProfileActionScriptJPanel (CommonStrings.getInstance))
  (set self.defaultMutableTreeNode_pGenericProfileActionScriptJPanel (DefaultMutableTreeNode.new "Root"))
  (if (= self.genericProfileActionScript_pGenericProfileActionScriptJPanel nil)
    (do
      (set self.genericProfileActionScript_pGenericProfileActionScriptJPanel nil)))
  (if (= self.actionScriptJTree_pGenericProfileActionScriptJPanel nil)
    (do
      (set self.actionScriptJTree_pGenericProfileActionScriptJPanel nil)))
  (if (= self.jScrollPane1_pGenericProfileActionScriptJPanel nil)
    (do
      (set self.jScrollPane1_pGenericProfileActionScriptJPanel nil))))
(fn GenericProfileActionScriptJPanel._jinit [self]
  (java_super_init JPanel self)
  (GenericProfileActionScriptJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings_pGenericProfileActionScriptJPanel.START self self.commonStrings_pGenericProfileActionScriptJPanel.CONSTRUCTOR)
  (self:initComponents)
  self)
(fn GenericProfileActionScriptJPanel.new [...]
  (var self (setmetatable {} GenericProfileActionScriptJPanel))
  (GenericProfileActionScriptJPanel._jinit self ...)
  self)
(fn GenericProfileActionScriptJPanel.updateJTree [self]
  (var defaultTreeModel (DefaultTreeModel.new (self:getGenericProfileActionScript)))
  (: (self:getActionScriptJTree) "setModel" defaultTreeModel)
  (self:repaint)
  (self.logUtil:putF "Updated UI" self "updateJTree")
  (values))
(java_overload GenericProfileActionScriptJPanel "updateJTree" 0 nil "")
(fn GenericProfileActionScriptJPanel.getGenericProfileActionScript [self]
  self.genericProfileActionScript_pGenericProfileActionScriptJPanel)
(java_overload GenericProfileActionScriptJPanel "getGenericProfileActionScript" 0 nil "")
(fn GenericProfileActionScriptJPanel.setGenericProfileActionScript [self genericProfileActionScript]
  (set self.genericProfileActionScript_pGenericProfileActionScriptJPanel genericProfileActionScript))
(do
  (java_overload GenericProfileActionScriptJPanel "setGenericProfileActionScript" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActionScript")))) "ClassOrInterfaceType:GenericProfileActionScript"))
(fn GenericProfileActionScriptJPanel.getActionScriptJTree [self]
  self.actionScriptJTree_pGenericProfileActionScriptJPanel)
(java_overload GenericProfileActionScriptJPanel "getActionScriptJTree" 0 nil "")
(fn GenericProfileActionScriptJPanel.setActionScriptJTree [self actionScriptJTree]
  (set self.actionScriptJTree_pGenericProfileActionScriptJPanel actionScriptJTree))
(do
  (java_overload GenericProfileActionScriptJPanel "setActionScriptJTree" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTree")))) "ClassOrInterfaceType:JTree"))
(fn GenericProfileActionScriptJPanel.initComponents [self]
  (set self.jScrollPane1_pGenericProfileActionScriptJPanel (JScrollPane.new))
  (set self.actionScriptJTree_pGenericProfileActionScriptJPanel (JTree.new))
  (self:setLayout (GridLayout.new 1 0))
  (self.actionScriptJTree_pGenericProfileActionScriptJPanel:setPreferredSize (Dimension.new 500 500))
  (self.actionScriptJTree_pGenericProfileActionScriptJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mouseClicked [self evt]
        (: (or (and self.actionScriptJTreeMouseClicked self) java_outer_self) "actionScriptJTreeMouseClicked" evt)
        (values))
      (java_overload o "mouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      (fn o.mouseReleased [self evt]
        (: (or (and self.actionScriptJTreeMouseReleased self) java_outer_self) "actionScriptJTreeMouseReleased" evt)
        (values))
      (java_overload o "mouseReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent")
      o)))
  (self.jScrollPane1_pGenericProfileActionScriptJPanel:setViewportView self.actionScriptJTree_pGenericProfileActionScriptJPanel)
  (self:add self.jScrollPane1_pGenericProfileActionScriptJPanel)
  (values))
(java_overload GenericProfileActionScriptJPanel "initComponents" 0 nil "")
(fn GenericProfileActionScriptJPanel.actionScriptJTreeMouseReleased [self evt]
  (var button (evt:getButton))
  (if (rawequal button MouseEvent.BUTTON3)
    (do
      (var treePath (: (self:getActionScriptJTree) "getSelectionPath"))
      (if (not (rawequal treePath nil))
        (do
          (var anyType (treePath:getLastPathComponent))
          (if (java_instanceof anyType CustomTreeNodeInterface)
            (do
              (var customTreeNodeInterface anyType)
              (var jPopupMenu (customTreeNodeInterface:getJPopupMenu))
              (jPopupMenu:show (evt:getSource) (evt:getX) (evt:getY)))))))))
(do
  (java_overload GenericProfileActionScriptJPanel "actionScriptJTreeMouseReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn GenericProfileActionScriptJPanel.actionScriptJTreeMouseClicked [self evt] nil)
(do
  (java_overload GenericProfileActionScriptJPanel "actionScriptJTreeMouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
GenericProfileActionScriptJPanel

