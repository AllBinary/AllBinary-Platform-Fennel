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
;; package org.allbinary.graphics.j2me.workarea.canvas
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CanvasJPanel {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel" CanvasJPanel)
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
(var Color (java_lazy "java.awt.Color"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var Graphics (java_lazy "java.awt.Graphics"))
(var HashMap (java_lazy "java.util.HashMap"))
(var DefaultMutableTreeNode (java_lazy "javax.swing.tree.DefaultMutableTreeNode"))
(var MutableTreeNode (java_lazy "javax.swing.tree.MutableTreeNode"))
(var VectorExplosionGenerator (java_lazy "org.allbinary.animation.VectorExplosionGenerator"))
(var VectorMirrorGenerator (java_lazy "org.allbinary.animation.VectorMirrorGenerator"))
(var VectorCenterGenerator (java_lazy "org.allbinary.animation.vector.VectorCenterGenerator"))
(var GameInputStrings (java_lazy "org.allbinary.game.input.GameInputStrings"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var GraphicsException (java_lazy "org.allbinary.graphics.j2me.GraphicsException"))
(var StatusFactory (java_lazy "org.allbinary.graphics.j2me.StatusFactory"))
(var WorkAreaJTreeJPanel (java_lazy "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel"))
(var GraphicItemFactory (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory"))
(var GraphicItemInterface (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface"))
(var LinesGraphicItem (java_lazy "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem"))
(var MouseStrings (java_lazy "org.allbinary.graphics.j2me.workarea.tools.MouseStrings"))
(var Points (java_lazy "org.allbinary.graphics.j2me.workarea.tools.Points"))
(var ToolFactory (java_lazy "org.allbinary.graphics.j2me.workarea.tools.ToolFactory"))
(var MyGraphicItemEvent (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent"))
(var MyGraphicItemEventListener (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener"))
(var MyGraphicItemEventService (java_lazy "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService"))
(var RandomRotationFactory (java_lazy "org.allbinary.graphics.pipeline.RandomRotationFactory"))
(var LOGGING (java_lazy "org.allbinary.log.LOGGING"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var GuiLog (java_lazy "org.allbinary.logic.communication.log.GuiLog"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var KeyEvent (java_lazy "java.awt.event.KeyEvent"))
(var KeyListener (java_lazy "java.awt.event.KeyListener"))
(var MouseEvent (java_lazy "java.awt.event.MouseEvent"))
(var MouseListener (java_lazy "java.awt.event.MouseListener"))
(var MouseMotionListener (java_lazy "java.awt.event.MouseMotionListener"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var CanvasDom (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom"))
(var CanvasTreeLabel (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel"))
(var Grid (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.Grid"))
(var IntegerDimension (java_lazy "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension"))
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
        (var jf_ret_15 false)
        (var jf_val_15 nil)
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
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set CanvasJPanel.__index CanvasJPanel)
(set CanvasJPanel.className "CanvasJPanel")
(set CanvasJPanel.javaClassName "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel")
(setmetatable CanvasJPanel {"__index" JPanel})
(set CanvasJPanel.java_implements " MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener ")
(do
  (set CanvasJPanel.java_interfaces (fn []
      [MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener])))
(fn CanvasJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.guiLog_pCanvasJPanel (GuiLog.getInstance))
  (set self.gameInputStrings_pCanvasJPanel (GameInputStrings.getInstance))
  (set self.selectedTool_pCanvasJPanel nil)
  (if (= self.graphicItemHashMap_pCanvasJPanel nil)
    (do
      (set self.graphicItemHashMap_pCanvasJPanel nil)))
  (if (= self.canvasDimension_pCanvasJPanel nil)
    (do
      (set self.canvasDimension_pCanvasJPanel nil)))
  (set self.angle_pCanvasJPanel 0.0)
  (if (= self.canvasTreeNode_pCanvasJPanel nil)
    (do
      (set self.canvasTreeNode_pCanvasJPanel nil)))
  (if (= self.frameLabel_pCanvasJPanel nil)
    (do
      (set self.frameLabel_pCanvasJPanel nil)))
  (if (= self.workAreaJTreeJPanel_pCanvasJPanel nil)
    (do
      (set self.workAreaJTreeJPanel_pCanvasJPanel nil)))
  (if (= self.grid_pCanvasJPanel nil)
    (do
      (set self.grid_pCanvasJPanel nil))))
(fn CanvasJPanel._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (CanvasJPanel._new4 self ...)) (= count 3)
    (do
      (CanvasJPanel._new3 self ...))
    (do
      (error (.. "No constructor of CanvasJPanel takes " (.. count " arguments")))
      (values))))
(fn CanvasJPanel.new [...]
  (var self (setmetatable {} CanvasJPanel))
  (CanvasJPanel._jinit self ...)
  self)
(fn CanvasJPanel._new4 [self workAreaJTreeJPanel dimension x y]
  (java_super_init JPanel self)
  (CanvasJPanel._init_fields self)
  (set self.grid_pCanvasJPanel (Grid.new))
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.workAreaJTreeJPanel_pCanvasJPanel workAreaJTreeJPanel)
      (self:initComponents)
      (self:initMyComponents)
      (self:setSize dimension)
      (self:setCanvasSize x y)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LOGGING.contains LOGGING.GRAPHICSCREATION)
            (do
              (self.guiLog_pCanvasJPanel:put "Constructor Error" self "contructor" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn CanvasJPanel._new3 [self workAreaJTreeJPanel dimension canvasDom]
  (java_super_init JPanel self)
  (CanvasJPanel._init_fields self)
  (set self.grid_pCanvasJPanel (Grid.new (canvasDom:getGrid)))
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.workAreaJTreeJPanel_pCanvasJPanel workAreaJTreeJPanel)
      (self:initComponents)
      (self:initMyComponents)
      (self:setSize dimension)
      (self:setCanvasSize (: (canvasDom:getDimension) "getWidth") (: (canvasDom:getDimension) "getHeight"))
      (set self.graphicItemHashMap_pCanvasJPanel (canvasDom:getGraphicItemHashMap))
      (var graphicItemArray (: (self.graphicItemHashMap_pCanvasJPanel:keySet) "toArray"))
      (var size (or graphicItemArray.n (length graphicItemArray)))
      (for [index 0 (- size 1)]
        (var graphicItemTreeNode (. graphicItemArray (+ index 1)))
        (self.canvasTreeNode_pCanvasJPanel:add graphicItemTreeNode))
      (self:repaint)
      (self:setAngle (canvasDom:getAngle))
      (self.workAreaJTreeJPanel_pCanvasJPanel:updateTree)
      (self.workAreaJTreeJPanel_pCanvasJPanel:expand)
      (self.workAreaJTreeJPanel_pCanvasJPanel:repaint)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LOGGING.contains LOGGING.GRAPHICSCREATION)
            (do
              (self.guiLog_pCanvasJPanel:put "Constructor Error" self "contructor" e)))))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn CanvasJPanel.initMyComponents [self]
  (set self.frameLabel_pCanvasJPanel (CanvasTreeLabel.new (.. "FrameLabel" ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") CanvasJPanel.frame)))))
  (set self.canvasTreeNode_pCanvasJPanel (DefaultMutableTreeNode.new self.frameLabel_pCanvasJPanel))
  (set CanvasJPanel.frame (- (band (+ (+ CanvasJPanel.frame 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.workAreaJTreeJPanel_pCanvasJPanel:add (self:getTreeNode))
  (set self.graphicItemHashMap_pCanvasJPanel (: (StdUtil.getInstance) "createHashMap"))
  (set self.grid_pCanvasJPanel.grid (: (PointFactory.getInstance) "createXY" 0 0))
  (self:setCanvasDimension (IntegerDimension.new 0 0))
  (set self.selectedTool_pCanvasJPanel nil)
  (self:addKeyListener self)
  (self:addMouseListener self)
  (self:addMouseMotionListener self)
  (MyGraphicItemEventService.addListener self)
  (values))
(java_overload CanvasJPanel "initMyComponents" 0 nil "")
(fn CanvasJPanel.getTreeNode [self]
  self.canvasTreeNode_pCanvasJPanel)
(java_overload CanvasJPanel "getTreeNode" 0 nil "")
(fn CanvasJPanel.initComponents [self]
  (self:setLayout (GridLayout.new 1 1))
  (values))
(java_overload CanvasJPanel "initComponents" 0 nil "")
(fn CanvasJPanel.setCanvasSize [self x y]
  (set self.grid_pCanvasJPanel.isGridPossible_f true)
  (if (<= x 0)
    (do
      (set self.grid_pCanvasJPanel.isGridPossible_f false)
      (error (GraphicsException.new (.. "X Size Error: " ((. (require "allbinary_java") "to_string") x)) self "setWorkAreaSize") 0)))
  (if (<= y 0)
    (do
      (set self.grid_pCanvasJPanel.isGridPossible_f false)
      (error (GraphicsException.new (.. "Y Size Error: " ((. (require "allbinary_java") "to_string") y)) self "setWorkAreaSize") 0)))
  (if (> x (self:getWidth))
    (do
      (set self.grid_pCanvasJPanel.isGridPossible_f false)))
  (if (> y (self:getHeight))
    (do
      (set self.grid_pCanvasJPanel.isGridPossible_f false)))
  (self:setCanvasDimension (IntegerDimension.new x y))
  (set self.grid_pCanvasJPanel.isChanged true))
(do
  (java_overload CanvasJPanel "setCanvasSize" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn CanvasJPanel.setGrid_j1 [self point]
  (self:setGrid (point:getX) (point:getY))
  (values))
(fn CanvasJPanel.setGrid_j2 [self xSize ySize]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (or (>= xSize (java_idiv (: (self:getCanvasDimension) "getWidth") 2)) (< xSize 1))
        (do
          (error (GraphicsException.new (.. "X Size Error: " (.. ((. (require "allbinary_java") "to_string") xSize) (.. " WorkArea X: " ((. (require "allbinary_java") "to_string") (: (self:getCanvasDimension) "getWidth"))))) self "setGrid") 0)))
      (if (or (>= ySize (java_idiv (: (self:getCanvasDimension) "getHeight") 2)) (< ySize 1))
        (do
          (error (GraphicsException.new (.. "Y Size Error" (.. ((. (require "allbinary_java") "to_string") ySize) (.. " WorkArea Y: " ((. (require "allbinary_java") "to_string") (: (self:getCanvasDimension) "getHeight"))))) self "setGrid") 0)))
      (set self.grid_pCanvasJPanel.grid (: (PointFactory.getInstance) "createXY" xSize ySize))
      (set self.grid_pCanvasJPanel.isChanged true))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn CanvasJPanel.setGrid [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:setGrid_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:setGrid_j2 ...))
        (do
          (var parent (. (getmetatable CanvasJPanel) "__index"))
          (if parent.setGrid
            (do
              (parent.setGrid self ...))
            (do
              (error (.. "No method setGrid takes " (.. count " arguments")))
              (values))))))))
(set CanvasJPanel.setGrid__jdispatcher CanvasJPanel.setGrid)
(fn CanvasJPanel.setDefaultGrid [self]
  (var xPixelsPerWorkAreaPixel (java_ldiv (self:getWidth) (: (self:getCanvasDimension) "getWidth")))
  (var yPixelsPerWorkAreaPixel (java_ldiv (self:getHeight) (: (self:getCanvasDimension) "getHeight")))
  (self:setGrid 1 1)
  (set self.grid_pCanvasJPanel.isChanged true))
(java_overload CanvasJPanel "setDefaultGrid" 0 nil "")
(fn CanvasJPanel.getAngle [self]
  self.angle_pCanvasJPanel)
(java_overload CanvasJPanel "getAngle" 0 nil "")
(fn CanvasJPanel.setAngle [self angle]
  (var angle angle)
  (set angle (+ angle 0.0))
  (set self.angle_pCanvasJPanel angle))
(do
  (java_overload CanvasJPanel "setAngle" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "DOUBLE:"))
(fn CanvasJPanel.addAngle [self angle]
  (var angle angle)
  (set angle (+ angle 0.0))
  (self:setAngle (+ self.angle_pCanvasJPanel angle))
  (values))
(do
  (java_overload CanvasJPanel "addAngle" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "DOUBLE:"))
(fn CanvasJPanel.explodeAll [self]
  (var newPoints (BasicArrayListD.new))
  (var graphicItemArray (: (: (self:getGraphicItemHashMap) "keySet") "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var graphicItemNode (. graphicItemArray (+ index 1)))
    (var graphicItem (: (self:getGraphicItemHashMap) "get" graphicItemNode))
    (if (rawequal (graphicItem:getName) (LinesGraphicItem.getStaticName))
      (do
        (while (> (: (graphicItem:getPointsInterface) "getSize") 2)
          (var newGraphicItem (: (: (GraphicItemFactory.getInstance) "getInstance" (graphicItem:getName)) "getInstance" self))
          (var pointOne (GPoint.getInstance (graphicItem:removePoint)))
          (var pointTwo (GPoint.getInstance (graphicItem:removePoint)))
          (if (and (not (rawequal pointOne nil)) (not (rawequal pointTwo nil)))
            (do
              (newGraphicItem:addPoint pointOne)
              (newGraphicItem:addPoint pointTwo)))
          (newPoints:add newGraphicItem)))))
  (var size2 (newPoints:size))
  (for [index 0 (- size2 1)]
    (var newGraphicItem (newPoints:get index))
    (self.canvasTreeNode_pCanvasJPanel:add (newGraphicItem:getTreeNode))
    (: (self:getGraphicItemHashMap) "put" (newGraphicItem:getTreeNode) newGraphicItem))
  (self.workAreaJTreeJPanel_pCanvasJPanel:updateTree)
  (self.workAreaJTreeJPanel_pCanvasJPanel:expand)
  (self.workAreaJTreeJPanel_pCanvasJPanel:repaint)
  (values))
(java_overload CanvasJPanel "explodeAll" 0 nil "")
(fn CanvasJPanel.explode [self howMuch explosionType]
  (var graphicItemArray (: (: (self:getGraphicItemHashMap) "keySet") "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (: (self:getGraphicItemHashMap) "get" (. graphicItemArray (+ index 1))))
    (var basicArrayList (: (VectorExplosionGenerator.getInstance) "createList" (: (item:getPointsInterface) "getPoints") howMuch (. (VectorExplosionGenerator.getInstance) "RANDOM")))
    (var newPoints (Points.new))
    (newPoints:addPoints basicArrayList)
    (item:setPointsInterface newPoints)
    (var angleDelta (: (RandomRotationFactory.getInstance) "getNextRandomAngle" howMuch))
    (item:setAngle angleDelta))
  (self:repaint)
  (values))
(do
  (java_overload CanvasJPanel "explode" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn CanvasJPanel.mirror [self]
  (var width (: (self:getCanvasDimension) "getWidth"))
  (var graphicItemArray (: (: (self:getGraphicItemHashMap) "keySet") "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (: (self:getGraphicItemHashMap) "get" (. graphicItemArray (+ index 1))))
    (var basicArrayList (: (VectorMirrorGenerator.getInstance) "getInstance" (: (item:getPointsInterface) "getPoints") width))
    (var newPoints (Points.new))
    (newPoints:addPoints basicArrayList)
    (item:setPointsInterface newPoints))
  (self:repaint)
  (values))
(java_overload CanvasJPanel "mirror" 0 nil "")
(fn CanvasJPanel.center [self]
  (: (VectorCenterGenerator.new) "transform" (self:getGraphicItemHashMap))
  (self:repaint)
  (values))
(java_overload CanvasJPanel "center" 0 nil "")
(fn CanvasJPanel.setNewTool [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (StatusFactory.getInstance) "setStatus" "Tool Selected")
      (set self.selectedTool_pCanvasJPanel (: (: (ToolFactory.getInstance) "getSelectedToolFactory") "getInstance" self))
      (var newNode (self.selectedTool_pCanvasJPanel:getTreeNode))
      (: (self:getGraphicItemHashMap) "put" newNode self.selectedTool_pCanvasJPanel)
      (self.canvasTreeNode_pCanvasJPanel:add newNode)
      (if (rawequal (self:getSelectedTool) nil)
        (do
          (error (GraphicsException.new "No Tool Selected" self "setSelectedTool") 0))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload CanvasJPanel "setNewTool" 0 nil "")
(fn CanvasJPanel.duplicateGraphicItem [self graphicItem]
  (var graphicItemClone (graphicItem:duplicate))
  (: (self:getGraphicItemHashMap) "put" (graphicItemClone:getTreeNode) graphicItemClone)
  (self.canvasTreeNode_pCanvasJPanel:add (graphicItemClone:getTreeNode))
  (values))
(do
  (java_overload CanvasJPanel "duplicateGraphicItem" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GraphicItemInterface")))) "ClassOrInterfaceType:GraphicItemInterface"))
(fn CanvasJPanel.duplicateGraphicItemHashMap [self hashMap]
  (var mutableTreeNodeArray (: (hashMap:keySet) "toArray"))
  (var size (or mutableTreeNodeArray.n (length mutableTreeNodeArray)))
  (for [index 0 (- size 1)]
    (var treeNode (. mutableTreeNodeArray (+ index 1)))
    (var graphicItem (hashMap:get treeNode))
    (self:duplicateGraphicItem graphicItem)))
(do
  (java_overload CanvasJPanel "duplicateGraphicItemHashMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap")))) "ClassOrInterfaceType:HashMap"))
(fn CanvasJPanel.getGraphicItemHashMap [self]
  self.graphicItemHashMap_pCanvasJPanel)
(java_overload CanvasJPanel "getGraphicItemHashMap" 0 nil "")
(fn CanvasJPanel.getXPixelsPerWorkAreaPixel [self]
  (var x (java_ldiv (* (: (. (self:getGrid) "grid") "getX") (- (self:getWidth) 10)) (: (self:getCanvasDimension) "getWidth")))
  (if (rawequal (: (self:getGrid) "getZoom") 1)
    (do
      1)
    (do
      x)))
(java_overload CanvasJPanel "getXPixelsPerWorkAreaPixel" 0 nil "")
(fn CanvasJPanel.getYPixelsPerWorkAreaPixel [self]
  (var y (java_ldiv (* (: (. (self:getGrid) "grid") "getY") (- (self:getHeight) 10)) (: (self:getCanvasDimension) "getHeight")))
  (if (rawequal (: (self:getGrid) "getZoom") 1)
    (do
      1)
    (do
      y)))
(java_overload CanvasJPanel "getYPixelsPerWorkAreaPixel" 0 nil "")
(fn CanvasJPanel.getSelectedTool [self]
  self.selectedTool_pCanvasJPanel)
(java_overload CanvasJPanel "getSelectedTool" 0 nil "")
(fn CanvasJPanel.drawItems [self graphics]
  (var angleDouble self.angle_pCanvasJPanel)
  (var graphicItemArray (: (: (self:getGraphicItemHashMap) "keySet") "toArray"))
  (var size (or graphicItemArray.n (length graphicItemArray)))
  (for [index 0 (- size 1)]
    (var item (: (self:getGraphicItemHashMap) "get" (. graphicItemArray (+ index 1))))
    (item:paint graphics angleDouble (self:getCanvasDimension) (self:getXPixelsPerWorkAreaPixel) (self:getYPixelsPerWorkAreaPixel))))
(do
  (java_overload CanvasJPanel "drawItems" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn CanvasJPanel.drawGrid [self graphics]
  (var xAdjust (java_ldiv (pick-values 1 (java_irem (self:getWidth) (self:getXPixelsPerWorkAreaPixel))) 2))
  (var yAdjust (java_ldiv (pick-values 1 (java_irem (self:getHeight) (self:getYPixelsPerWorkAreaPixel))) 2))
  (var xLeft xAdjust)
  (var yUpper yAdjust)
  (var xRight (- (band (+ (- (self:getWidth) xAdjust) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var yLower (- (band (+ (- (self:getHeight) yAdjust) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (graphics:setColor CanvasJPanel.gridColor)
  (do
    (var value yAdjust)
    (while (<= value (- (self:getHeight) yAdjust))
      (graphics:drawLine xLeft value xRight value)
      (set value (- (band (+ (+ value (pick-values 1 (self:getYPixelsPerWorkAreaPixel))) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (do
    (var value xAdjust)
    (while (<= value (- (self:getWidth) xAdjust))
      (graphics:drawLine value yUpper value yLower)
      (set value (- (band (+ (+ value (pick-values 1 (self:getYPixelsPerWorkAreaPixel))) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
(do
  (java_overload CanvasJPanel "drawGrid" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn CanvasJPanel.paint [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (. (self:getGrid) "isChanged")
        (do
          (graphics:setColor CanvasJPanel.backgroundColor)
          (graphics:fillRect 0 0 (self:getWidth) (self:getHeight))
          (if (and (and (> (: (self:getGrid) "getZoom") 2) (. (self:getGrid) "isGridOn_f")) (. (self:getGrid) "isGridPossible_f"))
            (do
              (self:setDefaultGrid)
              (self:drawGrid graphics)))
          (self:drawItems graphics)
          (graphics:drawString ((. (require "allbinary_java") "to_string") (self:getAngle)) (- (self:getWidth) 75) (- (self:getHeight) 15))
          (set self.grid_pCanvasJPanel.isChanged false))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload CanvasJPanel "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn CanvasJPanel.repaint [self]
  (if (not (rawequal self.grid_pCanvasJPanel nil))
    (do
      (set self.grid_pCanvasJPanel.isChanged true)))
  ((java_super JPanel "repaint" 0) self)
  (values))
(java_overload CanvasJPanel "repaint" 0 nil "")
(fn CanvasJPanel.toDom [self]
  (: (CanvasDom.new self) "toDom"))
(java_overload CanvasJPanel "toDom" 0 nil "")
(fn CanvasJPanel.changed [self]
  (set self.grid_pCanvasJPanel.isChanged true))
(java_overload CanvasJPanel "changed" 0 nil "")
(fn CanvasJPanel.mouseClicked [self mouseEvent]
  (: (StatusFactory.getInstance) "setStatusNoLog" (.. ((. (require "allbinary_java") "to_string") (. (MouseStrings.getInstance) "MOUSE_CLICKED_LABEL")) ((. (require "allbinary_java") "to_string") (self:logMouseEvent mouseEvent))))
  (if (and (not (rawequal (self:getSelectedTool) nil)) (: (self:getSelectedTool) "isActive"))
    (do
      (var graphicItem (self:getSelectedTool))
      (graphicItem:mouseClicked mouseEvent (self:getXPixelsPerWorkAreaPixel) (self:getYPixelsPerWorkAreaPixel)))
    (do
      (self:setNewTool)
      (var graphicItem (self:getSelectedTool))
      (if (not (rawequal graphicItem nil))
        (do
          (graphicItem:mouseClicked mouseEvent (self:getXPixelsPerWorkAreaPixel) (self:getYPixelsPerWorkAreaPixel))))))
  (set self.grid_pCanvasJPanel.isChanged true)
  (self:repaint)
  (self.workAreaJTreeJPanel_pCanvasJPanel:updateTree)
  (self.workAreaJTreeJPanel_pCanvasJPanel:expand)
  (self.workAreaJTreeJPanel_pCanvasJPanel:repaint)
  (values))
(do
  (java_overload CanvasJPanel "mouseClicked" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn CanvasJPanel.mouseEntered [self mouseEvent]
  (: (StatusFactory.getInstance) "setStatusNoLog" (self:logMouseEvent mouseEvent))
  (values))
(do
  (java_overload CanvasJPanel "mouseEntered" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn CanvasJPanel.mouseExited [self mouseEvent]
  (: (StatusFactory.getInstance) "setStatusNoLog" (self:logMouseEvent mouseEvent))
  (values))
(do
  (java_overload CanvasJPanel "mouseExited" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn CanvasJPanel.mousePressed [self mouseEvent]
  (: (StatusFactory.getInstance) "setStatusNoLog" (.. ((. (require "allbinary_java") "to_string") (. (MouseStrings.getInstance) "MOUSE_PRESSED_LABEL")) ((. (require "allbinary_java") "to_string") (self:logMouseEvent mouseEvent))))
  (if (not (rawequal (self:getSelectedTool) nil))
    (do
      (var graphicItem (self:getSelectedTool))
      (graphicItem:mousePressed mouseEvent (self:getXPixelsPerWorkAreaPixel) (self:getYPixelsPerWorkAreaPixel))))
  (self:requestFocus)
  (set self.grid_pCanvasJPanel.isChanged true)
  (self:repaint)
  (values))
(do
  (java_overload CanvasJPanel "mousePressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn CanvasJPanel.mouseReleased [self mouseEvent]
  (: (StatusFactory.getInstance) "setStatusNoLog" (.. ((. (require "allbinary_java") "to_string") (. (MouseStrings.getInstance) "MOUSE_RELEASED_LABEL")) ((. (require "allbinary_java") "to_string") (self:logMouseEvent mouseEvent))))
  (var graphicItem (self:getSelectedTool))
  (if (not (rawequal graphicItem nil))
    (do
      (graphicItem:mouseReleased mouseEvent (self:getXPixelsPerWorkAreaPixel) (self:getYPixelsPerWorkAreaPixel))))
  (self:requestFocus)
  (set self.grid_pCanvasJPanel.isChanged true)
  (self:repaint)
  (values))
(do
  (java_overload CanvasJPanel "mouseReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn CanvasJPanel.mouseDragged [self mouseEvent]
  (: (StatusFactory.getInstance) "setStatusNoLog" (.. ((. (require "allbinary_java") "to_string") (. (MouseStrings.getInstance) "MOUSE_DRAGGED_LABEL")) ((. (require "allbinary_java") "to_string") (self:logMouseEvent mouseEvent))))
  (var graphicItem (self:getSelectedTool))
  (if (not (rawequal graphicItem nil))
    (do
      (graphicItem:mouseDragged mouseEvent (self:getXPixelsPerWorkAreaPixel) (self:getYPixelsPerWorkAreaPixel))))
  (self:requestFocus)
  (set self.grid_pCanvasJPanel.isChanged true)
  (self:repaint)
  (values))
(do
  (java_overload CanvasJPanel "mouseDragged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn CanvasJPanel.mouseMoved [self mouseEvent]
  (: (StatusFactory.getInstance) "setStatusNoLog" (.. ((. (require "allbinary_java") "to_string") (. (MouseStrings.getInstance) "MOUSE_MOVED_LABEL")) ((. (require "allbinary_java") "to_string") (self:logMouseEvent mouseEvent))))
  (if (and (not (rawequal (self:getSelectedTool) nil)) (: (self:getSelectedTool) "isActive"))
    (do
      (var graphicItem (self:getSelectedTool))
      (graphicItem:mouseMoved mouseEvent (self:getXPixelsPerWorkAreaPixel) (self:getYPixelsPerWorkAreaPixel))))
  (self:requestFocus)
  (set self.grid_pCanvasJPanel.isChanged true)
  (self:repaint)
  (values))
(do
  (java_overload CanvasJPanel "mouseMoved" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn CanvasJPanel.logMouseEvent [self mouseEvent]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (. (PositionStrings.getInstance) "X_LABEL"))
  (stringBuffer:appendint (java_int (java_div (mouseEvent:getX) (self:getXPixelsPerWorkAreaPixel))))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append (. (PositionStrings.getInstance) "Y_LABEL"))
  (stringBuffer:appendint (java_int (java_div (mouseEvent:getY) (self:getYPixelsPerWorkAreaPixel))))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (java_overload CanvasJPanel "logMouseEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MouseEvent")))) "ClassOrInterfaceType:MouseEvent"))
(fn CanvasJPanel.keyPressed [self keyEvent]
  (: (StatusFactory.getInstance) "setStatus" "Key Pressed")
  (var (try_ok try_error try_value) (pcall (fn []
      (var graphicItemArray (: (self.graphicItemHashMap_pCanvasJPanel:keySet) "toArray"))
      (var size (or graphicItemArray.n (length graphicItemArray)))
      (for [index 0 (- size 1)]
        (var graphicItemInterface (self.graphicItemHashMap_pCanvasJPanel:get (. graphicItemArray (+ index 1))))
        (var keyCode (keyEvent:getKeyCode))
        (if (graphicItemInterface:isActive)
          (do
            (if (rawequal keyCode keyEvent.VK_UP)
              (do
                (graphicItemInterface:translate 0 (- 1))) (rawequal keyCode keyEvent.VK_DOWN)
              (do
                (graphicItemInterface:translate 0 1)) (rawequal keyCode keyEvent.VK_LEFT)
              (do
                (graphicItemInterface:translate (- 1) 0)) (rawequal keyCode keyEvent.VK_RIGHT)
              (do
                (graphicItemInterface:translate 1 0)))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self self.gameInputStrings_pCanvasJPanel.KEY_PRESSED e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and (not (rawequal (self:getSelectedTool) nil)) (: (self:getSelectedTool) "isActive"))
    (do
      (: (StatusFactory.getInstance) "setStatus" "Key Pressed for Tool")
      (var graphicItem (self:getSelectedTool))
      (graphicItem:keyPressed keyEvent))
    (do
      (self:setNewTool)))
  (set self.grid_pCanvasJPanel.isChanged true)
  (self:repaint)
  (values))
(do
  (java_overload CanvasJPanel "keyPressed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn CanvasJPanel.keyReleased [self keyEvent] nil)
(do
  (java_overload CanvasJPanel "keyReleased" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn CanvasJPanel.keyTyped [self keyEvent] nil)
(do
  (java_overload CanvasJPanel "keyTyped" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "KeyEvent")))) "ClassOrInterfaceType:KeyEvent"))
(fn CanvasJPanel.delete [self evt]
  (: (self:getGraphicItemHashMap) "remove" (evt:getTreeNode))
  (self.workAreaJTreeJPanel_pCanvasJPanel:updateTree)
  (self.workAreaJTreeJPanel_pCanvasJPanel:expand)
  (self.workAreaJTreeJPanel_pCanvasJPanel:repaint)
  (values))
(do
  (java_overload CanvasJPanel "delete" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyGraphicItemEvent")))) "ClassOrInterfaceType:MyGraphicItemEvent"))
(fn CanvasJPanel.deselect [self evt]
  (var graphicItemInterface (: (self:getGraphicItemHashMap) "get" (evt:getTreeNode)))
  (if (not (rawequal graphicItemInterface nil))
    (do
      (graphicItemInterface:setColor Color.WHITE)
      (graphicItemInterface:deactivate)
      (self.workAreaJTreeJPanel_pCanvasJPanel:repaint))))
(do
  (java_overload CanvasJPanel "deselect" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyGraphicItemEvent")))) "ClassOrInterfaceType:MyGraphicItemEvent"))
(fn CanvasJPanel.highlight [self evt]
  (var graphicItemInterface (: (self:getGraphicItemHashMap) "get" (evt:getTreeNode)))
  (if (not (rawequal graphicItemInterface nil))
    (do
      (graphicItemInterface:setColor Color.YELLOW)
      (graphicItemInterface:activate)
      (self.workAreaJTreeJPanel_pCanvasJPanel:repaint))))
(do
  (java_overload CanvasJPanel "highlight" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyGraphicItemEvent")))) "ClassOrInterfaceType:MyGraphicItemEvent"))
(fn CanvasJPanel.duplicate_j0 [self]
  (var newCanvasJPanel (CanvasJPanel.new self.workAreaJTreeJPanel_pCanvasJPanel (self:getSize) (: (self:getCanvasDimension) "getWidth") (: (self:getCanvasDimension) "getHeight")))
  (newCanvasJPanel:setGrid (: (self:getGrid) "getGrid"))
  (newCanvasJPanel:setAngle (self:getAngle))
  (newCanvasJPanel:duplicateGraphicItemHashMap (self:getGraphicItemHashMap))
  (self.workAreaJTreeJPanel_pCanvasJPanel:updateTree)
  (self.workAreaJTreeJPanel_pCanvasJPanel:expand)
  (self.workAreaJTreeJPanel_pCanvasJPanel:repaint)
  newCanvasJPanel)
(fn CanvasJPanel.duplicate_j1 [self event]
  (var treeNode (event:getTreeNode))
  (var graphicItem (: (self:getGraphicItemHashMap) "get" treeNode))
  (if (not (rawequal graphicItem nil))
    (do
      (self:duplicateGraphicItem graphicItem)
      (self.workAreaJTreeJPanel_pCanvasJPanel:updateTree)
      (self.workAreaJTreeJPanel_pCanvasJPanel:expand)
      (self.workAreaJTreeJPanel_pCanvasJPanel:repaint))))
(fn CanvasJPanel.duplicate [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:duplicate_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:duplicate_j1 ...))
        (do
          (var parent (. (getmetatable CanvasJPanel) "__index"))
          (if parent.duplicate
            (do
              (parent.duplicate self ...))
            (do
              (error (.. "No method duplicate takes " (.. count " arguments")))
              (values))))))))
(set CanvasJPanel.duplicate__jdispatcher CanvasJPanel.duplicate)
(fn CanvasJPanel.rotate [self event]
  (var treeNode (event:getTreeNode))
  (var graphicItem (: (self:getGraphicItemHashMap) "get" treeNode))
  (if (not (rawequal graphicItem nil))
    (do
      (graphicItem:addAngle (event:getAngle)))))
(do
  (java_overload CanvasJPanel "rotate" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MyGraphicItemEvent")))) "ClassOrInterfaceType:MyGraphicItemEvent"))
(fn CanvasJPanel.getCanvasDimension [self]
  self.canvasDimension_pCanvasJPanel)
(java_overload CanvasJPanel "getCanvasDimension" 0 nil "")
(fn CanvasJPanel.setCanvasDimension [self canvasDimension]
  (set self.canvasDimension_pCanvasJPanel canvasDimension))
(do
  (java_overload CanvasJPanel "setCanvasDimension" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "IntegerDimension")))) "ClassOrInterfaceType:IntegerDimension"))
(fn CanvasJPanel.getGrid [self]
  self.grid_pCanvasJPanel)
(java_overload CanvasJPanel "getGrid" 0 nil "")
(set CanvasJPanel.frame 0)
(set CanvasJPanel.gridColor (Color.new ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "WHITE") "intValue")))
(set CanvasJPanel.backgroundColor (Color.new ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "CLEAR_COLOR") "intValue")))
CanvasJPanel

