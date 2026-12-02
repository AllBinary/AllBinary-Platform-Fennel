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
;; package org.allbinary.graphics.j2me
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var MyFrame {})
(tset package.loaded "org.allbinary.graphics.j2me.MyFrame" MyFrame)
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
(var awt (java_lazy "java.awt"))
(var File (java_lazy "java.io.File"))
(var HashMap (java_lazy "java.util.HashMap"))
(var swing (java_lazy "javax.swing"))
(var XslHelper (java_lazy "org.allbinary.data.tree.dom.XslHelper"))
(var DomHelper (java_lazy "org.allbinary.dom.DomHelper"))
(var NewWorkAreaJDialog (java_lazy "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog"))
(var RotateJDialog (java_lazy "org.allbinary.graphics.j2me.dialog.RotateJDialog"))
(var WorkAreaDom (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaDom"))
(var WorkAreaJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel"))
(var WorkAreaJPanelInterface (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface"))
(var MyCanvasEvent (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent"))
(var MyCanvasEventService (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService"))
(var MyCanvasEventSource (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource"))
(var FileJDialog (java_lazy "org.allbinary.gui.dialog.FileJDialog"))
(var FileJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.FileJDialogListenerInterface"))
(var HashMapJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.HashMapJDialogListenerInterface"))
(var LOGGING (java_lazy "org.allbinary.log.LOGGING"))
(var GuiLog (java_lazy "org.allbinary.logic.communication.log.GuiLog"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var BorderLayout (java_lazy "java.awt.BorderLayout"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var KeyListener (java_lazy "java.awt.event.KeyListener"))
(var MouseAdapter (java_lazy "java.awt.event.MouseAdapter"))
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
(var WindowAdapter (java_lazy "java.awt.event.WindowAdapter"))
(var WindowEvent (java_lazy "java.awt.event.WindowEvent"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JFrame (java_lazy "javax.swing.JFrame"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JMenu (java_lazy "javax.swing.JMenu"))
(var JMenuBar (java_lazy "javax.swing.JMenuBar"))
(var JMenuItem (java_lazy "javax.swing.JMenuItem"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTabbedPane (java_lazy "javax.swing.JTabbedPane"))
(var JToolBar (java_lazy "javax.swing.JToolBar"))
(var ChangeEvent (java_lazy "javax.swing.event.ChangeEvent"))
(var ChangeListener (java_lazy "javax.swing.event.ChangeListener"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set MyFrame.__index MyFrame)
(set MyFrame.className "MyFrame")
(set MyFrame.javaClassName "org.allbinary.graphics.j2me.MyFrame")
(setmetatable MyFrame {"__index" JFrame})
(set MyFrame.java_implements " FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener ")
(do
  (set MyFrame.java_interfaces (fn []
      [FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener])))
(fn MyFrame._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.guiLog (GuiLog.getInstance))
  (set self.xslHelper (XslHelper.getInstance))
  (set self.JAVA_TEMPLATE "svgExport.xsl")
  (set self.SAVEEXTENSION ".gxml")
  (set self.JAVAEXTENSION ".javax")
  (if (= self.fileJDialog nil)
    (do
      (set self.fileJDialog nil)))
  (if (= self.rotateJDialog nil)
    (do
      (set self.rotateJDialog nil)))
  (if (= self.animateJButton nil)
    (do
      (set self.animateJButton nil)))
  (if (= self.autoDamageJMenuItem nil)
    (do
      (set self.autoDamageJMenuItem nil)))
  (if (= self.autoExplodeJMenuItem nil)
    (do
      (set self.autoExplodeJMenuItem nil)))
  (if (= self.autoGrowJMenuItem nil)
    (do
      (set self.autoGrowJMenuItem nil)))
  (if (= self.autoRotateGenerationJMenuItem nil)
    (do
      (set self.autoRotateGenerationJMenuItem nil)))
  (if (= self.autoSheildMenuItem nil)
    (do
      (set self.autoSheildMenuItem nil)))
  (if (= self.autoShrinkJMenuItem nil)
    (do
      (set self.autoShrinkJMenuItem nil)))
  (if (= self.centerJMenuItem nil)
    (do
      (set self.centerJMenuItem nil)))
  (if (= self.copyJMenuItem1 nil)
    (do
      (set self.copyJMenuItem1 nil)))
  (if (= self.exitJMenuItem nil)
    (do
      (set self.exitJMenuItem nil)))
  (if (= self.explodeAllJMenuItem nil)
    (do
      (set self.explodeAllJMenuItem nil)))
  (if (= self.exportJMenuItem1 nil)
    (do
      (set self.exportJMenuItem1 nil)))
  (if (= self.fileJMenu nil)
    (do
      (set self.fileJMenu nil)))
  (if (= self.frameJMenu nil)
    (do
      (set self.frameJMenu nil)))
  (if (= self.generateJMenu nil)
    (do
      (set self.generateJMenu nil)))
  (if (= self.insertAfterJMenuItem nil)
    (do
      (set self.insertAfterJMenuItem nil)))
  (if (= self.insertBeforeJMenuItem nil)
    (do
      (set self.insertBeforeJMenuItem nil)))
  (if (= self.jButton1 nil)
    (do
      (set self.jButton1 nil)))
  (if (= self.jButton2 nil)
    (do
      (set self.jButton2 nil)))
  (if (= self.jButton3 nil)
    (do
      (set self.jButton3 nil)))
  (if (= self.jButton4 nil)
    (do
      (set self.jButton4 nil)))
  (if (= self.jButton41 nil)
    (do
      (set self.jButton41 nil)))
  (if (= self.jButton5 nil)
    (do
      (set self.jButton5 nil)))
  (if (= self.jMenu1 nil)
    (do
      (set self.jMenu1 nil)))
  (if (= self.jMenuItem1 nil)
    (do
      (set self.jMenuItem1 nil)))
  (if (= self.jPanel1 nil)
    (do
      (set self.jPanel1 nil)))
  (if (= self.jTabbedPane nil)
    (do
      (set self.jTabbedPane nil)))
  (if (= self.jToolBar1 nil)
    (do
      (set self.jToolBar1 nil)))
  (if (= self.mainJPanel nil)
    (do
      (set self.mainJPanel nil)))
  (if (= self.menuJMenuBar nil)
    (do
      (set self.menuJMenuBar nil)))
  (if (= self.newJMenuItem nil)
    (do
      (set self.newJMenuItem nil)))
  (if (= self.nextFrameJMenuItem nil)
    (do
      (set self.nextFrameJMenuItem nil)))
  (if (= self.objectJMenu nil)
    (do
      (set self.objectJMenu nil)))
  (if (= self.openJButton nil)
    (do
      (set self.openJButton nil)))
  (if (= self.openJMenuItem nil)
    (do
      (set self.openJMenuItem nil)))
  (if (= self.playJButton nil)
    (do
      (set self.playJButton nil)))
  (if (= self.previousFrameJMenuItem nil)
    (do
      (set self.previousFrameJMenuItem nil)))
  (if (= self.removeJMenuItem nil)
    (do
      (set self.removeJMenuItem nil)))
  (if (= self.saveAsJMenuItem nil)
    (do
      (set self.saveAsJMenuItem nil)))
  (if (= self.saveJButton nil)
    (do
      (set self.saveJButton nil)))
  (if (= self.saveJMenuItem nil)
    (do
      (set self.saveJMenuItem nil)))
  (if (= self.statusJPanel nil)
    (do
      (set self.statusJPanel nil)))
  (if (= self.stopJjButton nil)
    (do
      (set self.stopJjButton nil)))
  (if (= self.viewJMenu nil)
    (do
      (set self.viewJMenu nil)))
  (if (= self.zoomInJMenuItem nil)
    (do
      (set self.zoomInJMenuItem nil)))
  (if (= self.zoomOutJMenuItem nil)
    (do
      (set self.zoomOutJMenuItem nil))))
(fn MyFrame._jinit [self]
  (java_super_init JFrame self)
  (MyFrame._init_fields self)
  (self:initComponents)
  (self:setSize (Dimension.new 550 400))
  (self.mainJPanel:setSize (Dimension.new 550 400))
  (self.jTabbedPane:setSize (Dimension.new 550 400))
  (set self.fileJDialog (FileJDialog.new))
  (self.fileJDialog:addFinishedListener self)
  (set self.rotateJDialog (RotateJDialog.new self false))
  self)
(fn MyFrame.new [...]
  (var self (setmetatable {} MyFrame))
  (MyFrame._jinit self ...)
  self)
(fn MyFrame.initComponents [self]
  (set self.jToolBar1 (JToolBar.new))
  (set self.jButton2 (JButton.new))
  (set self.saveJButton (JButton.new))
  (set self.jButton1 (JButton.new))
  (set self.openJButton (JButton.new))
  (set self.jButton3 (JButton.new))
  (set self.jButton4 (JButton.new))
  (set self.jButton41 (JButton.new))
  (set self.jButton5 (JButton.new))
  (set self.animateJButton (JButton.new))
  (set self.playJButton (JButton.new))
  (set self.stopJjButton (JButton.new))
  (set self.jPanel1 (JPanel.new))
  (set self.mainJPanel (JPanel.new))
  (set self.jTabbedPane (JTabbedPane.new))
  (set self.statusJPanel (JPanel.new))
  (set MyFrame.statusJLabel (JLabel.new))
  (set self.menuJMenuBar (JMenuBar.new))
  (set self.fileJMenu (JMenu.new))
  (set self.newJMenuItem (JMenuItem.new))
  (set self.openJMenuItem (JMenuItem.new))
  (set self.saveJMenuItem (JMenuItem.new))
  (set self.saveAsJMenuItem (JMenuItem.new))
  (set self.exportJMenuItem1 (JMenuItem.new))
  (set self.exitJMenuItem (JMenuItem.new))
  (set self.viewJMenu (JMenu.new))
  (set self.zoomInJMenuItem (JMenuItem.new))
  (set self.zoomOutJMenuItem (JMenuItem.new))
  (set self.objectJMenu (JMenu.new))
  (set self.explodeAllJMenuItem (JMenuItem.new))
  (set self.frameJMenu (JMenu.new))
  (set self.previousFrameJMenuItem (JMenuItem.new))
  (set self.nextFrameJMenuItem (JMenuItem.new))
  (set self.removeJMenuItem (JMenuItem.new))
  (set self.copyJMenuItem1 (JMenuItem.new))
  (set self.insertAfterJMenuItem (JMenuItem.new))
  (set self.insertBeforeJMenuItem (JMenuItem.new))
  (set self.generateJMenu (JMenu.new))
  (set self.centerJMenuItem (JMenuItem.new))
  (set self.autoDamageJMenuItem (JMenuItem.new))
  (set self.autoExplodeJMenuItem (JMenuItem.new))
  (set self.autoGrowJMenuItem (JMenuItem.new))
  (set self.jMenuItem1 (JMenuItem.new))
  (set self.autoRotateGenerationJMenuItem (JMenuItem.new))
  (set self.autoSheildMenuItem (JMenuItem.new))
  (set self.autoShrinkJMenuItem (JMenuItem.new))
  (set self.jMenu1 (JMenu.new))
  (self:addWindowListener ((fn []
      (var java_outer_self self)
      (var o (or (and WindowAdapter.new (WindowAdapter.new)) (setmetatable {} {"__index" WindowAdapter})))
      (fn o.windowClosing [self evt]
        (: (or (and self.exitForm self) java_outer_self) "exitForm" evt)
        (values))
      (java_overload o "windowClosing" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))))
      o)))
  (self.jButton2:setText "New")
  (self.jButton2:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton2ActionPerformed self) java_outer_self) "jButton2ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jToolBar1:add self.jButton2)
  (self.saveJButton:setText "Save")
  (self.saveJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.saveJButtonActionPerformed self) java_outer_self) "saveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jToolBar1:add self.saveJButton)
  (self.jButton1:setText "Export")
  (self.jButton1:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton1ActionPerformed self) java_outer_self) "jButton1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jToolBar1:add self.jButton1)
  (self.openJButton:setText "Open")
  (self.openJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.openJButtonActionPerformed self) java_outer_self) "openJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jToolBar1:add self.openJButton)
  (self.jButton3:setText "Copy")
  (self.jToolBar1:add self.jButton3)
  (self.jButton4:setText "Insert Before")
  (self.jToolBar1:add self.jButton4)
  (self.jButton41:setText "Insert After")
  (self.jToolBar1:add self.jButton41)
  (self.jButton5:setText "Delete")
  (self.jToolBar1:add self.jButton5)
  (self.animateJButton:setText "AnimateEdit")
  (self.jToolBar1:add self.animateJButton)
  (self.playJButton:setText "Play")
  (self.playJButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.playJButtonMousePressed self) java_outer_self) "playJButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.jToolBar1:add self.playJButton)
  (self.stopJjButton:setText "Stop")
  (self.stopJjButton:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.stopJjButtonMousePressed self) java_outer_self) "stopJjButtonMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.jToolBar1:add self.stopJjButton)
  (: (self:getContentPane) "add" self.jToolBar1 BorderLayout.NORTH)
  (self.jPanel1:setLayout (GridLayout.new 1 0))
  (self.mainJPanel:setLayout (GridLayout.new 1 0))
  (self.jTabbedPane:setMinimumSize (Dimension.new 550 400))
  (self.jTabbedPane:addChangeListener ((fn []
      (var java_outer_self self)
      (var o (or (and ChangeListener.new (ChangeListener.new)) (setmetatable {} {"__index" ChangeListener})))
      (fn o.stateChanged [self evt]
        (: (or (and self.jTabbedPaneStateChanged self) java_outer_self) "jTabbedPaneStateChanged" evt)
        (values))
      (java_overload o "stateChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ChangeEvent")))))
      o)))
  (self.mainJPanel:add self.jTabbedPane)
  (self.jPanel1:add self.mainJPanel)
  (: (self:getContentPane) "add" self.jPanel1 BorderLayout.CENTER)
  (self.statusJPanel:setLayout (GridLayout.new 1 0))
  (MyFrame.statusJLabel:setText "Status Bar")
  (self.statusJPanel:add MyFrame.statusJLabel)
  (: (self:getContentPane) "add" self.statusJPanel BorderLayout.SOUTH)
  (self.fileJMenu:setText "File")
  (self.fileJMenu:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.fileJMenuActionPerformed self) java_outer_self) "fileJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.newJMenuItem:setText "New")
  (self.newJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newJMenuItemActionPerformed self) java_outer_self) "newJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.fileJMenu:add self.newJMenuItem)
  (self.openJMenuItem:setText "Open")
  (self.openJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.openJMenuItemActionPerformed self) java_outer_self) "openJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.fileJMenu:add self.openJMenuItem)
  (self.saveJMenuItem:setText "Save")
  (self.saveJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.saveJMenuItemMousePressed self) java_outer_self) "saveJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.fileJMenu:add self.saveJMenuItem)
  (self.saveAsJMenuItem:setText "SaveAs")
  (self.fileJMenu:add self.saveAsJMenuItem)
  (self.exportJMenuItem1:setText "Export")
  (self.exportJMenuItem1:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.exportJMenuItem1ActionPerformed self) java_outer_self) "exportJMenuItem1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.fileJMenu:add self.exportJMenuItem1)
  (self.exitJMenuItem:setText "Exit")
  (self.exitJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.exitJMenuItemActionPerformed self) java_outer_self) "exitJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.fileJMenu:add self.exitJMenuItem)
  (self.menuJMenuBar:add self.fileJMenu)
  (self.viewJMenu:setText "View")
  (self.zoomInJMenuItem:setText "Zoom In")
  (self.zoomInJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.zoomInJMenuItemMousePressed self) java_outer_self) "zoomInJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.viewJMenu:add self.zoomInJMenuItem)
  (self.zoomOutJMenuItem:setText "Zoom Out")
  (self.zoomOutJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.zoomOutJMenuItemMousePressed self) java_outer_self) "zoomOutJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.viewJMenu:add self.zoomOutJMenuItem)
  (self.menuJMenuBar:add self.viewJMenu)
  (self.objectJMenu:setText "Objects")
  (self.explodeAllJMenuItem:setText "Explode All")
  (self.explodeAllJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.explodeAllJMenuItemMousePressed self) java_outer_self) "explodeAllJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.objectJMenu:add self.explodeAllJMenuItem)
  (self.menuJMenuBar:add self.objectJMenu)
  (self.frameJMenu:setText "Frame")
  (self.frameJMenu:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.frameJMenuActionPerformed self) java_outer_self) "frameJMenuActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.previousFrameJMenuItem:setText "Previous")
  (self.frameJMenu:add self.previousFrameJMenuItem)
  (self.nextFrameJMenuItem:setText (. (CommonLabels.getInstance) "NEXT"))
  (self.frameJMenu:add self.nextFrameJMenuItem)
  (self.removeJMenuItem:setText "Remove")
  (self.frameJMenu:add self.removeJMenuItem)
  (self.copyJMenuItem1:setText "Copy")
  (self.frameJMenu:add self.copyJMenuItem1)
  (self.insertAfterJMenuItem:setText "Ins After")
  (self.frameJMenu:add self.insertAfterJMenuItem)
  (self.insertBeforeJMenuItem:setText "Ins Before")
  (self.frameJMenu:add self.insertBeforeJMenuItem)
  (self.menuJMenuBar:add self.frameJMenu)
  (self.generateJMenu:setText "Generate")
  (self.centerJMenuItem:setText "Center")
  (self.centerJMenuItem:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.centerJMenuItemActionPerformed self) java_outer_self) "centerJMenuItemActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.generateJMenu:add self.centerJMenuItem)
  (self.autoDamageJMenuItem:setText "Damage")
  (self.generateJMenu:add self.autoDamageJMenuItem)
  (self.autoExplodeJMenuItem:setText "Explode")
  (self.autoExplodeJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.autoExplodeJMenuItemMousePressed self) java_outer_self) "autoExplodeJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.generateJMenu:add self.autoExplodeJMenuItem)
  (self.autoGrowJMenuItem:setText "Grow")
  (self.generateJMenu:add self.autoGrowJMenuItem)
  (self.jMenuItem1:setText "Mirror")
  (self.jMenuItem1:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jMenuItem1ActionPerformed self) java_outer_self) "jMenuItem1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.generateJMenu:add self.jMenuItem1)
  (self.autoRotateGenerationJMenuItem:setText "Rotate")
  (self.autoRotateGenerationJMenuItem:addMouseListener ((fn []
      (var java_outer_self self)
      (var o (or (and MouseAdapter.new (MouseAdapter.new)) (setmetatable {} {"__index" MouseAdapter})))
      (fn o.mousePressed [self evt]
        (: (or (and self.autoRotateGenerationJMenuItemMousePressed self) java_outer_self) "autoRotateGenerationJMenuItemMousePressed" evt)
        (values))
      (java_overload o "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))))
      o)))
  (self.generateJMenu:add self.autoRotateGenerationJMenuItem)
  (self.autoSheildMenuItem:setText "Shield")
  (self.generateJMenu:add self.autoSheildMenuItem)
  (self.autoShrinkJMenuItem:setText "Shrink")
  (self.generateJMenu:add self.autoShrinkJMenuItem)
  (self.menuJMenuBar:add self.generateJMenu)
  (self.jMenu1:setText "Help")
  (self.menuJMenuBar:add self.jMenu1)
  (self:setJMenuBar self.menuJMenuBar)
  (self:pack)
  (values))
(java_overload MyFrame "initComponents" 0)
(fn MyFrame.explodeAllJMenuItemMousePressed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.EXPLODE nil)))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "explodeAllJMenuItemMousePressed" e))))
(do
  (java_overload MyFrame "explodeAllJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn MyFrame.autoExplodeJMenuItemMousePressed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.AUTOEXPLODE nil)))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "autoExplodeJMenuItemMousePressed" e))))
(do
  (java_overload MyFrame "autoExplodeJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn MyFrame.stopJjButtonMousePressed [self evt]
  (: (self:getSelectedWorkArea) "stop")
  (values))
(do
  (java_overload MyFrame "stopJjButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn MyFrame.playJButtonMousePressed [self evt]
  (: (self:getSelectedWorkArea) "play")
  (values))
(do
  (java_overload MyFrame "playJButtonMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn MyFrame.autoRotateGenerationJMenuItemMousePressed [self evt]
  (self.rotateJDialog:setVisible true)
  (values))
(do
  (java_overload MyFrame "autoRotateGenerationJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn MyFrame.zoomOutJMenuItemMousePressed [self evt]
  (: (self:getSelectedWorkArea) "changeZoom" (- 1))
  (values))
(do
  (java_overload MyFrame "zoomOutJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn MyFrame.zoomInJMenuItemMousePressed [self evt]
  (: (self:getSelectedWorkArea) "changeZoom" 1)
  (values))
(do
  (java_overload MyFrame "zoomInJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn MyFrame.openJMenuItemActionPerformed [self evt]
  (self:openGraphics)
  (values))
(do
  (java_overload MyFrame "openJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.exportJMenuItem1ActionPerformed [self evt]
  (self:export)
  (values))
(do
  (java_overload MyFrame "exportJMenuItem1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.saveJMenuItemMousePressed [self evt]
  (self:save)
  (values))
(do
  (java_overload MyFrame "saveJMenuItemMousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent"))))))
(fn MyFrame.jTabbedPaneStateChanged [self evt]
  (self:updateSelectedWorkArea)
  (values))
(do
  (java_overload MyFrame "jTabbedPaneStateChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ChangeEvent"))))))
(fn MyFrame.frameJMenuActionPerformed [self evt] nil)
(do
  (java_overload MyFrame "frameJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.exitJMenuItemActionPerformed [self evt]
  (os.exit 0)
  (values))
(do
  (java_overload MyFrame "exitJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.newJMenuItemActionPerformed [self evt]
  (self:newGraphics)
  (values))
(do
  (java_overload MyFrame "newJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.fileJMenuActionPerformed [self evt] nil)
(do
  (java_overload MyFrame "fileJMenuActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.exitForm [self evt]
  (os.exit 0)
  (values))
(do
  (java_overload MyFrame "exitForm" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent"))))))
(fn MyFrame.openJButtonActionPerformed [self evt]
  (self:openGraphics)
  (values))
(do
  (java_overload MyFrame "openJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.jButton2ActionPerformed [self evt]
  (self:newGraphics)
  (values))
(do
  (java_overload MyFrame "jButton2ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.centerJMenuItemActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (MyCanvasEventService.fire (MyCanvasEvent.new (MyCanvasEventSource.new MyCanvasEventService.CENTER nil)))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "centerJMenuItemActionPerformed" e))))
(do
  (java_overload MyFrame "centerJMenuItemActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.saveJButtonActionPerformed [self evt]
  (self:save)
  (values))
(do
  (java_overload MyFrame "saveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.jButton1ActionPerformed [self evt]
  (self:export)
  (values))
(do
  (java_overload MyFrame "jButton1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.jMenuItem1ActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (self:getSelectedWorkArea) "autoMirror")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "centerJMenuItemActionPerformed" e))))
(do
  (java_overload MyFrame "jMenuItem1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MyFrame.onFiles [self files]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Reading: ") ((. (require "allbinary_java") "to_string") files)) self "onFiles")
      (for [index 0 (- (or files.n (length files)) 1)]
        (var document (: (DomHelper.getInstance) "createDocument" (. files (+ index 1))))
        (var workAreaJPanel (WorkAreaJPanel.new (WorkAreaDom.new document) (self:getSize)))
        (workAreaJPanel:setLayout (GridLayout.new 1 1))
        (self:add workAreaJPanel))
      (self.fileJDialog:setVisible false)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onFiles" e))))
(do
  (java_overload MyFrame "onFiles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))))))
(fn MyFrame.newGraphics [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var newName (.. ((. (require "allbinary_java") "to_string") "graphic") ((. (require "allbinary_java") "to_string") MyFrame.numberOfWorkAreas)))
      (var dim (self:getSize))
      (var newDialog (NewWorkAreaJDialog.new self false dim newName)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LOGGING.contains LOGGING.MENUEVENT)
        (do
          (self.guiLog:put self.commonStrings.EXCEPTION self "newJMenuItemActionPerformed" e))))))
(java_overload MyFrame "newGraphics" 0)
(fn MyFrame.openGraphics [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF "Starting" self "openImageJMenuItemActionPerformed")
      (self.fileJDialog:setVisible true)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LOGGING.contains LOGGING.MENUEVENT)
        (do
          (self.guiLog:put self.commonStrings.EXCEPTION self "open" e))))))
(java_overload MyFrame "openGraphics" 0)
(fn MyFrame.export [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var workAreaJPanel (self.jTabbedPane:getSelectedComponent))
      (var file (File.new (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") MyFrame.SAVE_PATH) ((. (require "allbinary_java") "to_string") "/"))) ((. (require "allbinary_java") "to_string") (workAreaJPanel:getName)))) ((. (require "allbinary_java") "to_string") self.JAVAEXTENSION))))
      (var document (workAreaJPanel:toDocument))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Export: ") ((. (require "allbinary_java") "to_string") (: (DomHelper.getInstance) "toString" document))) self "exportJMenuItem1ActionPerformed")
      (self.xslHelper:export file (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") MyFrame.TEMPLATE_EXPORT_PATH) ((. (require "allbinary_java") "to_string") "/"))) ((. (require "allbinary_java") "to_string") self.JAVA_TEMPLATE)) document)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LOGGING.contains LOGGING.MENUEVENT)
        (do
          (self.guiLog:put self.commonStrings.EXCEPTION self "export" e))))))
(java_overload MyFrame "export" 0)
(fn MyFrame.save [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var workAreaJPanel (self.jTabbedPane:getSelectedComponent))
      (: (DomHelper.getInstance) "save" (File.new (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") MyFrame.SAVE_PATH) ((. (require "allbinary_java") "to_string") "/"))) ((. (require "allbinary_java") "to_string") (workAreaJPanel:getName)))) ((. (require "allbinary_java") "to_string") self.SAVEEXTENSION))) (workAreaJPanel:toDocument))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LOGGING.contains LOGGING.MENUEVENT)
        (do
          (self.guiLog:put self.commonStrings.EXCEPTION self self.commonStrings.SAVE e))))))
(java_overload MyFrame "save" 0)
(fn MyFrame.onHashMap [self hashMap]
  (var angleIncrementInteger (hashMap:get (tostring 0)))
  (var totalRotationInteger (hashMap:get (tostring 1)))
  (: (self:getSelectedWorkArea) "autoRotate" ((. (require "allbinary_java") "number_value") angleIncrementInteger "intValue") ((. (require "allbinary_java") "number_value") totalRotationInteger "intValue"))
  (values))
(do
  (java_overload MyFrame "onHashMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))))))
(fn MyFrame.getSelectedWorkArea [self]
  (self.jTabbedPane:getSelectedComponent))
(java_overload MyFrame "getSelectedWorkArea" 0)
(fn MyFrame.updateSelectedWorkArea [self]
  (var numberOfTabs (self.jTabbedPane:getTabCount))
  (for [index 0 (- numberOfTabs 1)]
    (var workAreaJPanel (self.jTabbedPane:getComponentAt index))
    (workAreaJPanel:deselect))
  (var workAreaJPanel (self.jTabbedPane:getSelectedComponent))
  (if (not (rawequal workAreaJPanel nil))
    (do
      (workAreaJPanel:select))))
(java_overload MyFrame "updateSelectedWorkArea" 0)
(fn MyFrame.add [self newCanvasInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (set MyFrame.numberOfWorkAreas (+ MyFrame.numberOfWorkAreas 1))
      (if (rawequal MyFrame.numberOfWorkAreas MyFrame.MAXWORKAREAS)
        (do
          (error ((. (require "java.lang.Exception") "new")) 0)))
      (self.jTabbedPane:addTab (newCanvasInterface:getName) newCanvasInterface)
      (self.jTabbedPane:setSelectedComponent newCanvasInterface)
      (var animationThread ((. (require "java.lang.Thread") "new") newCanvasInterface))
      (animationThread:start)
      (self:updateSelectedWorkArea)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LOGGING.contains LOGGING.GRAPHICSCREATION)
        (do
          (self.guiLog:put self.commonStrings.EXCEPTION self "addNewCanvas" e))))))
(do
  (java_overload MyFrame "add" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WorkAreaJPanelInterface"))))))
(fn MyFrame.keyPressed [self keyEvent]
  (: (self:getSelectedWorkArea) "keyPressed" keyEvent)
  (values))
(do
  (java_overload MyFrame "keyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent"))))))
(fn MyFrame.keyReleased [self keyEvent] nil)
(do
  (java_overload MyFrame "keyReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent"))))))
(fn MyFrame.keyTyped [self keyEvent] nil)
(do
  (java_overload MyFrame "keyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent"))))))
(fn MyFrame.main [args]
  (var (try_ok try_error try_value) (pcall (fn []
      (AngleFactory.getInstance)
      (: (SmallIntegerSingletonFactory.getInstance) "init")
      (: (MyFrame.new) "show")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var logUtil (LogUtil.getInstance))
      (logUtil:put (. (CommonStrings.getInstance) "EXCEPTION") nil "main" e))))
(set MyFrame.MAXWORKAREAS 10)
(set MyFrame.numberOfWorkAreas 0)
(set MyFrame.PATH "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication")
(set MyFrame.SAVE_PATH (.. ((. (require "allbinary_java") "to_string") MyFrame.PATH) ((. (require "allbinary_java") "to_string") "/save")))
(set MyFrame.TEMPLATE_EXPORT_PATH (.. ((. (require "allbinary_java") "to_string") MyFrame.PATH) ((. (require "allbinary_java") "to_string") "/templates/export")))
(set MyFrame.statusJLabel nil)
MyFrame

