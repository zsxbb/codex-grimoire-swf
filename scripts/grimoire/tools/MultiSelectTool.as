package grimoire.tools
{
   import flash.display.*;
   import flash.events.*;
   import flash.text.*;
   import flash.utils.*;
   import grimoire.*;
   import grimoire.game.*;

   public class MultiSelectTool extends Sprite
   {
      private static var instance:MultiSelectTool;
      
      public var toggleButton:Sprite;
      
      // UI Elements
      private var windowBg:Sprite;
      private var titleBar:Sprite;
      private var closeBtn:Sprite;
      private var tabInv:Sprite;
      private var tabBank:Sprite;
      
      private var btnSelectAll:Sprite;
      private var btnDeselectAll:Sprite;
      private var btnPrev:Sprite;
      private var btnNext:Sprite;
      private var btnActionTransfer:Sprite;
      private var btnActionSell:Sprite;
      private var btnActionDiscard:Sprite;
      private var btnLoadBank:Sprite;
      
      private var txtTitle:TextField;
      private var txtPageInfo:TextField;
      private var txtStatus:TextField;
      
      // State Variables
      private var currentTab:String = "Inventory";
      private var currentPage:int = 0;
      private var itemsPerPage:int = 10;
      
      // Data
      private var selectedItemIDs:Dictionary;
      private var itemsList:Array;
      
      // Row Containers
      private var rowsContainer:Sprite;
      private var rowElements:Array;
      
      // Queue Processing
      private var actionQueue:Array;
      private var actionType:String;
      private var queueTimer:Timer;
      
      // Toggle button background for hover reference
      private var toggleBtnBg:Shape;
      private var toggleBtnTxt:TextField;
      
      public static function init() : void
      {
         if(!instance)
         {
            instance = new MultiSelectTool();
            if(Root.Game)
            {
               Root.Game.addChild(instance.toggleButton);
            }
         }
      }
      
      public static function toggle() : void
      {
         if(instance)
         {
            if(instance.parent == Root.Game)
            {
               instance.closeWindow();
            }
            else
            {
               instance.openWindow();
            }
         }
      }
      
      public function MultiSelectTool()
      {
         super();
         
         this.selectedItemIDs = new Dictionary();
         this.itemsList = [];
         this.rowElements = [];
         this.actionQueue = [];
         
         this.queueTimer = new Timer(200);
         this.queueTimer.addEventListener(TimerEvent.TIMER, this.processNextQueueItem);
         
         this.createToggleButton();
         this.createWindowUI();
      }
      
      private function createToggleButton() : void
      {
         this.toggleButton = new Sprite();
         this.toggleButton.x = 10;
         this.toggleButton.y = 80;
         this.toggleButton.buttonMode = true;
         this.toggleButton.useHandCursor = true;
         
         // Background
         this.toggleBtnBg = new Shape();
         this.toggleBtnBg.graphics.beginFill(0x1a1a24, 0.85);
         this.toggleBtnBg.graphics.lineStyle(1.5, 0xffb231, 0.9);
         this.toggleBtnBg.graphics.drawRoundRect(0, 0, 90, 26, 6, 6);
         this.toggleBtnBg.graphics.endFill();
         this.toggleButton.addChild(this.toggleBtnBg);
         
         // Text
         this.toggleBtnTxt = new TextField();
         this.toggleBtnTxt.defaultTextFormat = new TextFormat("Arial", 11, 0xffb231, true, null, null, null, null, TextFormatAlign.CENTER);
         this.toggleBtnTxt.text = "Multi-Select";
         this.toggleBtnTxt.width = 90;
         this.toggleBtnTxt.height = 20;
         this.toggleBtnTxt.y = 4;
         this.toggleBtnTxt.selectable = false;
         this.toggleBtnTxt.mouseEnabled = false;
         this.toggleButton.addChild(this.toggleBtnTxt);
         
         // Event Listeners (Using class methods instead of closures)
         this.toggleButton.addEventListener(MouseEvent.CLICK, this.onToggleClick);
         this.toggleButton.addEventListener(MouseEvent.ROLL_OVER, this.onToggleOver);
         this.toggleButton.addEventListener(MouseEvent.ROLL_OUT, this.onToggleOut);
      }
      
      private function onToggleClick(e:MouseEvent) : void
      {
         toggle();
      }
      
      private function onToggleOver(e:MouseEvent) : void
      {
         this.toggleBtnBg.graphics.clear();
         this.toggleBtnBg.graphics.beginFill(0xffb231, 0.9);
         this.toggleBtnBg.graphics.lineStyle(1.5, 0xffffff, 1);
         this.toggleBtnBg.graphics.drawRoundRect(0, 0, 90, 26, 6, 6);
         this.toggleBtnBg.graphics.endFill();
         this.toggleBtnTxt.textColor = 0x1a1a24;
      }
      
      private function onToggleOut(e:MouseEvent) : void
      {
         this.toggleBtnBg.graphics.clear();
         this.toggleBtnBg.graphics.beginFill(0x1a1a24, 0.85);
         this.toggleBtnBg.graphics.lineStyle(1.5, 0xffb231, 0.9);
         this.toggleBtnBg.graphics.drawRoundRect(0, 0, 90, 26, 6, 6);
         this.toggleBtnBg.graphics.endFill();
         this.toggleBtnTxt.textColor = 0xffb231;
      }
      
      private function createWindowUI() : void
      {
         this.windowBg = new Sprite();
         this.addChild(this.windowBg);
         
         // Main Frame Background
         var bg:Shape = new Shape();
         bg.graphics.beginFill(0x1e1e24, 0.95);
         bg.graphics.lineStyle(2, 0xffb231, 1);
         bg.graphics.drawRoundRect(0, 0, 420, 470, 10, 10);
         bg.graphics.endFill();
         this.windowBg.addChild(bg);
         
         // Title Bar
         this.titleBar = new Sprite();
         this.titleBar.buttonMode = true;
         this.windowBg.addChild(this.titleBar);
         
         var tbBg:Shape = new Shape();
         tbBg.graphics.beginFill(0x2d2d34, 1);
         tbBg.graphics.drawRoundRectComplex(0, 0, 420, 32, 10, 10, 0, 0);
         tbBg.graphics.endFill();
         this.titleBar.addChild(tbBg);
         
         this.txtTitle = new TextField();
         this.txtTitle.defaultTextFormat = new TextFormat("Arial", 12, 0xffb231, true);
         this.txtTitle.text = "Multi-Select Inventory / Bank Tool";
         this.txtTitle.x = 12;
         this.txtTitle.y = 7;
         this.txtTitle.width = 300;
         this.txtTitle.selectable = false;
         this.txtTitle.mouseEnabled = false;
         this.titleBar.addChild(this.txtTitle);
         
         // Make window draggable
         this.titleBar.addEventListener(MouseEvent.MOUSE_DOWN, this.onTitleDown);
         this.titleBar.addEventListener(MouseEvent.MOUSE_UP, this.onTitleUp);
         
         // Close Button
         this.closeBtn = this.createButton("X", 30, 20, 0xff3b30, 0xffffff);
         this.closeBtn.x = 380;
         this.closeBtn.y = 6;
         this.closeBtn.addEventListener(MouseEvent.CLICK, this.onCloseClick);
         this.windowBg.addChild(this.closeBtn);
         
         // Tabs Configuration
         this.tabInv = this.createButton("INVENTORY", 100, 24, 0x3e3e4a, 0xffffff);
         this.tabInv.x = 12;
         this.tabInv.y = 44;
         this.tabInv.addEventListener(MouseEvent.CLICK, this.onTabInvClick);
         this.windowBg.addChild(this.tabInv);
         
         this.tabBank = this.createButton("BANK", 100, 24, 0x3e3e4a, 0xffffff);
         this.tabBank.x = 117;
         this.tabBank.y = 44;
         this.tabBank.addEventListener(MouseEvent.CLICK, this.onTabBankClick);
         this.windowBg.addChild(this.tabBank);
         
         // Load Bank Button (if bank is empty)
         this.btnLoadBank = this.createButton("Load Bank Items", 100, 24, 0x007aff, 0xffffff);
         this.btnLoadBank.x = 222;
         this.btnLoadBank.y = 44;
         this.btnLoadBank.addEventListener(MouseEvent.CLICK, this.onLoadBankClick);
         this.windowBg.addChild(this.btnLoadBank);
         
         // Selection Helpers
         this.btnSelectAll = this.createButton("Select All", 80, 22, 0x4a4a5a, 0xffffff);
         this.btnSelectAll.x = 12;
         this.btnSelectAll.y = 78;
         this.btnSelectAll.addEventListener(MouseEvent.CLICK, this.onSelectAllClick);
         this.windowBg.addChild(this.btnSelectAll);
         
         this.btnDeselectAll = this.createButton("Deselect All", 80, 22, 0x4a4a5a, 0xffffff);
         this.btnDeselectAll.x = 97;
         this.btnDeselectAll.y = 78;
         this.btnDeselectAll.addEventListener(MouseEvent.CLICK, this.onDeselectAllClick);
         this.windowBg.addChild(this.btnDeselectAll);
         
         // Rows Container
         this.rowsContainer = new Sprite();
         this.rowsContainer.x = 12;
         this.rowsContainer.y = 108;
         this.windowBg.addChild(this.rowsContainer);
         
         this.createListRows();
         
         // Pagination
         this.btnPrev = this.createButton("<- Prev", 70, 22, 0x3e3e4a, 0xffffff);
         this.btnPrev.x = 12;
         this.btnPrev.y = 398;
         this.btnPrev.addEventListener(MouseEvent.CLICK, this.onPrevClick);
         this.windowBg.addChild(this.btnPrev);
         
         this.txtPageInfo = new TextField();
         this.txtPageInfo.defaultTextFormat = new TextFormat("Arial", 11, 0xffffff, true, null, null, null, null, TextFormatAlign.CENTER);
         this.txtPageInfo.text = "Page 1 / 1";
         this.txtPageInfo.x = 87;
         this.txtPageInfo.y = 401;
         this.txtPageInfo.width = 116;
         this.txtPageInfo.height = 20;
         this.txtPageInfo.selectable = false;
         this.txtPageInfo.mouseEnabled = false;
         this.windowBg.addChild(this.txtPageInfo);
         
         this.btnNext = this.createButton("Next ->", 70, 22, 0x3e3e4a, 0xffffff);
         this.btnNext.x = 208;
         this.btnNext.y = 398;
         this.btnNext.addEventListener(MouseEvent.CLICK, this.onNextClick);
         this.windowBg.addChild(this.btnNext);
         
         // Status / Information Text
         this.txtStatus = new TextField();
         this.txtStatus.defaultTextFormat = new TextFormat("Arial", 11, 0xffb231, true);
         this.txtStatus.text = "Ready.";
         this.txtStatus.x = 12;
         this.txtStatus.y = 445;
         this.txtStatus.width = 400;
         this.txtStatus.height = 20;
         this.txtStatus.selectable = false;
         this.txtStatus.mouseEnabled = false;
         this.windowBg.addChild(this.txtStatus);
         
         // Action Buttons
         this.btnActionTransfer = this.createButton("TRANSFER", 100, 30, 0xffb231, 0x1e1e24);
         this.btnActionTransfer.x = 295;
         this.btnActionTransfer.y = 78;
         this.btnActionTransfer.addEventListener(MouseEvent.CLICK, this.onTransferClick);
         this.windowBg.addChild(this.btnActionTransfer);
         
         this.btnActionSell = this.createButton("SELL", 100, 30, 0x34c759, 0xffffff);
         this.btnActionSell.x = 295;
         this.btnActionSell.y = 114;
         this.btnActionSell.addEventListener(MouseEvent.CLICK, this.onSellClick);
         this.windowBg.addChild(this.btnActionSell);
         
         this.btnActionDiscard = this.createButton("DISCARD", 100, 30, 0xff3b30, 0xffffff);
         this.btnActionDiscard.x = 295;
         this.btnActionDiscard.y = 150;
         this.btnActionDiscard.addEventListener(MouseEvent.CLICK, this.onDiscardClick);
         this.windowBg.addChild(this.btnActionDiscard);
         
         this.updateTabStyles();
      }
      
      private function onTitleDown(e:MouseEvent) : void
      {
         this.startDrag();
      }
      
      private function onTitleUp(e:MouseEvent) : void
      {
         this.stopDrag();
      }
      
      private function onCloseClick(e:MouseEvent) : void
      {
         this.closeWindow();
      }
      
      private function onTabInvClick(e:MouseEvent) : void
      {
         this.switchTab("Inventory");
      }
      
      private function onTabBankClick(e:MouseEvent) : void
      {
         this.switchTab("Bank");
      }
      
      private function onLoadBankClick(e:MouseEvent) : void
      {
         Bank.LoadBankItems();
         this.txtStatus.text = "Loading bank items...";
         var checkTimer:Timer = new Timer(1000, 1);
         checkTimer.addEventListener(TimerEvent.TIMER_COMPLETE, this.onBankCheckTimer);
         checkTimer.start();
      }
      
      private function onBankCheckTimer(e:TimerEvent) : void
      {
         this.refreshData();
      }
      
      private function onSelectAllClick(e:MouseEvent) : void
      {
         this.selectAll(true);
      }
      
      private function onDeselectAllClick(e:MouseEvent) : void
      {
         this.selectAll(false);
      }
      
      private function onPrevClick(e:MouseEvent) : void
      {
         this.changePage(-1);
      }
      
      private function onNextClick(e:MouseEvent) : void
      {
         this.changePage(1);
      }
      
      private function onTransferClick(e:MouseEvent) : void
      {
         this.startBulkAction("transfer");
      }
      
      private function onSellClick(e:MouseEvent) : void
      {
         this.startBulkAction("sell");
      }
      
      private function onDiscardClick(e:MouseEvent) : void
      {
         this.startBulkAction("discard");
      }
      
      private function createButton(label:String, w:int, h:int, bgColor:uint, textColor:uint) : Sprite
      {
         var s:Sprite = new Sprite();
         s.buttonMode = true;
         s.useHandCursor = true;
         
         var bg:Shape = new Shape();
         bg.graphics.beginFill(bgColor, 1);
         bg.graphics.drawRoundRect(0, 0, w, h, 4, 4);
         bg.graphics.endFill();
         s.addChild(bg);
         
         var txt:TextField = new TextField();
         txt.defaultTextFormat = new TextFormat("Arial", 11, textColor, true, null, null, null, null, TextFormatAlign.CENTER);
         txt.text = label;
         txt.width = w;
         txt.height = h;
         txt.y = (h - 16) / 2;
         txt.selectable = false;
         txt.mouseEnabled = false;
         s.addChild(txt);
         
         return s;
      }
      
      private function createListRows() : void
      {
         var rowY:int = 0;
         var rowW:int = 275;
         var rowH:int = 28;
         
         for(var i:int = 0; i < this.itemsPerPage; i++)
         {
            var row:Sprite = new Sprite();
            row.y = rowY;
            this.rowsContainer.addChild(row);
            
            // Alternating Row BG
            var bg:Shape = new Shape();
            var color:uint = (i % 2 == 0) ? 0x22222a : 0x262630;
            bg.graphics.beginFill(color, 1);
            bg.graphics.drawRoundRect(0, 0, rowW, rowH, 4, 4);
            bg.graphics.endFill();
            row.addChild(bg);
            
            // Checkbox Container
            var chk:Sprite = new Sprite();
            chk.name = String(i); // Store index in name property
            chk.x = 8;
            chk.y = 6;
            chk.buttonMode = true;
            chk.useHandCursor = true;
            
            var chkBox:Shape = new Shape();
            chkBox.graphics.lineStyle(1.5, 0x7f7f8f);
            chkBox.graphics.beginFill(0x1a1a24);
            chkBox.graphics.drawRect(0, 0, 16, 16);
            chkBox.graphics.endFill();
            chk.addChild(chkBox);
            row.addChild(chk);
            
            // Item Name
            var txtName:TextField = new TextField();
            txtName.defaultTextFormat = new TextFormat("Arial", 11, 0xffffff, true);
            txtName.x = 32;
            txtName.y = 5;
            txtName.width = 170;
            txtName.height = 20;
            txtName.selectable = false;
            txtName.mouseEnabled = false;
            row.addChild(txtName);
            
            // Item Info (Qty / Type / coins)
            var txtInfo:TextField = new TextField();
            txtInfo.defaultTextFormat = new TextFormat("Arial", 9, 0xa0a0a0, false, null, null, null, null, TextFormatAlign.RIGHT);
            txtInfo.x = 202;
            txtInfo.y = 7;
            txtInfo.width = 65;
            txtInfo.height = 20;
            txtInfo.selectable = false;
            txtInfo.mouseEnabled = false;
            row.addChild(txtInfo);
            
            this.rowElements.push({
               "container": row,
               "bg": bg,
               "chk": chk,
               "chkBox": chkBox,
               "txtName": txtName,
               "txtInfo": txtInfo,
               "item": null
            });
            
            // Row Click Listener
            chk.addEventListener(MouseEvent.CLICK, this.onRowClick);
            
            rowY += 29;
         }
      }
      
      private function onRowClick(e:MouseEvent) : void
      {
         var chk:Sprite = e.currentTarget as Sprite;
         var index:int = parseInt(chk.name);
         var element:Object = this.rowElements[index];
         if(element.item != null)
         {
            var itemId:int = element.item.ItemID;
            this.selectedItemIDs[itemId] = !this.selectedItemIDs[itemId];
            this.updateRowCheckbox(element, this.selectedItemIDs[itemId]);
         }
      }
      
      private function updateRowCheckbox(element:Object, isChecked:Boolean) : void
      {
         var chkBox:Shape = element.chkBox;
         chkBox.graphics.clear();
         if(isChecked)
         {
            chkBox.graphics.lineStyle(1.5, 0xffb231);
            chkBox.graphics.beginFill(0xffb231);
            chkBox.graphics.drawRect(0, 0, 16, 16);
            // Draw Checkmark
            chkBox.graphics.lineStyle(2, 0x1e1e24);
            chkBox.graphics.moveTo(3, 8);
            chkBox.graphics.lineTo(7, 12);
            chkBox.graphics.lineTo(13, 4);
            chkBox.graphics.endFill();
         }
         else
         {
            chkBox.graphics.lineStyle(1.5, 0x7f7f8f);
            chkBox.graphics.beginFill(0x1a1a24);
            chkBox.graphics.drawRect(0, 0, 16, 16);
            chkBox.graphics.endFill();
         }
      }
      
      private function openWindow() : void
      {
         if(Root.Game)
         {
            Root.Game.addChild(this);
            if(Root.Game.stage)
            {
               this.x = (Root.Game.stage.stageWidth - 420) / 2;
               this.y = (Root.Game.stage.stageHeight - 470) / 2;
            }
         }
         this.refreshData();
      }
      
      private function closeWindow() : void
      {
         if(this.parent)
         {
            this.parent.removeChild(this);
         }
      }
      
      private function switchTab(tab:String) : void
      {
         this.currentTab = tab;
         this.currentPage = 0;
         this.selectedItemIDs = new Dictionary();
         this.updateTabStyles();
         this.refreshData();
      }
      
      private function updateTabStyles() : void
      {
         this.drawButtonBg(this.tabInv, this.currentTab == "Inventory" ? 0xffb231 : 0x3e3e4a, this.currentTab == "Inventory" ? 0x1e1e24 : 0xffffff, 100, 24);
         this.drawButtonBg(this.tabBank, this.currentTab == "Bank" ? 0xffb231 : 0x3e3e4a, this.currentTab == "Bank" ? 0x1e1e24 : 0xffffff, 100, 24);
         
         var transText:String = this.currentTab == "Inventory" ? "TO BANK" : "TO INV";
         var txt:TextField = this.btnActionTransfer.getChildAt(1) as TextField;
         txt.text = transText;
      }
      
      private function drawButtonBg(btn:Sprite, color:uint, textColor:uint, w:int, h:int) : void
      {
         var bg:Shape = btn.getChildAt(0) as Shape;
         bg.graphics.clear();
         bg.graphics.beginFill(color, 1);
         bg.graphics.drawRoundRect(0, 0, w, h, 4, 4);
         bg.graphics.endFill();
         
         var txt:TextField = btn.getChildAt(1) as TextField;
         txt.textColor = textColor;
      }
      
      private function refreshData() : void
      {
         this.itemsList = [];
         
         if(!Root.Game || !Root.Game.world || !Root.Game.world.myAvatar)
         {
            this.txtStatus.text = "Error: Game not loaded.";
            return;
         }
         
         if(this.currentTab == "Inventory")
         {
            var invItems:Array = Root.Game.world.myAvatar.items;
            if(invItems != null)
            {
               for each(var item:Object in invItems)
               {
                  if(!item.bEquip)
                  {
                     this.itemsList.push(item);
                  }
               }
            }
            this.btnLoadBank.visible = false;
         }
         else
         {
            if(Root.Game.world.bankinfo != null && Root.Game.world.bankinfo.items != null)
            {
               var bankItems:Array = Root.Game.world.bankinfo.items;
               for each(var bItem:Object in bankItems)
               {
                  this.itemsList.push(bItem);
               }
            }
            this.btnLoadBank.visible = true;
         }
         
         this.itemsList.sortOn("sName");
         this.displayPage();
      }
      
      private function displayPage() : void
      {
         var totalItems:int = this.itemsList.length;
         var maxPage:int = Math.max(0, Math.ceil(totalItems / this.itemsPerPage) - 1);
         
         if(this.currentPage > maxPage)
         {
            this.currentPage = maxPage;
         }
         if(this.currentPage < 0)
         {
            this.currentPage = 0;
         }
         
         var startIdx:int = this.currentPage * this.itemsPerPage;
         
         for(var i:int = 0; i < this.itemsPerPage; i++)
         {
            var element:Object = this.rowElements[i];
            var itemIdx:int = startIdx + i;
            
            if(itemIdx < totalItems)
            {
               var item:Object = this.itemsList[itemIdx];
               element.item = item;
               element.container.visible = true;
               
               element.txtName.text = item.sName;
               if(item.bCoins)
               {
                  element.txtName.textColor = 0xffd700;
               }
               else
               {
                  element.txtName.textColor = 0xffffff;
               }
               
               var infoStr:String = "";
               if(item.iQty > 1)
               {
                  infoStr += "x" + item.iQty + " ";
               }
               infoStr += item.sType;
               element.txtInfo.text = infoStr;
               
               var isChecked:Boolean = this.selectedItemIDs[item.ItemID] == true;
               this.updateRowCheckbox(element, isChecked);
            }
            else
            {
               element.item = null;
               element.container.visible = false;
            }
         }
         
         this.txtPageInfo.text = "Page " + (this.currentPage + 1) + " / " + (maxPage + 1) + " (" + totalItems + " items)";
         
         if(this.actionQueue.length == 0)
         {
            this.txtStatus.text = "Selected: " + getSelectedCount() + " items.";
         }
      }
      
      private function changePage(dir:int) : void
      {
         this.currentPage += dir;
         this.displayPage();
      }
      
      private function selectAll(check:Boolean) : void
      {
         var startIdx:int = this.currentPage * this.itemsPerPage;
         var totalItems:int = this.itemsList.length;
         
         for(var i:int = 0; i < this.itemsPerPage; i++)
         {
            var itemIdx:int = startIdx + i;
            if(itemIdx < totalItems)
            {
               var item:Object = this.itemsList[itemIdx];
               if(check)
               {
                  this.selectedItemIDs[item.ItemID] = true;
               }
               else
               {
                  delete this.selectedItemIDs[item.ItemID];
               }
            }
         }
         this.displayPage();
      }
      
      private function getSelectedCount() : int
      {
         var count:int = 0;
         for(var key:Object in this.selectedItemIDs)
         {
            if(this.selectedItemIDs[key] == true)
            {
               count++;
            }
         }
         return count;
      }
      
      private function startBulkAction(type:String) : void
      {
         if(this.queueTimer.running)
         {
            this.txtStatus.text = "Wait! Another action is still processing.";
            return;
         }
         
         this.actionQueue = [];
         this.actionType = type;
         
         for each(var item:Object in this.itemsList)
         {
            if(this.selectedItemIDs[item.ItemID] == true)
            {
               this.actionQueue.push(item);
            }
         }
         
         if(this.actionQueue.length == 0)
         {
            this.txtStatus.text = "Please select at least one item first!";
            return;
         }
         
         this.txtStatus.text = "Processing bulk action '" + type.toUpperCase() + "' for " + this.actionQueue.length + " items...";
         
         this.selectedItemIDs = new Dictionary();
         this.queueTimer.start();
      }
      
      private function processNextQueueItem(e:TimerEvent) : void
      {
         if(this.actionQueue.length == 0)
         {
            this.queueTimer.stop();
            this.txtStatus.text = "Action finished successfully.";
            this.refreshData();
            return;
         }
         
         var item:Object = this.actionQueue.shift();
         this.txtStatus.text = "Processing: " + item.sName + " (" + this.actionQueue.length + " left)...";
         
         try
         {
            if(this.actionType == "transfer")
            {
               if(this.currentTab == "Inventory")
               {
                  Root.Game.world.sendBankFromInvRequest(item);
               }
               else
               {
                  Root.Game.world.sendBankToInvRequest(item);
               }
            }
            else if(this.actionType == "sell")
            {
               Root.Game.world.sendSellItemRequest(item);
            }
            else if(this.actionType == "discard")
            {
               Root.Game.world.sendDiscardItemRequest(item);
            }
         }
         catch(err:Error)
         {
            trace("Error processing queue item " + item.sName + ": " + err.message);
         }
      }
   }
}
