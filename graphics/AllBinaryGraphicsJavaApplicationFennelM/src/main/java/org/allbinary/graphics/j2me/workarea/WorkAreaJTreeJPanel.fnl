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
;; package org.allbinary.graphics.j2me.workarea
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var WorkAreaJTreeJPanel {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel" WorkAreaJTreeJPanel)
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
(var JTree (java_lazy "javax.swing.JTree"))
(var DefaultMutableTreeNode (java_lazy "javax.swing.tree.DefaultMutableTreeNode"))
(var MutableTreeNode (java_lazy "javax.swing.tree.MutableTreeNode"))
(var TreePath (java_lazy "javax.swing.tree.TreePath"))
(var CanvasTreeLabel (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel"))
(var MyCanvasEvent (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent"))
(var MyCanvasEventService (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService"))
(var MyCanvasEventSource (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource"))
(var MyGraphicItemEvent (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent"))
(var MyGraphicItemEventService (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService"))
(var MyGraphicItemEventSource (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var MouseAdapter (java_lazy "java.awt.event.MouseAdapter"))
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
(var JMenuItem (java_lazy "javax.swing.JMenuItem"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JPopupMenu (java_lazy "javax.swing.JPopupMenu"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var PopupMenuEvent (java_lazy "javax.swing.event.PopupMenuEvent"))
(var PopupMenuListener (java_lazy "javax.swing.event.PopupMenuListener"))
(fn java_instanceof [object class]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_6) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_6 true) (set jf_val_6 true)))
    (when (not jf_ret_6)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_6 jf_val_6
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_8 true) (set jf_val_8 true))))))
          (if jf_ret_8 jf_val_8
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (var class class)
  (while (and (not jf_ret_10) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_10 true) (set jf_val_10 true)))
    (when (not jf_ret_10)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_10 true) (set jf_val_10 true)))
      (when (not jf_ret_10)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_10 true) (set jf_val_10 true))))))
        (when (not jf_ret_10)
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
  (if jf_ret_10 jf_val_10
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
(set WorkAreaJTreeJPanel.__index WorkAreaJTreeJPanel)
(set WorkAreaJTreeJPanel.className "WorkAreaJTreeJPanel")
(set WorkAreaJTreeJPanel.javaClassName "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel")
(setmetatable WorkAreaJTreeJPanel {"__index" JPanel})
(fn WorkAreaJTreeJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.rootTreeNode nil)
    (do
      (set self.rootTreeNode nil)))
  (if (= self.workAreaJTree nil)
    (do
      (set self.workAreaJTree nil)))
  (if (= self.highlightedBasicArrayList nil)
    (do
      (set self.highlightedBasicArrayList nil)))
  (if (= self.copyJMenuItem nil)
    (do
      (set self.copyJMenuItem nil)))
  (if (= self.deleteJMenuItem nil)
    (do
      (set self.deleteJMenuItem nil)))
  (if (= self.itemJPopupMenu nil)
    (do
      (set self.itemJPopupMenu nil)))
  (if (= self.itemJScrollPane1 nil)
    (do
      (set self.itemJScrollPane1 nil)))
  (if (= self.rotateJMenuItem nil)
    (do
      (set self.rotateJMenuItem nil)))
  (if (= self.workAreaPropertiesJPanel nil)
    (do
      (set self.workAreaPropertiesJPanel nil))))
(fn WorkAreaJTreeJPanel._jinit [self workAreaName]
  (java_super_init JPanel self)
  (WorkAreaJTreeJPanel._init_fields self)
  (self:initComponents)
  (set self.rootTreeNode (DefaultMutableTreeNode.new workAreaName))
  (self.workAreaPropertiesJPanel:removeAll)
  (self:updateTree)
  (set self.highlightedBasicArrayList (BasicArrayListD.new))
  self)
(fn WorkAreaJTreeJPanel.new [...]
  (var self (setmetatable {} WorkAreaJTreeJPanel))
  (WorkAreaJTreeJPanel._jinit self ...)
  self)
(fn WorkAreaJTreeJPanel.add [self treeNode]
  (self.rootTreeNode:add treeNode)
  (values))
(do
  (java_overload WorkAreaJTreeJPanel "add" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MutableTreeNode"))))))
(fn WorkAreaJTreeJPanel.updateTree [self]
  (set self.workAreaJTree (JTree.new self.rootTreeNode))
  (self.workAreaJTree:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.workAreaJTreeMousePressed self) java_outer_self) "workAreaJTreeMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.workAreaPropertiesJPanel:removeAll)
  (self.workAreaPropertiesJPanel:add self.workAreaJTree)
  (values))
(java_overload WorkAreaJTreeJPanel "updateTree" 0)
(fn WorkAreaJTreeJPanel.getNode_j1_1 [self treePathArray]
  (var basicArrayList (BasicArrayListD.new))
  (if (not (rawequal treePathArray nil))
    (do
      (for [index 0 (- (or treePathArray.n (length treePathArray)) 1)]
        (basicArrayList:add (self:getNode (. treePathArray (+ index 1)))))))
  basicArrayList)
(fn WorkAreaJTreeJPanel.getNode_j1_2 [self treePath]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
  (if (not (rawequal treePath nil))
    (do
      (var obj (treePath:getPath))
      (if (not (rawequal obj nil))
        (do
          (var node (. obj (+ (- (or obj.n (length obj)) 1) 1)))
          (set jf_ret_33 true) (set jf_val_33 node)))))
  (if jf_ret_33 jf_val_33
    (do
    nil)))
(fn WorkAreaJTreeJPanel.getNode [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getNode_j1 ...))
    (do
      (var parent (. (getmetatable WorkAreaJTreeJPanel) "__index"))
      (if parent.getNode
        (do
          (parent.getNode self ...))
        (do
          (error (.. "No method getNode takes " (.. count " arguments")))
          (values))))))
(set WorkAreaJTreeJPanel.getNode__jdispatcher WorkAreaJTreeJPanel.getNode)
(fn WorkAreaJTreeJPanel.getNode_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))
    (do
      (WorkAreaJTreeJPanel.getNode_j1_1 self ...))
    (do
      (WorkAreaJTreeJPanel.getNode_j1_2 self ...))))
(fn WorkAreaJTreeJPanel.deselectAll [self]
  (var size (self.highlightedBasicArrayList:size))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "size: ") ((. (require "allbinary_java") "to_string") size)) self "deselectAll")
  (for [index 0 (- size 1)]
    (var node (self.highlightedBasicArrayList:get index))
    (MyGraphicItemEventService.fire (MyGraphicItemEvent.new (MyGraphicItemEventSource.new MyGraphicItemEventService.DESELECT node))))
  (self.highlightedBasicArrayList:clear)
  (values))
(java_overload WorkAreaJTreeJPanel "deselectAll" 0)
(fn WorkAreaJTreeJPanel.selectGraphicItem [self node]
  (self.highlightedBasicArrayList:add node)
  (MyGraphicItemEventService.fire (MyGraphicItemEvent.new (MyGraphicItemEventSource.new MyGraphicItemEventService.SELECT node)))
  (values))
(do
  (java_overload WorkAreaJTreeJPanel "selectGraphicItem" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DefaultMutableTreeNode"))))))
(fn WorkAreaJTreeJPanel.removeGraphicItem [self node]
  (MyGraphicItemEventService.fire (MyGraphicItemEvent.new (MyGraphicItemEventSource.new MyGraphicItemEventService.DELETE node)))
  (values))
(do
  (java_overload WorkAreaJTreeJPanel "removeGraphicItem" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DefaultMutableTreeNode"))))))
(fn WorkAreaJTreeJPanel.removeCanvas [self node]
  (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.DELETE node)))
  (values))
(do
  (java_overload WorkAreaJTreeJPanel "removeCanvas" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DefaultMutableTreeNode"))))))
(fn WorkAreaJTreeJPanel.remove [self treePath]
  (var node (self:getNode treePath))
  (if (not (rawequal node nil))
    (do
      (if (java_instanceof (node:getUserObject) CanvasTreeLabel)
        (do
          (self:removeCanvas node))
        (do
          (self:removeGraphicItem node)))))
  (var parent (node:getParent))
  (parent:remove node)
  (values))
(do
  (java_overload WorkAreaJTreeJPanel "remove" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TreePath"))))))
(fn WorkAreaJTreeJPanel.copy_j0 [self]
  (var treePath (self.workAreaJTree:getSelectionPath))
  (self:copy treePath)
  (self:updateTree)
  (self:expand)
  (self:repaint)
  (values))
(fn WorkAreaJTreeJPanel.copy_j1 [self treePath]
  (var node (self:getNode treePath))
  (if (not (rawequal node nil))
    (do
      (if (java_instanceof (node:getUserObject) CanvasTreeLabel)
        (do
          (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.DUPLICATE node))))
        (do
          (MyGraphicItemEventService.fire (MyGraphicItemEvent.new (MyGraphicItemEventSource.new MyGraphicItemEventService.DUPLICATE node))))))))
(fn WorkAreaJTreeJPanel.copy [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:copy_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:copy_j1 ...))
        (do
          (var parent (. (getmetatable WorkAreaJTreeJPanel) "__index"))
          (if parent.copy
            (do
              (parent.copy self ...))
            (do
              (error (.. "No method copy takes " (.. count " arguments")))
              (values))))))))
(set WorkAreaJTreeJPanel.copy__jdispatcher WorkAreaJTreeJPanel.copy)
(fn WorkAreaJTreeJPanel.rotate [self treePath angle]
  (var node (self:getNode treePath))
  (if (not (rawequal node nil))
    (do
      (if (java_instanceof (node:getUserObject) CanvasTreeLabel)
        (do
          (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.ROTATE angle node))))
        (do
          (MyGraphicItemEventService.fire (MyGraphicItemEvent.new (MyGraphicItemEventSource.new MyGraphicItemEventService.ROTATE angle node))))))))
(do
  (java_overload WorkAreaJTreeJPanel "rotate" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "TreePath"))) (= (type java_a2) "number")))))
(fn WorkAreaJTreeJPanel.getRootTreeNode [self]
  self.rootTreeNode)
(java_overload WorkAreaJTreeJPanel "getRootTreeNode" 0)
(fn WorkAreaJTreeJPanel.expand_j0 [self]
  (self.workAreaJTree:expandRow 0)
  (self.workAreaJTree:expandRow 1)
  (values))
(fn WorkAreaJTreeJPanel.expand_j1 [self treePath]
  (self.workAreaJTree:expandPath treePath)
  (values))
(fn WorkAreaJTreeJPanel.expand [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:expand_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:expand_j1 ...))
        (do
          (var parent (. (getmetatable WorkAreaJTreeJPanel) "__index"))
          (if parent.expand
            (do
              (parent.expand self ...))
            (do
              (error (.. "No method expand takes " (.. count " arguments")))
              (values))))))))
(set WorkAreaJTreeJPanel.expand__jdispatcher WorkAreaJTreeJPanel.expand)
(fn WorkAreaJTreeJPanel.initComponents [self]
  (set self.itemJPopupMenu (JPopupMenu.new))
  (set self.deleteJMenuItem (JMenuItem.new))
  (set self.copyJMenuItem (JMenuItem.new))
  (set self.rotateJMenuItem (JMenuItem.new))
  (set self.itemJScrollPane1 (JScrollPane.new))
  (set self.workAreaPropertiesJPanel (JPanel.new))
  (self.itemJPopupMenu:addPopupMenuListener ((fn []
      (var java_outer_self self)
      (var o (or (and PopupMenuListener.new (PopupMenuListener.new)) (setmetatable {} {"__index" PopupMenuListener})))
      (fn o.popupMenuCanceled [self evt] nil)
      (java_overload o "popupMenuCanceled" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PopupMenuEvent")))))
      (fn o.popupMenuWillBecomeInvisible [self evt]
        (: (or (and self.itemJPopupMenuPopupMenuWillBecomeInvisible self) java_outer_self) "itemJPopupMenuPopupMenuWillBecomeInvisible" evt)
        (values))
      (java_overload o "popupMenuWillBecomeInvisible" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PopupMenuEvent")))))
      (fn o.popupMenuWillBecomeVisible [self evt]
        (: (or (and self.itemJPopupMenuPopupMenuWillBecomeVisible self) java_outer_self) "itemJPopupMenuPopupMenuWillBecomeVisible" evt)
        (values))
      (java_overload o "popupMenuWillBecomeVisible" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PopupMenuEvent")))))
      o)))
  (self.deleteJMenuItem:setText "Delete")
  (self.deleteJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.deleteJMenuItemMousePressed self) java_outer_self) "deleteJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.itemJPopupMenu:add self.deleteJMenuItem)
  (self.copyJMenuItem:setText "Copy")
  (self.copyJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.copyJMenuItemMousePressed self) java_outer_self) "copyJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.itemJPopupMenu:add self.copyJMenuItem)
  (self.rotateJMenuItem:setText "Rotate 45*")
  (self.rotateJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.rotateJMenuItemMousePressed self) java_outer_self) "rotateJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.itemJPopupMenu:add self.rotateJMenuItem)
  (self:setLayout (GridLayout.new 1 1))
  (self.workAreaPropertiesJPanel:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.workAreaPropertiesJPanelMousePressed self) java_outer_self) "workAreaPropertiesJPanelMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.workAreaPropertiesJPanel:setLayout (GridLayout.new 1 0))
  (self.itemJScrollPane1:setViewportView self.workAreaPropertiesJPanel)
  (self:add self.itemJScrollPane1)
  (values))
(java_overload WorkAreaJTreeJPanel "initComponents" 0)
(fn WorkAreaJTreeJPanel.rotateJMenuItemMousePressed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var treePath (self.workAreaJTree:getSelectionPath))
      (self:rotate treePath 45)
      (self:updateTree)
      (self:expand)
      (self:repaint)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "rotateJMenuItemMousePressed" e))))
(do
  (java_overload WorkAreaJTreeJPanel "rotateJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn WorkAreaJTreeJPanel.workAreaJTreeMousePressed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var selectedTreePathArray (self.workAreaJTree:getSelectionPaths))
      (var list_jf (self:getNode selectedTreePathArray))
      (if (> (list_jf:size) 0)
        (do
          (if (rawequal (band (evt:getModifiers) evt.BUTTON3_MASK) evt.BUTTON3_MASK)
            (do
              (for [index 0 (- (or selectedTreePathArray.n (length selectedTreePathArray)) 1)]
                (var defaultMutableTreeNode (list_jf:get index))
                (if (java_instanceof (defaultMutableTreeNode:getUserObject) CanvasTreeLabel)
                  (do
                    (self.itemJPopupMenu:show self (evt:getX) (evt:getY)))
                  (do
                    (self.itemJPopupMenu:show self (evt:getX) (evt:getY)))))))
          (if (rawequal (band (evt:getModifiers) evt.BUTTON1_MASK) evt.BUTTON1_MASK)
            (do
              (self:deselectAll)
              (for [index 0 (- (or selectedTreePathArray.n (length selectedTreePathArray)) 1)]
                (var defaultMutableTreeNode (list_jf:get index))
                (if (java_instanceof (defaultMutableTreeNode:getUserObject) CanvasTreeLabel)
                  (do
                    (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.SELECT defaultMutableTreeNode))))
                  (do
                    (self:selectGraphicItem defaultMutableTreeNode)))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "workAreaJTreeMousePressed" e))))
(do
  (java_overload WorkAreaJTreeJPanel "workAreaJTreeMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn WorkAreaJTreeJPanel.itemJPopupMenuPopupMenuWillBecomeInvisible [self evt] nil)
(do
  (java_overload WorkAreaJTreeJPanel "itemJPopupMenuPopupMenuWillBecomeInvisible" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PopupMenuEvent"))))))
(fn WorkAreaJTreeJPanel.itemJPopupMenuPopupMenuWillBecomeVisible [self evt] nil)
(do
  (java_overload WorkAreaJTreeJPanel "itemJPopupMenuPopupMenuWillBecomeVisible" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PopupMenuEvent"))))))
(fn WorkAreaJTreeJPanel.copyJMenuItemMousePressed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:copy)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "copyJMenuItemMousePressed" e))))
(do
  (java_overload WorkAreaJTreeJPanel "copyJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn WorkAreaJTreeJPanel.deleteJMenuItemMousePressed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (var selectedTreePathArray (self.workAreaJTree:getSelectionPaths))
      (for [index 0 (- (or selectedTreePathArray.n (length selectedTreePathArray)) 1)]
        (var treePath (. selectedTreePathArray (+ index 1)))
        (self:remove treePath)
        (self:updateTree)
        (self:expand)
        (self:repaint)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "deleteJMenuItemMousePressed" e))))
(do
  (java_overload WorkAreaJTreeJPanel "deleteJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn WorkAreaJTreeJPanel.workAreaPropertiesJPanelMousePressed [self evt] nil)
(do
  (java_overload WorkAreaJTreeJPanel "workAreaPropertiesJPanelMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
WorkAreaJTreeJPanel

