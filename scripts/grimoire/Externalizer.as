package grimoire
{
   import flash.external.*;
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.text.*;
   import flash.utils.*;
   import grimoire.game.*;
   
   public class Externalizer
   {
      public function Externalizer()
      {
         super();
      }
      
      public static function debugS(param1:String) : void
      {
         ExternalInterface.call("debug",param1);
      }
      
      private var rootRef:Root;

      public function init(param1:Root) : void
      {
         this.rootRef = param1;
         try
         {
            Object(param1).initMultiSelect = this.initMultiSelect;
         }
         catch(errDynamic:Error)
         {
            trace("Could not attach initMultiSelect dynamically: " + errDynamic.message);
         }
         if(param1.stage != null)
         {
            param1.stage.addEventListener(Event.ENTER_FRAME, this.onRootEnterFrame);
         }
         else
         {
            this.rootRef.addEventListener(Event.ENTER_FRAME, this.onRootEnterFrame);
         }
         this.addCallback("IsLoggedIn",Player.IsLoggedIn);
         this.addCallback("Cell",Player.Cell);
         this.addCallback("Pad",Player.Pad);
         this.addCallback("Class",Player.PlayerClass);
         this.addCallback("State",Player.State);
         this.addCallback("Health",Player.Health);
         this.addCallback("HealthMax",Player.HealthMax);
         this.addCallback("Mana",Player.Mana);
         this.addCallback("ManaMax",Player.ManaMax);
         this.addCallback("Map",Player.Map);
         this.addCallback("Level",Player.Level);
         this.addCallback("Gold",Player.Gold);
         this.addCallback("HasTarget",Player.HasTarget);
         this.addCallback("IsAfk",Player.IsAfk);
         this.addCallback("AllSkillsAvailable",Player.AllSkillsAvailable);
         this.addCallback("SkillAvailable",Player.SkillAvailable);
         this.addCallback("Position",Player.Position);
         this.addCallback("WalkToPoint",Player.WalkToPoint);
         this.addCallback("CancelAutoAttack",Player.CancelAutoAttack);
         this.addCallback("CancelTarget",Player.CancelTarget);
         this.addCallback("CancelTargetSelf",Player.CancelTargetSelf);
         this.addCallback("MuteToggle",Player.MuteToggle);
         this.addCallback("AttackMonster",Player.AttackMonster);
         this.addCallback("AttackMonsterByMonMapId",Player.AttackMonsterByMonMapId);
         this.addCallback("Jump",Player.Jump);
         this.addCallback("Rest",Player.Rest);
         this.addCallback("Join",Player.Join);
         this.addCallback("Equip",Player.Equip);
         this.addCallback("EquipPotion",Player.EquipPotion);
         this.addCallback("GoTo",Player.GoTo);
         this.addCallback("UseBoost",Player.UseBoost);
         this.addCallback("UseSkill",Player.UseSkill);
         this.addCallback("ForceUseSkill",Player.ForceUseSkill);
         this.addCallback("GetMapItem",Player.GetMapItem);
         this.addCallback("Logout",Player.Logout);
         this.addCallback("HasActiveBoost",Player.HasActiveBoost);
         this.addCallback("UserID",Player.UserID);
         this.addCallback("CharID",Player.CharID);
         this.addCallback("Gender",Player.Gender);
         this.addCallback("SetEquip",Player.SetEquip);
         this.addCallback("EquipLocalSWF",Player.EquipLocalSWF);
         this.addCallback("GetEquip",Player.GetEquip);
         this.addCallback("Buff",Player.Buff);
         this.addCallback("PlayerData",Player.PlayerData);
         this.addCallback("GetFactions",Player.GetFactions);
         this.addCallback("ChangeName",Player.ChangeName);
         this.addCallback("ChangeGuild",Player.ChangeGuild);
         this.addCallback("SetTargetPlayer",Player.SetTargetPlayer);
         this.addCallback("ChangeAccessLevel",Player.ChangeAccessLevel);
         this.addCallback("GetTargetHealth",Player.GetTargetHealth);
         this.addCallback("CheckPlayerInMyCell",Player.CheckPlayerInMyCell);
         this.addCallback("GetSkillCooldown",Player.GetSkillCooldown);
         this.addCallback("SetSkillCooldown",Player.SetSkillCooldown);
         this.addCallback("SetSkillRange",Player.SetSkillRange);
         this.addCallback("SetSkillMana",Player.SetSkillMana);
         this.addCallback("SetTargetPvP",Player.SetTargetPvP);
         this.addCallback("GetAvatars",Player.GetAvatars);
         this.addCallback("IsMember",Player.IsMember);
         this.addCallback("GetAurasValue",Player.GetAurasValue);
         this.addCallback("AuraDuration",Player.GetAurasDuration);
         this.addCallback("ResetAura",Player.ResetAura);
         this.addCallback("ChangeColorName",Player.ChangeColorName);
         this.addCallback("GetAccessLevel",Player.GetAccessLevel);
         this.addCallback("MapLoadComplete",World.MapLoadComplete);
         this.addCallback("ReloadMap",World.ReloadMap);
         this.addCallback("LoadMap",World.LoadMap);
         this.addCallback("PlayersInMap",World.PlayersInMap);
         this.addCallback("IsActionAvailable",World.IsActionAvailable);
         this.addCallback("GetMonstersInCell",World.GetMonstersInCell);
         this.addCallback("GetVisibleMonstersInCell",World.GetVisibleMonstersInCell);
         this.addCallback("GetMonsterHealth",World.GetMonsterHealth);
         this.addCallback("SetSpawnPoint",World.SetSpawnPoint);
         this.addCallback("IsMonsterAvailable",World.IsMonsterAvailable);
         this.addCallback("IsMonsterAvailableByMonMapID",World.IsMonsterAvailableByMonMapID);
         this.addCallback("GetSkillName",World.GetSkillName);
         this.addCallback("GetCells",World.GetCells);
         this.addCallback("GetItemTree",World.GetItemTree);
         this.addCallback("RoomId",World.RoomId);
         this.addCallback("RoomNumber",World.RoomNumber);
         this.addCallback("Players",World.Players);
         this.addCallback("PlayerByName",World.PlayerByName);
         this.addCallback("SetWalkSpeed",Player.SetWalkSpeed);
         this.addCallback("GetCellPlayers",World.GetCellPlayers);
         this.addCallback("CheckCellPlayer",World.CheckCellPlayer);
         this.addCallback("GetPlayerHealth",World.GetPlayerHealth);
         this.addCallback("GetPlayerHealthPercentage",World.GetPlayerHealthPercentage);
         this.addCallback("RejectDrop",World.RejectDrop);
         this.addCallback("SetMapQuestVal",World.SetMapQuestVal);
         this.addCallback("IsInProgress",Quests.IsInProgress);
         this.addCallback("Complete",Quests.Complete);
         this.addCallback("Accept",Quests.Accept);
         this.addCallback("LoadQuest",Quests.Load);
         this.addCallback("LoadQuests",Quests.LoadMultiple);
         this.addCallback("GetQuests",Quests.GetQuests);
         this.addCallback("GetQuestTree",Quests.GetQuestTree);
         this.addCallback("CanComplete",Quests.CanComplete);
         this.addCallback("IsAvailable",Quests.IsAvailable);
         this.addCallback("GetShops",Shops.GetShops);
         this.addCallback("LoadShop",Shops.Load);
         this.addCallback("LoadHairShop",Shops.LoadHairShop);
         this.addCallback("LoadArmorCustomizer",Shops.LoadArmorCustomizer);
         this.addCallback("SellItem",Shops.SellItem);
         this.addCallback("ResetShopInfo",Shops.ResetShopInfo);
         this.addCallback("IsShopLoaded",Shops.IsShopLoaded);
         this.addCallback("BuyItem",Shops.BuyItem);
         this.addCallback("BuyItemQty",Shops.BuyItemQty);
         this.addCallback("BuyItemQtyById",Shops.BuyItemQtyById);
         this.addCallback("GetBank",Bank.GetBank);
         this.addCallback("GetBankItems",Bank.GetBankItems);
         this.addCallback("GetBankItemByName",Bank.GetItemByName2);
         this.addCallback("BankSlots",Bank.BankSlots);
         this.addCallback("UsedBankSlots",Bank.UsedBankSlots);
         this.addCallback("TransferToBank",Bank.TransferToBank);
         this.addCallback("TransferToInventory",Bank.TransferToInventory);
         this.addCallback("BankSwap",Bank.BankSwap);
         this.addCallback("ShowBank",Bank.Show);
         this.addCallback("LoadBankItems",Bank.LoadBankItems);
         this.addCallback("GetInventoryItems",Inventory.GetInventoryItems);
         this.addCallback("GetInventoryItemByName",Inventory.GetItemByName2);
         this.addCallback("InventorySlots",Inventory.InventorySlots);
         this.addCallback("UsedInventorySlots",Inventory.UsedInventorySlots);
         this.addCallback("GetTempItems",TempInventory.GetTempItems);
         this.addCallback("ItemIsInTemp",TempInventory.ItemIsInTemp);
         this.addCallback("GetHouseItems",House.GetHouseItems);
         this.addCallback("HouseSlots",House.HouseSlots);
         this.addCallback("IsTemporarilyKicked",AutoRelogin.IsTemporarilyKicked);
         this.addCallback("Login",AutoRelogin.Login);
         this.addCallback("FixLogin",AutoRelogin.FixLogin);
         this.addCallback("ResetServers",AutoRelogin.ResetServers);
         this.addCallback("AreServersLoaded",AutoRelogin.AreServersLoaded);
         this.addCallback("Connect",AutoRelogin.Connect);
         this.addCallback("SetInfiniteRange",Settings.SetInfiniteRange);
         this.addCallback("SetProvokeMonsters",Settings.SetProvokeMonsters);
         this.addCallback("SetEnemyMagnet",Settings.SetEnemyMagnet);
         this.addCallback("SetLagKiller",Settings.SetLagKiller);
         this.addCallback("DestroyPlayers",Settings.DestroyPlayers);
         this.addCallback("SetSkipCutscenes",Settings.SetSkipCutscenes);
         this.addCallback("SetFPS",param1.SetFPS);
         this.addCallback("RealAddress",param1.RealAddress);
         this.addCallback("RealPort",param1.RealPort);
         this.addCallback("ServerName",param1.ServerName);
         this.addCallback("GetUsername",param1.GetUsername);
         this.addCallback("GetPassword",param1.GetPassword);
         this.addCallback("SetTitle",param1.SetTitle);
         this.addCallback("SendMessage",param1.SendMessage);
         this.addCallback("IsConnMCBackButtonVisible",param1.IsConnMCBackButtonVisible);
         this.addCallback("GetConnMC",param1.GetConnMC);
         this.addCallback("HideConnMC",param1.HideConnMC);
         this.addCallback("getGameObject",Caller.getGameObject);
         this.addCallback("getGameObjectS",Caller.getGameObjectS);
         this.addCallback("setGameObject",Caller.setGameObject);
         this.addCallback("getArrayObject",Caller.getArrayObject);
         this.addCallback("setArrayObject",Caller.setArrayObject);
         this.addCallback("callGameFunction",Caller.callGameFunction);
         this.addCallback("callGameFunction0",Caller.callGameFunction0);
         this.addCallback("selectArrayObjects",Caller.selectArrayObjects);
         this.addCallback("isNull",Caller.isNull);
         this.addCallback("sendClientPacket",Caller.sendClientPacket);
         this.debug("Externalizer::init done.");
      }
      
      public function addCallback(param1:String, param2:Function) : void
      {
         ExternalInterface.addCallback(param1,param2);
      }
      
      public function call(param1:String, ... rest) : *
      {
         return ExternalInterface.call(param1,rest);
      }
      
      public function debug(param1:String) : void
      {
         this.call("debug",param1);
         trace("debug: " + param1);
      }

      private var msModeActive:Boolean = false;
      private var lastInvLength:int = -1;
      private var lastBankLength:int = -1;
      private var wasInvOpen:Boolean = false;
      private var msFavoritesCache:Object = null;
      private var msLastLoadedUser:String = null;
      private var sfcHooked:Boolean = false;
      private var customFocusIcon:String = "iwarmor";
      private var msShownItems:Dictionary = new Dictionary();
      private var lastSortedChildren:Dictionary = new Dictionary(true);
      private var rowStates:Dictionary = new Dictionary(true);

      private function onRootEnterFrame(e:Event) : void
      {
         try
         {

            if(Root.Game != null && Root.Game.world != null && Root.Game.world.myAvatar != null && Root.Game.ui != null)
            {
               if(!this.msToggleBtn)
               {
                  this.initMultiSelect();
               }
               
               if(Root.Game.sfc != null && !this.sfcHooked)
               {
                  this.sfcHooked = true;
                  Root.Game.sfc.addEventListener("onExtensionResponse", this.onSfcExtensionResponse, false, 1000, true);
               }
               
               // Ensure button is on the UI layer and always on top
               if(this.msToggleBtn && this.msToggleBtn.parent != Root.Game.ui)
               {
                  Root.Game.ui.addChild(this.msToggleBtn);
                  if(Root.Game.ui.mcPopup)
                  {
                     Root.Game.ui.mcPopup.addEventListener(MouseEvent.CLICK, this.onNativePopupClick, true, 100);
                     Root.Game.ui.mcPopup.addEventListener(MouseEvent.MOUSE_DOWN, this.onNativePopupClick, true, 100);
                     Root.Game.ui.mcPopup.addEventListener(MouseEvent.MOUSE_UP, this.onNativePopupClick, true, 100);
                  }
               }
               if(this.msToggleBtn && this.msToggleBtn.parent == Root.Game.ui)
               {
                  Root.Game.ui.setChildIndex(this.msToggleBtn, Root.Game.ui.numChildren - 1);
               }
               
               // Ensure left buttons are on the Codex button container if active
               if(this.msModeActive)
               {
                  this.initMsLeftButtons();
                  this.initMsQtySlider();
                  
                  if(this.msLeftTransferBtn.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msLeftTransferBtn);
                  if(this.msLeftSellBtn.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msLeftSellBtn);
                  if(this.msLeftDiscardBtn.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msLeftDiscardBtn);
                  if(this.msLeftSelectAllBtn.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msLeftSelectAllBtn);
                  if(this.msLeftClearBtn.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msLeftClearBtn);
                  if(this.msLeftCharCustomizeBtn.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msLeftCharCustomizeBtn);
                  if(this.msLeftArmorCustomizeBtn.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msLeftArmorCustomizeBtn);
                   if(this.msLeftRefreshBtn.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msLeftRefreshBtn);
                  if(this.msQtySlider.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msQtySlider);
                  if(this.msCreditTxt && this.msCreditTxt.parent != this.msToggleBtn) this.msToggleBtn.addChild(this.msCreditTxt);
               }
               else
               {
                  if(this.msLeftTransferBtn && this.msLeftTransferBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftTransferBtn);
                  if(this.msLeftSellBtn && this.msLeftSellBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftSellBtn);
                  if(this.msLeftDiscardBtn && this.msLeftDiscardBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftDiscardBtn);
                  if(this.msLeftSelectAllBtn && this.msLeftSelectAllBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftSelectAllBtn);
                  if(this.msLeftClearBtn && this.msLeftClearBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftClearBtn);
                  if(this.msLeftCharCustomizeBtn && this.msLeftCharCustomizeBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftCharCustomizeBtn);
                  if(this.msLeftArmorCustomizeBtn && this.msLeftArmorCustomizeBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftArmorCustomizeBtn);
                  if(this.msLeftRefreshBtn && this.msLeftRefreshBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftRefreshBtn);
                  if(this.msQtySlider && this.msQtySlider.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msQtySlider);
                  if(this.msCreditTxt && this.msCreditTxt.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msCreditTxt);
               }
               
               var containers:Array = this.getListContainers();
               
               // Automatic list sorting check when open state or item counts change
               var isInvOpenNow:Boolean = false;
               if(Root.Game && Root.Game.ui && Root.Game.ui.mcPopup)
               {
                  var mcInv:* = Root.Game.ui.mcPopup.getChildByName("mcInventory") || Root.Game.ui.mcPopup.getChildByName("mcBank");
                  if(mcInv != null && mcInv.visible)
                  {
                     isInvOpenNow = true;
                  }
               }
               
               var invLength:int = 0;
               if(Root.Game && Root.Game.world && Root.Game.world.myAvatar && Root.Game.world.myAvatar.items)
               {
                  invLength = Root.Game.world.myAvatar.items.length;
               }
               
               var bankLength:int = 0;
               if(Root.Game && Root.Game.world && Root.Game.world.bankinfo && Root.Game.world.bankinfo.items)
               {
                  bankLength = Root.Game.world.bankinfo.items.length;
               }
               
               if((isInvOpenNow && !this.wasInvOpen) || invLength != this.lastInvLength || bankLength != this.lastBankLength)
               {
                  this.sortAllLists();
                  this.refreshActiveLists();
                  
                  this.lastInvLength = invLength;
                  this.lastBankLength = bankLength;
                  this.wasInvOpen = isInvOpenNow;
               }
               
               for each(var containerItem:Object in containers)
               {
                  var iList:* = containerItem.iList;
                  if(iList != null)
                  {
                     // Hook lists for click selection in Codex mode
                     if(this.msModeActive)
                     {
                        if(!this.msHookedLists[iList])
                        {
                           this.msHookedLists[iList] = true;
                           iList.addEventListener(MouseEvent.CLICK, this.onNativeRowClick, true, 100);
                           iList.addEventListener(MouseEvent.MOUSE_DOWN, this.onNativeRowClick, true, 100);
                           iList.addEventListener(MouseEvent.MOUSE_UP, this.onNativeRowClick, true, 100);
                        }
                     }
                     else
                     {
                        if(this.msHookedLists[iList])
                        {
                           delete this.msHookedLists[iList];
                           iList.removeEventListener(MouseEvent.CLICK, this.onNativeRowClick, true);
                           iList.removeEventListener(MouseEvent.MOUSE_DOWN, this.onNativeRowClick, true);
                           iList.removeEventListener(MouseEvent.MOUSE_UP, this.onNativeRowClick, true);
                        }
                     }
                     
                     for(var i:int = 0; i < iList.numChildren; i++)
                     {
                        var row:* = iList.getChildAt(i);
                        if(row != null && row.fData != null)
                        {
                           var itemData:Object = row.fData;
                           
                           // Check cached state to avoid per-frame layout and text rendering updates
                           var rState:Object = this.rowStates[row];
                           var isFav:Boolean = this.isItemFavorited(itemData.ItemID);
                           var isSel:Boolean = (this.msSelectedIDs[itemData.ItemID] != null);
                           var isShown:Boolean = this.isItemShown(itemData);
                           var isEquip:Boolean = (itemData.bEquip == 1);
                           
                           var needsUpdate:Boolean = (rState == null || 
                                                      rState.itemId != itemData.ItemID || 
                                                      rState.isFav != isFav || 
                                                      rState.isSelected != isSel || 
                                                      rState.isShown != isShown || 
                                                      rState.isEquipped != isEquip || 
                                                      rState.modeActive != this.msModeActive);
                           
                           if (needsUpdate)
                           {
                              if (rState == null)
                              {
                                 rState = {};
                                 this.rowStates[row] = rState;
                              }
                              rState.itemId = itemData.ItemID;
                              rState.isFav = isFav;
                              rState.isSelected = isSel;
                              rState.isShown = isShown;
                              rState.isEquipped = isEquip;
                              rState.modeActive = this.msModeActive;
                              
                              // Update selection/equip check mark visibility
                              if(row.check != null)
                              {
                                 if(this.msModeActive)
                                 {
                                    if(isEquip || isShown)
                                    {
                                       row.check.visible = false;
                                    }
                                    else
                                    {
                                       row.check.visible = isSel;
                                    }
                                 }
                                 else
                                 {
                                    row.check.visible = false;
                                 }
                              }
                              
                              // Enable mouseChildren on row so our favorite button gets click events!
                              if(row is DisplayObjectContainer)
                              {
                                 (row as DisplayObjectContainer).mouseChildren = true;
                              }
                              
                              // Set up Favorite Bookmark Button
                              this.setupFavoriteButton(row, itemData);
                           }
                        }
                     }

                      // Direct visual sort override (only runs when the children list has changed layout/order)
                      var childrenChanged:Boolean = false;
                      var cachedChildren:Array = this.lastSortedChildren[iList];
                      if (cachedChildren == null || cachedChildren.length != iList.numChildren)
                      {
                         childrenChanged = true;
                      }
                      else
                      {
                         for (var j:int = 0; j < iList.numChildren; j++)
                         {
                            if (iList.getChildAt(j) != cachedChildren[j])
                            {
                               childrenChanged = true;
                               break;
                            }
                         }
                      }
                      
                      if (childrenChanged)
                      {
                         var rows:Array = [];
                         var yCoords:Array = [];
                         for (var k:int = 0; k < iList.numChildren; k++)
                         {
                            var r:* = iList.getChildAt(k);
                            if (r != null && r.fData != null)
                            {
                               rows.push(r);
                               yCoords.push(r.y);
                            }
                         }
                         
                         if (rows.length > 1)
                         {
                            yCoords.sort(Array.NUMERIC);
                            
                            rows.sort(function(rowA:*, rowB:*):int {
                               return compareItems(rowA.fData, rowB.fData);
                            });
                            
                            for (var m:int = 0; m < rows.length; m++)
                            {
                               var sortedR:* = rows[m];
                               if (sortedR.y != yCoords[m])
                               {
                                  sortedR.y = yCoords[m];
                               }
                               if (iList.getChildIndex(sortedR) != m)
                               {
                                  iList.setChildIndex(sortedR, m);
                               }
                            }
                         }
                         
                         var sortedChildren:Array = [];
                         for (var n:int = 0; n < iList.numChildren; n++)
                         {
                            sortedChildren.push(iList.getChildAt(n));
                         }
                         this.lastSortedChildren[iList] = sortedChildren;
                      }
                  }
               }
            }
         }
         catch(err:Error)
         {
            trace("Error in onRootEnterFrame: " + err.message);
         }
      }
      
      private function onSfcExtensionResponse(e:Event) : void
      {
         try
         {
            if (e != null)
            {
               modifyAuraIcon(e);
               
               // Intercept wearItem packets to track cosmetically shown items
               if ("params" in e && e["params"] != null)
               {
                  var params:Object = e["params"];
                  if ("type" in params && "dataObj" in params && params.dataObj != null)
                  {
                     var type:String = String(params.type);
                     var dataObj:* = params.dataObj;
                     
                     if (type == "str" && dataObj is Array)
                     {
                        var arr:Array = dataObj as Array;
                        if (arr.length >= 5 && arr[2] == "wearItem")
                        {
                           var myUserId:int = Root.Game.sfc ? int(Root.Game.sfc.myUserId) : -1;
                           var isMe:Boolean = false;
                           if (myUserId != -1)
                           {
                              if (int(arr[4]) == myUserId || int(arr[3]) == myUserId)
                              {
                                 isMe = true;
                              }
                           }
                           else
                           {
                              isMe = true; // Fallback if myUserId is not available
                           }
                           
                           if (isMe)
                           {
                              // Scan indices from 3 onwards for any ID matching our inventory items
                              for (var j:int = 3; j < arr.length; j++)
                              {
                                 var val:int = int(arr[j]);
                                 if (val > 0 && val != myUserId)
                                 {
                                    this.recordShownItemByVal(val);
                                 }
                              }
                           }
                        }
                     }
                     else if (type == "json" && dataObj is Object)
                     {
                        if (dataObj.cmd == "wearItem")
                        {
                           var myUserId2:int = Root.Game.sfc ? int(Root.Game.sfc.myUserId) : -1;
                           var senderId2:int = dataObj.uid != null ? int(dataObj.uid) : -1;
                           
                           if (senderId2 == myUserId2 || myUserId2 == -1)
                           {
                              var itemId:int = dataObj.ItemID != null ? int(dataObj.ItemID) : (dataObj.itemId != null ? int(dataObj.itemId) : -1);
                              var charItemId:int = dataObj.CharItemID != null ? int(dataObj.CharItemID) : (dataObj.charItemId != null ? int(dataObj.charItemId) : -1);
                              
                              if (itemId > 0) this.recordShownItemByVal(itemId);
                              if (charItemId > 0) this.recordShownItemByVal(charItemId);
                           }
                        }
                     }
                  }
               }
            }
         }
         catch(err:Error)
         {
            trace("Error in onSfcExtensionResponse: " + err.message);
         }
      }

      private function recordShownItemByVal(val:int) : void
      {
         var targetItem:Object = null;
         if (Root.Game && Root.Game.world && Root.Game.world.myAvatar && Root.Game.world.myAvatar.items)
         {
            for each (var item:Object in Root.Game.world.myAvatar.items)
            {
               if (item.ItemID == val || item.CharItemID == val)
               {
                  targetItem = item;
                  break;
               }
            }
         }
         
         if (targetItem != null)
         {
            var targetSlot:String = targetItem.sES != null ? String(targetItem.sES).toLowerCase() : "";
            var targetType:String = targetItem.sType != null ? String(targetItem.sType).toLowerCase() : "";
            
            // Remove any other shown item in the same slot/type
            for (var key:* in this.msShownItems)
            {
               var shownItem:Object = this.msShownItems[key];
               if (shownItem != null && shownItem != targetItem)
               {
                  var slot:String = shownItem.sES != null ? String(shownItem.sES).toLowerCase() : "";
                  var type:String = shownItem.sType != null ? String(shownItem.sType).toLowerCase() : "";
                  if ((targetSlot != "" && slot == targetSlot) || (targetType != "" && type == targetType))
                  {
                     delete this.msShownItems[shownItem.ItemID];
                  }
               }
            }
            
            this.msShownItems[targetItem.ItemID] = targetItem;
            
            this.sortAllLists();
            this.refreshActiveLists();
         }
      }

      private function isItemShown(item:Object) : Boolean
      {
         if (item == null) return false;
         
         // 1. Check local packet-tracked shown dictionary
         if (this.msShownItems[item.ItemID] != null) return true;
         
         // 2. Check dynamic properties on the item itself
         if (item.bShow == 1 || item.bShow == true) return true;
         if (item.bWear == 1 || item.bWear == true) return true;
         if (item.bShown == 1 || item.bShown == true) return true;
         
         return false;
      }

      private function modifyAuraIcon(obj:*) : void
      {
         if (obj == null) return;
         
         // Explicit property checks for sealed/special classes (like Event, SFSEvent, SFSObject, etc.)
         try
         {
            if ("params" in obj && obj.params != null) {
               modifyAuraIcon(obj.params);
            }
         } catch(e:Error) {}
         try
         {
            if ("dataObj" in obj && obj.dataObj != null) {
               modifyAuraIcon(obj.dataObj);
            }
         } catch(e:Error) {}
         try
         {
            if ("obj" in obj && obj.obj != null) {
               modifyAuraIcon(obj.obj);
            }
         } catch(e:Error) {}
         try
         {
            if ("b" in obj && obj.b != null) {
               modifyAuraIcon(obj.b);
            }
         } catch(e:Error) {}
         try
         {
            if ("o" in obj && obj.o != null) {
               modifyAuraIcon(obj.o);
            }
         } catch(e:Error) {}
         try
         {
            if ("a" in obj && obj.a != null) {
               modifyAuraIcon(obj.a);
            }
         } catch(e:Error) {}
         try
         {
            if ("auras" in obj && obj.auras != null) {
               modifyAuraIcon(obj.auras);
            }
         } catch(e:Error) {}
         
         // Generic recursive traversal for Arrays/Vectors and dynamic Objects
         if (obj is Array || obj is Vector)
         {
            for (var i:int = 0; i < obj.length; i++)
            {
               if (obj[i] is Object)
               {
                  if (obj[i].nam != null && String(obj[i].nam).toLowerCase() == "focus" && "icon" in obj[i])
                  {
                     obj[i].icon = this.customFocusIcon;
                     this.debug("[Codex Hook] Focus aura icon changed to: " + this.customFocusIcon);
                  }
                  else
                  {
                     modifyAuraIcon(obj[i]);
                  }
               }
            }
         }
         else if (obj is Object)
         {
            if (obj.nam != null && String(obj.nam).toLowerCase() == "focus" && "icon" in obj)
            {
               obj.icon = this.customFocusIcon;
               this.debug("[Codex Hook] Focus aura icon changed to: " + this.customFocusIcon);
            }
            else
            {
               for (var key:String in obj)
               {
                  try
                  {
                     var val:* = obj[key];
                     if (val is Object)
                     {
                        modifyAuraIcon(val);
                     }
                  }
                  catch(e:Error) {}
               }
            }
         }
      }

      private function getListContainers() : Array
      {
         var results:Array = [];
         if(!Root.Game || !Root.Game.ui || !Root.Game.ui.mcPopup)
         {
            return results;
         }
         var mcInv:* = Root.Game.ui.mcPopup.getChildByName("mcInventory") || Root.Game.ui.mcPopup.getChildByName("mcBank");
         if(!mcInv)
         {
            return results;
         }
         
         for(var i:int = 0; i < mcInv.numChildren; i++)
         {
            var panel:* = mcInv.getChildAt(i);
            if(panel is DisplayObjectContainer)
            {
               var panelDoc:DisplayObjectContainer = panel as DisplayObjectContainer;
               for(var j:int = 0; j < panelDoc.numChildren; j++)
               {
                  var frame:* = panelDoc.getChildAt(j);
                  var frameType:String = getQualifiedClassName(frame);
                  if(frameType.indexOf("LPFFrameListViewTabbed") != -1)
                  {
                     var iList:* = frame.getChildByName("iList");
                     if(iList != null)
                     {
                        results.push({
                           "panelType": getQualifiedClassName(panel).split("::").pop(),
                           "iList": iList
                        });
                     }
                  }
               }
            }
         }
         return results;
      }

      // Variables for Codex Compact UI
      private var msLeftTransferBtn:Sprite;
      private var msLeftSellBtn:Sprite;
      private var msLeftDiscardBtn:Sprite;
      private var msLeftSelectAllBtn:Sprite;
      private var msLeftClearBtn:Sprite;
      private var msLeftCharCustomizeBtn:Sprite;
      private var msLeftArmorCustomizeBtn:Sprite;
      private var msLeftRefreshBtn:Sprite;
      private var msLeftLowQualityBtn:Sprite;
      private var msQtySlider:Sprite;
      private var msSliderThumb:Sprite;
      private var msSliderTrack:Shape;
      private var msSliderLabel:TextField;
      private var msSelectedQty:* = 1;
      private var msCreditTxt:TextField;
      
      private var msSelectedIDs:Dictionary;
      private var msHookedRows:Dictionary;
      private var msHookedLists:Dictionary;
      private var msActionQueue:Array;
      private var msActionType:String;
      private var msQueueTimer:Timer;
      private var msToggleBtn:Sprite;
      private var msToggleBtnBg:Shape;
      private var msToggleBtnTxt:TextField;
      private var msConfirmCallback:Function = null;

      public function initMultiSelect() : void
      {
         if(!this.msToggleBtn)
         {
            this.msSelectedIDs = new Dictionary();
            this.msHookedRows = new Dictionary(true);
            this.msHookedLists = new Dictionary(true);
            this.msActionQueue = [];
            
            this.msQueueTimer = new Timer(400);
            this.msQueueTimer.addEventListener(TimerEvent.TIMER, this.processNextMsQueueItem);
            
            this.createMsToggleButton();
            
            if(Root.Game && Root.Game.ui)
            {
               Root.Game.ui.addChild(this.msToggleBtn);
                if(Root.Game.ui.mcPopup)
                {
                   Root.Game.ui.mcPopup.addEventListener(MouseEvent.CLICK, this.onNativePopupClick, true, 100);
                   Root.Game.ui.mcPopup.addEventListener(MouseEvent.MOUSE_DOWN, this.onNativePopupClick, true, 100);
                   Root.Game.ui.mcPopup.addEventListener(MouseEvent.MOUSE_UP, this.onNativePopupClick, true, 100);
                }
            }
         }
      }
      
            private function createMsToggleButton() : void
      {
         this.msToggleBtn = new Sprite();
         this.msToggleBtn.x = 10;
         this.msToggleBtn.y = 150;
         this.msToggleBtn.buttonMode = true;
         this.msToggleBtn.useHandCursor = true;
         this.msToggleBtn.cacheAsBitmap = true;
         
         this.msToggleBtnBg = new Shape();
         this.msToggleBtnBg.graphics.beginFill(0x1a1a24, 0.85);
         this.msToggleBtnBg.graphics.lineStyle(1.5, 0xffb231, 0.9);
         this.msToggleBtnBg.graphics.drawRoundRect(0, 0, 70, 22, 4, 4);
         this.msToggleBtnBg.graphics.endFill();
         this.msToggleBtn.addChild(this.msToggleBtnBg);
         
         this.msToggleBtnTxt = new TextField();
         this.msToggleBtnTxt.defaultTextFormat = new TextFormat("Arial", 11, 0xffb231, true, null, null, null, null, TextFormatAlign.CENTER);
         this.msToggleBtnTxt.text = "Codex";
         this.msToggleBtnTxt.width = 70;
         this.msToggleBtnTxt.height = 20;
         this.msToggleBtnTxt.y = 2;
         this.msToggleBtnTxt.selectable = false;
         this.msToggleBtnTxt.mouseEnabled = false;
         this.msToggleBtn.addChild(this.msToggleBtnTxt);
         
         this.msToggleBtn.addEventListener(MouseEvent.CLICK, this.onMsToggleClick);
         this.msToggleBtn.addEventListener(MouseEvent.MOUSE_DOWN, this.onMsToggleMouseDown);
         this.msToggleBtn.addEventListener(MouseEvent.MOUSE_UP, this.onMsToggleMouseUp);
         this.msToggleBtn.addEventListener(MouseEvent.ROLL_OVER, this.onMsToggleOver);
         this.msToggleBtn.addEventListener(MouseEvent.ROLL_OUT, this.onMsToggleOut);
      }
      
      private var dragStartX:Number = 0;
      private var dragStartY:Number = 0;
      private var isDragging:Boolean = false;

      private function onMsToggleMouseDown(e:MouseEvent) : void
      {
         if(this.msLeftTransferBtn && (e.target == this.msLeftTransferBtn || this.msLeftTransferBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftSellBtn && (e.target == this.msLeftSellBtn || this.msLeftSellBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftDiscardBtn && (e.target == this.msLeftDiscardBtn || this.msLeftDiscardBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftSelectAllBtn && (e.target == this.msLeftSelectAllBtn || this.msLeftSelectAllBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftClearBtn && (e.target == this.msLeftClearBtn || this.msLeftClearBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftCharCustomizeBtn && (e.target == this.msLeftCharCustomizeBtn || this.msLeftCharCustomizeBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftArmorCustomizeBtn && (e.target == this.msLeftArmorCustomizeBtn || this.msLeftArmorCustomizeBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftRefreshBtn && (e.target == this.msLeftRefreshBtn || this.msLeftRefreshBtn.contains(e.target as DisplayObject))) return;
         if(this.msQtySlider && (e.target == this.msQtySlider || this.msQtySlider.contains(e.target as DisplayObject))) return;
         
         this.dragStartX = this.msToggleBtn.x;
         this.dragStartY = this.msToggleBtn.y;
         this.isDragging = false;
         
         this.msToggleBtn.startDrag();
         if(this.msToggleBtn.stage)
         {
            this.msToggleBtn.stage.addEventListener(MouseEvent.MOUSE_MOVE, this.onMsToggleMouseMove);
         }
      }
      
      private function onMsToggleMouseMove(e:MouseEvent) : void
      {
         this.isDragging = true;
      }

      private function onMsToggleMouseUp(e:MouseEvent) : void
      {
         this.msToggleBtn.stopDrag();
         if(this.msToggleBtn.stage)
         {
            this.msToggleBtn.stage.removeEventListener(MouseEvent.MOUSE_MOVE, this.onMsToggleMouseMove);
         }
      }

            private function onMsToggleClick(e:MouseEvent) : void
      {
         if(this.msLeftTransferBtn && (e.target == this.msLeftTransferBtn || this.msLeftTransferBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftSellBtn && (e.target == this.msLeftSellBtn || this.msLeftSellBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftDiscardBtn && (e.target == this.msLeftDiscardBtn || this.msLeftDiscardBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftSelectAllBtn && (e.target == this.msLeftSelectAllBtn || this.msLeftSelectAllBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftClearBtn && (e.target == this.msLeftClearBtn || this.msLeftClearBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftCharCustomizeBtn && (e.target == this.msLeftCharCustomizeBtn || this.msLeftCharCustomizeBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftArmorCustomizeBtn && (e.target == this.msLeftArmorCustomizeBtn || this.msLeftArmorCustomizeBtn.contains(e.target as DisplayObject))) return;
         if(this.msLeftLowQualityBtn && (e.target == this.msLeftLowQualityBtn || this.msLeftLowQualityBtn.contains(e.target as DisplayObject))) return;
         if(this.msQtySlider && (e.target == this.msQtySlider || this.msQtySlider.contains(e.target as DisplayObject))) return;

         var dx:Number = this.msToggleBtn.x - this.dragStartX;
         var dy:Number = this.msToggleBtn.y - this.dragStartY;
         if(Math.sqrt(dx * dx + dy * dy) > 3)
         {
            return;
         }

         this.msModeActive = !this.msModeActive;
         this.msSelectedIDs = new Dictionary();
         
         if(this.msModeActive)
         {
            this.msToggleBtnBg.graphics.clear();
            this.msToggleBtnBg.graphics.beginFill(0x34c759, 0.85);
            this.msToggleBtnBg.graphics.lineStyle(1.5, 0xffffff, 1);
            this.msToggleBtnBg.graphics.drawRoundRect(0, 0, 70, 22, 4, 4);
            this.msToggleBtnBg.graphics.endFill();
            this.msToggleBtnTxt.textColor = 0xffffff;
            
            this.updateSelectedCountText();
         }
         else
         {
            if(this.msConfirmCallback != null)
            {
               this.resetCodexButtonsAfterConfirm();
            }
            this.msToggleBtnBg.graphics.clear();
            this.msToggleBtnBg.graphics.beginFill(0x1a1a24, 0.85);
            this.msToggleBtnBg.graphics.lineStyle(1.5, 0xffb231, 0.9);
            this.msToggleBtnBg.graphics.drawRoundRect(0, 0, 70, 22, 4, 4);
            this.msToggleBtnBg.graphics.endFill();
            this.msToggleBtnTxt.text = "Codex";
            this.msToggleBtnTxt.textColor = 0xffb231;
            
            if(this.msLeftTransferBtn && this.msLeftTransferBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftTransferBtn);
            if(this.msLeftSellBtn && this.msLeftSellBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftSellBtn);
            if(this.msLeftDiscardBtn && this.msLeftDiscardBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftDiscardBtn);
            if(this.msLeftSelectAllBtn && this.msLeftSelectAllBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftSelectAllBtn);
            if(this.msLeftClearBtn && this.msLeftClearBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftClearBtn);
            if(this.msLeftCharCustomizeBtn && this.msLeftCharCustomizeBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftCharCustomizeBtn);
            if(this.msLeftArmorCustomizeBtn && this.msLeftArmorCustomizeBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftArmorCustomizeBtn);
            if(this.msLeftRefreshBtn && this.msLeftRefreshBtn.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msLeftRefreshBtn);
            if(this.msQtySlider && this.msQtySlider.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msQtySlider);
            if(this.msCreditTxt && this.msCreditTxt.parent == this.msToggleBtn) this.msToggleBtn.removeChild(this.msCreditTxt);
            
            var containers:Array = this.getListContainers();
            for each(var item:Object in containers)
            {
               var iList:* = item.iList;
               if(iList != null)
               {
                  for(var i:int = 0; i < iList.numChildren; i++)
                  {
                     var row:* = iList.getChildAt(i);
                     if(row != null && row.fData != null && row.check != null)
                     {
                        row.check.visible = false;
                     }
                  }
               }
            }
         }
      }
      
      private function onMsToggleOver(e:MouseEvent) : void
      {
         if(this.msModeActive) return;
         this.msToggleBtnBg.graphics.clear();
         this.msToggleBtnBg.graphics.beginFill(0xffb231, 0.9);
         this.msToggleBtnBg.graphics.lineStyle(1.5, 0xffffff, 1);
         this.msToggleBtnBg.graphics.drawRoundRect(0, 0, 70, 22, 4, 4);
         this.msToggleBtnBg.graphics.endFill();
         this.msToggleBtnTxt.textColor = 0x1a1a24;
      }
      
      private function onMsToggleOut(e:MouseEvent) : void
      {
         if(this.msModeActive) return;
         this.msToggleBtnBg.graphics.clear();
         this.msToggleBtnBg.graphics.beginFill(0x1a1a24, 0.85);
         this.msToggleBtnBg.graphics.lineStyle(1.5, 0xffb231, 0.9);
         this.msToggleBtnBg.graphics.drawRoundRect(0, 0, 70, 22, 4, 4);
         this.msToggleBtnBg.graphics.endFill();
         this.msToggleBtnTxt.textColor = 0xffb231;
      }
      
      
      private function updateSelectedCountText() : void
      {
         var count:int = 0;
         for(var key:Object in this.msSelectedIDs)
         {
            if(this.msSelectedIDs[key] != null)
            {
               count++;
            }
         }
         if(this.msModeActive && this.msToggleBtnTxt && this.msConfirmCallback == null)
         {
            this.msToggleBtnTxt.text = "Codex: " + count;
         }
      }

      private function getButtonText(obj:DisplayObject) : String
      {
         if(obj is TextField)
         {
            return (obj as TextField).text;
         }
         if(obj is DisplayObjectContainer)
         {
            var doc:DisplayObjectContainer = obj as DisplayObjectContainer;
            for(var i:int = 0; i < doc.numChildren; i++)
            {
               var child:DisplayObject = doc.getChildAt(i);
               if(child is TextField)
               {
                  return (child as TextField).text;
               }
               if(child is DisplayObjectContainer)
               {
                  var subText:String = getButtonText(child);
                  if(subText != "")
                  {
                     return subText;
                  }
               }
            }
         }
         return "";
      }

      private function onNativePopupClick(e:MouseEvent) : void
      {
         if(!this.msModeActive)
         {
            return;
         }
         
         var selectedCount:int = 0;
         for(var key:* in this.msSelectedIDs)
         {
            selectedCount++;
         }
         if(selectedCount == 0)
         {
            return;
         }
         
         var ancestor:* = e.target;
         var matchedAction:String = null;
         
         while(ancestor != null && ancestor != Root.Game.ui.mcPopup)
         {
            var btnText:String = this.getButtonText(ancestor).toLowerCase();
            var btnName:String = String(ancestor.name).toLowerCase();
            
            if(btnText.indexOf("to bank") >= 0)
            {
               matchedAction = "transfer";
               break;
            }
            else if(btnText.indexOf("to inventory") >= 0)
            {
               matchedAction = "transfer";
               break;
            }
            else if(btnText.indexOf("swap") >= 0)
            {
               matchedAction = "transfer";
               break;
            }
            else if(btnText.indexOf("sell") >= 0 || btnName.indexOf("sell") >= 0)
            {
               matchedAction = "sell";
               break;
            }
            else if(btnName.indexOf("discard") >= 0 || btnName.indexOf("drop") >= 0 || btnName.indexOf("delete") >= 0 || btnName.indexOf("trash") >= 0 || btnName.indexOf("dbtn") >= 0)
            {
               matchedAction = "discard";
               break;
            }
            
            ancestor = ancestor.parent;
         }
         
         if(matchedAction != null)
         {
            e.stopImmediatePropagation();
            e.stopPropagation();
            
            if(e.type == MouseEvent.MOUSE_DOWN)
            {
               if(matchedAction == "sell")
               {
                  this.onLeftSellClick(e);
               }
               else if(matchedAction == "discard")
               {
                  this.onLeftDiscardClick(e);
               }
               else
               {
                  this.startMsBulkAction(matchedAction);
               }
            }
         }
      }

      private function createMsButton(label:String, w:int, h:int, bgColor:uint, textColor:uint) : Sprite
      {
         var btn:Sprite = new Sprite();
         btn.buttonMode = true;
         btn.useHandCursor = true;
         btn.cacheAsBitmap = true;
         
         var bg:Shape = new Shape();
         bg.graphics.beginFill(bgColor, 0.85);
         bg.graphics.lineStyle(1, 0xffffff, 0.3);
         bg.graphics.drawRoundRect(0, 0, w, h, 4, 4);
         bg.graphics.endFill();
         btn.addChild(bg);
         
         var txt:TextField = new TextField();
         txt.defaultTextFormat = new TextFormat("Arial", 9, textColor, true, null, null, null, null, TextFormatAlign.CENTER);
         txt.text = label;
         txt.width = w;
         txt.height = h;
         txt.y = (h - 14) / 2;
         txt.selectable = false;
         txt.mouseEnabled = false;
         btn.addChild(txt);
         
         return btn;
      }

      private function initMsLeftButtons() : void
      {
         // === BARIS 2 (Full Width) ===
         if(!this.msLeftTransferBtn)
         {
            // Transfer: Warna Biru, Full Width
            this.msLeftTransferBtn = this.createMsButton("Transfer", 70, 18, 0x007aff, 0xffffff);
            this.msLeftTransferBtn.x = 0;
            this.msLeftTransferBtn.y = 22; // Turun satu baris
            this.msLeftTransferBtn.addEventListener(MouseEvent.CLICK, this.onLeftTransferClick);
         }

         // === BARIS 3 (Kolom Ganda) ===
         if(!this.msLeftDiscardBtn)
         {
            // Trash: Warna Merah, Kiri
            this.msLeftDiscardBtn = this.createMsButton("Trash", 33, 18, 0xff3b30, 0xffffff);
            this.msLeftDiscardBtn.x = 0;
            this.msLeftDiscardBtn.y = 42;
            this.msLeftDiscardBtn.addEventListener(MouseEvent.CLICK, this.onLeftDiscardClick);
         }
         if(!this.msLeftSellBtn)
         {
            // Sell: Warna Hijau, Kanan
            this.msLeftSellBtn = this.createMsButton("Sell", 33, 18, 0x34c759, 0xffffff);
            this.msLeftSellBtn.x = 37; // Geser ke kanan
            this.msLeftSellBtn.y = 42;
            this.msLeftSellBtn.addEventListener(MouseEvent.CLICK, this.onLeftSellClick);
         }

         // === BARIS 4 (Kolom Ganda) ===
         if(!this.msLeftClearBtn)
         {
            // Clear: Warna Gelap, Teks Kuning, Kiri
            this.msLeftClearBtn = this.createMsButton("Clear", 33, 18, 0x2a2a35, 0xffb231);
            this.msLeftClearBtn.x = 0;
            this.msLeftClearBtn.y = 62;
            this.msLeftClearBtn.addEventListener(MouseEvent.CLICK, this.onLeftClearClick);
         }
         if(!this.msLeftSelectAllBtn)
         {
            // All: Warna Gelap, Teks Kuning, Kanan
            this.msLeftSelectAllBtn = this.createMsButton("All", 33, 18, 0x2a2a35, 0xffb231);
            this.msLeftSelectAllBtn.x = 37; // Geser ke kanan
            this.msLeftSelectAllBtn.y = 62;
            this.msLeftSelectAllBtn.addEventListener(MouseEvent.CLICK, this.onLeftSelectAllClick);
         }

         // === BARIS 5 (Kolom Ganda) ===
         if(!this.msLeftArmorCustomizeBtn)
         {
            // Armor: Warna Ungu Tua, Kiri (Ukurannya dikecilkan jadi 33 agar muat berdua)
            this.msLeftArmorCustomizeBtn = this.createMsButton("Armor", 33, 18, 0x5856d6, 0xffffff);
            this.msLeftArmorCustomizeBtn.x = 0;
            this.msLeftArmorCustomizeBtn.y = 82;
            this.msLeftArmorCustomizeBtn.addEventListener(MouseEvent.CLICK, this.onLeftArmorCustomizeClick);
         }
         if(!this.msLeftCharCustomizeBtn)
         {
            // Char: Warna Ungu Terang, Kanan
            this.msLeftCharCustomizeBtn = this.createMsButton("Char", 33, 18, 0xaf52de, 0xffffff);
            this.msLeftCharCustomizeBtn.x = 37; // Geser ke kanan
            this.msLeftCharCustomizeBtn.y = 82;
            this.msLeftCharCustomizeBtn.addEventListener(MouseEvent.CLICK, this.onLeftCharCustomizeClick);
         }
         if(!this.msLeftRefreshBtn)
         {
            this.msLeftRefreshBtn = this.createMsButton("Refresh", 70, 18, 0x5856d6, 0xffffff);
            this.msLeftRefreshBtn.x = 0;
            this.msLeftRefreshBtn.y = 102;
            this.msLeftRefreshBtn.addEventListener(MouseEvent.CLICK, this.onLeftRefreshClick);
         }
         if(!this.msCreditTxt)
         {
            this.msCreditTxt = new TextField();
            this.msCreditTxt.defaultTextFormat = new TextFormat("Arial", 9, 0xFFFFFF, false, null, null, null, null, TextFormatAlign.CENTER);
            this.msCreditTxt.text = "SXBB";
            this.msCreditTxt.width = 70;
            this.msCreditTxt.height = 14;
            this.msCreditTxt.y = 140;
            this.msCreditTxt.selectable = false;
            this.msCreditTxt.mouseEnabled = false;
         }
      }

      private function onLeftTransferClick(e:MouseEvent) : void
      {
         if(this.msConfirmCallback != null) return;
         this.startMsBulkAction("transfer");
      }

      private function onLeftSellClick(e:MouseEvent) : void
      {
         this.showCodexConfirm("Sell?", function():void {
            startMsBulkAction("sell");
         });
      }

      private function onLeftDiscardClick(e:MouseEvent) : void
      {
         this.showCodexConfirm("Trash?", function():void {
            startMsBulkAction("discard");
         });
      }

      private function showCodexConfirm(promptText:String, onYes:Function) : void
      {
         if(this.msQueueTimer.running || this.msConfirmCallback != null) return;

         this.msConfirmCallback = onYes;

         this.msToggleBtnTxt.text = promptText;
         this.msToggleBtnBg.graphics.clear();
         this.msToggleBtnBg.graphics.beginFill(0xff9500, 0.9);
         this.msToggleBtnBg.graphics.lineStyle(1.5, 0xffffff, 1);
         this.msToggleBtnBg.graphics.drawRoundRect(0, 0, 70, 22, 4, 4);
         this.msToggleBtnBg.graphics.endFill();

         if(this.msLeftDiscardBtn) {
            (this.msLeftDiscardBtn.getChildAt(1) as TextField).text = "YES";
         }
         if(this.msLeftSellBtn) {
            (this.msLeftSellBtn.getChildAt(1) as TextField).text = "NO";
         }

         this.msLeftDiscardBtn.removeEventListener(MouseEvent.CLICK, this.onLeftDiscardClick);
         this.msLeftSellBtn.removeEventListener(MouseEvent.CLICK, this.onLeftSellClick);

         this.msLeftDiscardBtn.addEventListener(MouseEvent.CLICK, this.onConfirmYes);
         this.msLeftSellBtn.addEventListener(MouseEvent.CLICK, this.onConfirmNo);
      }

      private function onConfirmYes(e:MouseEvent) : void
      {
         e.stopImmediatePropagation();
         var callback:Function = this.msConfirmCallback;
         this.resetCodexButtonsAfterConfirm();
         if(callback != null) {
            callback();
         }
      }

      private function onConfirmNo(e:MouseEvent) : void
      {
         e.stopImmediatePropagation();
         this.resetCodexButtonsAfterConfirm();
      }

      private function resetCodexButtonsAfterConfirm() : void
      {
         this.msConfirmCallback = null;

         this.msToggleBtnBg.graphics.clear();
         this.msToggleBtnBg.graphics.beginFill(0x34c759, 0.85);
         this.msToggleBtnBg.graphics.lineStyle(1.5, 0xffffff, 1);
         this.msToggleBtnBg.graphics.drawRoundRect(0, 0, 70, 22, 4, 4);
         this.msToggleBtnBg.graphics.endFill();
         this.msToggleBtnTxt.textColor = 0xffffff;
         this.updateSelectedCountText();

         if(this.msLeftDiscardBtn) {
            (this.msLeftDiscardBtn.getChildAt(1) as TextField).text = "Trash";
         }
         if(this.msLeftSellBtn) {
            (this.msLeftSellBtn.getChildAt(1) as TextField).text = "Sell";
         }

         this.msLeftDiscardBtn.removeEventListener(MouseEvent.CLICK, this.onConfirmYes);
         this.msLeftSellBtn.removeEventListener(MouseEvent.CLICK, this.onConfirmNo);

         this.msLeftDiscardBtn.addEventListener(MouseEvent.CLICK, this.onLeftDiscardClick);
         this.msLeftSellBtn.addEventListener(MouseEvent.CLICK, this.onLeftSellClick);
      }

      private function onLeftSelectAllClick(e:MouseEvent) : void
      {
         if(this.msConfirmCallback != null) return;
         var containers:Array = this.getListContainers();
         for each(var item:Object in containers)
         {
            var iList:* = item.iList;
            if(iList != null)
            {
               for(var i:int = 0; i < iList.numChildren; i++)
               {
                  var row:* = iList.getChildAt(i);
                  if(row != null && row.fData != null && row.check != null)
                  {
                     var itemData:Object = row.fData;
                     if(itemData.bEquip != 1 && !this.isItemShown(itemData))
                      {
                         this.msSelectedIDs[itemData.ItemID] = itemData;
                         row.check.visible = true;
                      }
                  }
               }
            }
         }
         this.updateSelectedCountText();
      }

      private function onLeftClearClick(e:MouseEvent) : void
      {
         if(this.msConfirmCallback != null) return;
         this.msSelectedIDs = new Dictionary();
         var containers:Array = this.getListContainers();
         for each(var item:Object in containers)
         {
            var iList:* = item.iList;
            if(iList != null)
            {
               for(var i:int = 0; i < iList.numChildren; i++)
               {
                  var row:* = iList.getChildAt(i);
                  if(row != null && row.fData != null && row.check != null)
                  {
                     var itemData:Object = row.fData;
                     row.check.visible = false;
                  }
               }
            }
         }
         this.updateSelectedCountText();
      }

      private function onLeftCharCustomizeClick(e:MouseEvent) : void
      {
         try
         {
            trace("--- INTROSPECTING GAME METHODS ---");
            var xml:XML = flash.utils.describeType(Root.Game);
            for each(var method:XML in xml.method)
            {
               var name:String = method.@name;
               if(name.indexOf("open") >= 0 || name.indexOf("Customize") >= 0 || name.indexOf("Hair") >= 0 || name.indexOf("Shop") >= 0)
               {
                  trace("FOUND METHOD: " + name);
               }
            }
            trace("---------------------------------");
         }
         catch(errXml:Error)
         {
            trace("Error describing type: " + errXml.message);
         }

         try
         {
            if("openHairShop" in Root.Game)
            {
               trace("Calling openHairShop()");
               Root.Game.openHairShop();
            }
            else if("openHairCustomize" in Root.Game)
            {
               trace("Calling openHairCustomize()");
               Root.Game.openHairCustomize();
            }
            else if("openCustomize" in Root.Game)
            {
               trace("Calling openCustomize()");
               Root.Game.openCustomize();
            }
            else if("openHairCustomizeWindow" in Root.Game)
            {
               trace("Calling openHairCustomizeWindow()");
               Root.Game.openHairCustomizeWindow();
            }
            else if("world" in Root.Game && "sendLoadHairShopRequest" in Root.Game.world)
            {
               trace("Calling sendLoadHairShopRequest(1) fallback");
               Root.Game.world.sendLoadHairShopRequest(1);
            }
            else
            {
               trace("No character customization method found in Root.Game");
            }
         }
         catch(err:Error)
         {
            trace("Error opening Character Customizer: " + err.message);
         }
      }

      private function onLeftArmorCustomizeClick(e:MouseEvent) : void
      {
         try
         {
            Root.Game.openArmorCustomize();
         }
         catch(err:Error)
         {
            trace("Error opening Armor Customizer: " + err.message);
         }
      }

      private function initMsQtySlider() : void
      {
         if(this.msQtySlider)
         {
            return;
         }
         
         this.msQtySlider = new Sprite();
         this.msQtySlider.x = 0;
         this.msQtySlider.y = 122;
         
         this.msSelectedQty = 1;
         
         this.msSliderLabel = new TextField();
         this.msSliderLabel.defaultTextFormat = new TextFormat("Arial", 10, 0xffb231, true, null, null, null, null, TextFormatAlign.CENTER);
         this.msSliderLabel.text = "Qty: 1";
         this.msSliderLabel.width = 70;
         this.msSliderLabel.height = 14;
         this.msSliderLabel.selectable = false;
         this.msSliderLabel.mouseEnabled = false;
         this.msQtySlider.addChild(this.msSliderLabel);
         
         this.msSliderTrack = new Shape();
         this.msSliderTrack.graphics.beginFill(0x1a1a24, 1);
         this.msSliderTrack.graphics.lineStyle(1, 0x3e3e4a, 1);
         this.msSliderTrack.graphics.drawRoundRect(5, 14, 60, 4, 2, 2);
         this.msSliderTrack.graphics.endFill();
         this.msQtySlider.addChild(this.msSliderTrack);
         
         this.msSliderThumb = new Sprite();
         this.msSliderThumb.graphics.beginFill(0xffb231, 1);
         this.msSliderThumb.graphics.drawCircle(0, 0, 5);
         this.msSliderThumb.graphics.endFill();
         this.msSliderThumb.x = 5;
         this.msSliderThumb.y = 16;
         this.msSliderThumb.buttonMode = true;
         this.msSliderThumb.useHandCursor = true;
         this.msQtySlider.addChild(this.msSliderThumb);
         
         this.msSliderThumb.addEventListener(MouseEvent.MOUSE_DOWN, this.onSliderThumbDown);
      }

      private function onSliderThumbDown(e:MouseEvent) : void
      {
         this.msSliderThumb.startDrag(false, new flash.geom.Rectangle(5, 16, 60, 0));
         if(this.msToggleBtn.stage)
         {
            this.msToggleBtn.stage.addEventListener(MouseEvent.MOUSE_MOVE, this.onSliderThumbMove);
            this.msToggleBtn.stage.addEventListener(MouseEvent.MOUSE_UP, this.onSliderThumbUp);
         }
      }
      
      private function onSliderThumbMove(e:MouseEvent) : void
      {
         var tx:Number = this.msSliderThumb.x - 5;
         var qty:* = this.getQtyFromThumbX(tx);
         this.msSelectedQty = qty;
         this.msSliderLabel.text = "Qty: " + qty;
      }
      
      private function onSliderThumbUp(e:MouseEvent) : void
      {
         this.msSliderThumb.stopDrag();
         if(this.msToggleBtn.stage)
         {
            this.msToggleBtn.stage.removeEventListener(MouseEvent.MOUSE_MOVE, this.onSliderThumbMove);
            this.msToggleBtn.stage.removeEventListener(MouseEvent.MOUSE_UP, this.onSliderThumbUp);
         }
         
         var tx:Number = this.msSliderThumb.x - 5;
         var qty:* = this.getQtyFromThumbX(tx);
         this.msSelectedQty = qty;
         this.msSliderLabel.text = "Qty: " + qty;
      }

      private function getQtyFromThumbX(tx:Number) : *
      {
         if(tx >= 57)
         {
            return "ALL";
         }
         if(tx <= 1)
         {
            return 1;
         }
         
         var pct:Number = tx / 57;
         if(pct < 0.3)
         {
            return Math.round(1 + (pct / 0.3) * 9);
         }
         else if(pct < 0.7)
         {
            return Math.round(10 + ((pct - 0.3) / 0.4) * 90);
         }
         else
         {
            return Math.round(100 + ((pct - 0.7) / 0.3) * 900);
         }
      }

      private function onNativeRowClick(e:MouseEvent) : void
      {
         if(!this.msModeActive || this.msConfirmCallback != null)
         {
            return;
         }

         // Let favorite button clicks bypass multi-select capture
         var targetObj:DisplayObject = e.target as DisplayObject;
         while(targetObj != null && targetObj != e.currentTarget)
         {
            if(targetObj.name == "msFavBtn")
            {
               return;
            }
            targetObj = targetObj.parent;
         }
         
         e.stopImmediatePropagation();
         e.stopPropagation();
         
         if(e.type != MouseEvent.MOUSE_DOWN)
         {
            return;
         }
         
         var ancestor:DisplayObject = e.target as DisplayObject;
         var clickedRow:* = null;
         while(ancestor != null && ancestor != e.currentTarget)
         {
            if("fData" in ancestor && ancestor["fData"] != null)
            {
               clickedRow = ancestor;
               break;
            }
            ancestor = ancestor.parent;
         }
         
         if(clickedRow == null)
         {
            return;
         }
         
         var item:Object = clickedRow.fData;
         
         if(item.bEquip == 1 || this.isItemShown(item))
          {
             return;
          }
         
         var itemId:int = int(item.ItemID);
         if(this.msSelectedIDs[itemId])
         {
            delete this.msSelectedIDs[itemId];
            if(clickedRow.check != null)
            {
               clickedRow.check.visible = false;
            }
         }
         else
         {
            this.msSelectedIDs[itemId] = item;
            if(clickedRow.check != null)
            {
               clickedRow.check.visible = true;
            }
         }
         
         this.updateSelectedCountText();
      }

      private function startMsBulkAction(type:String) : void
      {
         if(this.msQueueTimer.running)
         {
            if(this.msToggleBtnTxt) this.msToggleBtnTxt.text = "Busy...";
            return;
         }
         
         this.msActionQueue = [];
         this.msActionType = type;
         
         for each(var item:Object in this.msSelectedIDs)
         {
            if(item != null)
            {
               this.msActionQueue.push(item);
            }
         }
         
         if(this.msActionQueue.length == 0)
         {
            if(this.msToggleBtnTxt) this.msToggleBtnTxt.text = "Empty";
            return;
         }
         
         if(this.msToggleBtnTxt) this.msToggleBtnTxt.text = "Proc: " + this.msActionQueue.length;
         this.msSelectedIDs = new Dictionary();
         this.msQueueTimer.start();
      }
      
      private function processNextMsQueueItem(e:TimerEvent) : void
      {
         if(this.msActionQueue.length == 0)
         {
            this.msQueueTimer.stop();
            if(this.msToggleBtnTxt) this.msToggleBtnTxt.text = "Done!";
            
            var resetTimer:Timer = new Timer(1500, 1);
            resetTimer.addEventListener(TimerEvent.TIMER_COMPLETE, function(evt:Event):void {
               if(!msModeActive && msToggleBtnTxt) msToggleBtnTxt.text = "Codex";
               else updateSelectedCountText();
            });
            resetTimer.start();
            return;
         }
         
         var item:Object = this.msActionQueue.shift();
         if(this.msToggleBtnTxt) this.msToggleBtnTxt.text = "Run: " + this.msActionQueue.length;
         
         try
         {
            if(this.msActionType == "transfer")
            {
               var inInventory:Boolean = false;
               var invItems:Array = Root.Game.world.myAvatar.items;
               for each(var invItem:Object in invItems)
               {
                  if(invItem.ItemID == item.ItemID)
                  {
                     inInventory = true;
                     break;
                  }
               }
               
               if(inInventory)
               {
                  Root.Game.world.sendBankFromInvRequest(item);
               }
               else
               {
                  Root.Game.world.sendBankToInvRequest(item);
               }
            }
            else if(this.msActionType == "sell")
            {
               var qtySell:int = item.iQty;
               if(this.msSelectedQty != "ALL")
               {
                  qtySell = Math.min(item.iQty, this.msSelectedQty);
               }
               Root.Game.sfc.sendXtMessage("zm", "sellItem", [item.ItemID, qtySell, item.CharItemID], "str", Root.Game.world.curRoom);
            }
            else if(this.msActionType == "discard")
            {
               var qtyDiscard:int = item.iQty;
               if(this.msSelectedQty != "ALL")
               {
                  qtyDiscard = Math.min(item.iQty, this.msSelectedQty);
               }
               Root.Game.sfc.sendXtMessage("zm", "removeItem", [item.ItemID, item.CharItemID, qtyDiscard], "str", Root.Game.world.curRoom);
            }
         }
         catch(err:Error)
         {
            trace("Error processing queue item " + item.sName + ": " + err.message);
         }
      }

      private function setupFavoriteButton(row:*, itemData:Object) : void
      {
         var favBtn:Sprite = row.getChildByName("msFavBtn") as Sprite;
         var isFav:Boolean = this.isItemFavorited(itemData.ItemID);
         
         if(!this.msModeActive)
         {
            if(favBtn != null)
            {
               row.removeChild(favBtn);
            }
            return;
         }
         
         if(favBtn == null)
         {
            favBtn = new Sprite();
            favBtn.name = "msFavBtn";
            favBtn.buttonMode = true;
            favBtn.useHandCursor = true;
            favBtn.mouseChildren = false; // ensure click hits the Sprite container directly
            favBtn.cacheAsBitmap = true;
            
            // Draw a transparent rectangle over the 20x18 area to act as a hit box
            favBtn.graphics.clear();
            favBtn.graphics.beginFill(0x000000, 0);
            favBtn.graphics.drawRect(0, 0, 20, 18);
            favBtn.graphics.endFill();
            
            var starText:TextField = new TextField();
            starText.name = "starText";
            starText.width = 20;
            starText.height = 18;
            starText.selectable = false;
            starText.mouseEnabled = false;
            favBtn.addChild(starText);
            
            row.addChild(favBtn);
            
            // Mouse event blockers to prevent triggering row click selection
            var blockEvent:Function = function(e:MouseEvent):void {
               e.stopImmediatePropagation();
               e.stopPropagation();
            };
            favBtn.addEventListener(MouseEvent.MOUSE_DOWN, blockEvent);
            favBtn.addEventListener(MouseEvent.MOUSE_UP, blockEvent);
            
            // Toggle favorite on click
            var self:Externalizer = this;
            favBtn.addEventListener(MouseEvent.CLICK, function(e:MouseEvent):void {
               e.stopImmediatePropagation();
               e.stopPropagation();
               self.toggleFavorite(itemData);
            });
         }
         
         // Dynamically position star to the right side of the row
         favBtn.x = row.width > 100 ? (row.width - 25) : 160;
         favBtn.y = (row.height - 18) / 2;
         
         // Update the star character and color
         var tf:TextField = favBtn.getChildByName("starText") as TextField;
         if(tf != null)
         {
            var fmt:TextFormat = new TextFormat("Arial", 12, isFav ? 0xffb231 : 0x666677, true, null, null, null, null, TextFormatAlign.CENTER);
            tf.defaultTextFormat = fmt;
            tf.text = isFav ? "★" : "☆";
         }
      }

      private function getFavoritesCache() : Object
      {
         var currentUser:String = Root.Username ? Root.Username.toLowerCase() : "";
         if (this.msFavoritesCache == null || this.msLastLoadedUser != currentUser)
         {
            this.msFavoritesCache = {};
            this.msLastLoadedUser = currentUser;
            try
            {
               var soName:String = currentUser ? ("GrimoireFavorites_" + currentUser) : "GrimoireFavorites";
               var shared:SharedObject = SharedObject.getLocal(soName);
               if (shared.data.favorites != null)
               {
                  for (var key:* in shared.data.favorites)
                  {
                     this.msFavoritesCache[key] = shared.data.favorites[key];
                  }
               }
            }
            catch(e:Error)
            {
               trace("Error loading favorites cache: " + e.message);
            }
         }
         return this.msFavoritesCache;
      }

      private function toggleFavorite(item:Object) : void
      {
         if (item == null) return;
         var itemId:int = int(item.ItemID);
         
         var cache:Object = this.getFavoritesCache();
         var key:String = String(itemId);
         if (cache[key] != null)
         {
            delete cache[key];
         }
         else
         {
            cache[key] = true;
         }
         
         try
         {
            var currentUser:String = Root.Username ? Root.Username.toLowerCase() : "";
            var soName:String = currentUser ? ("GrimoireFavorites_" + currentUser) : "GrimoireFavorites";
            var shared:SharedObject = SharedObject.getLocal(soName);
            shared.data.favorites = cache;
            shared.flush();
         }
         catch(e:Error)
         {
            trace("Error saving favorites: " + e.message);
         }
         
         // Sort all arrays
         this.sortAllLists();
         
         // Refresh active LPF lists
         this.refreshActiveLists();
      }

      private function isItemFavorited(itemId:int) : Boolean
      {
         var cache:Object = this.getFavoritesCache();
         return cache[String(itemId)] != null;
      }

      private function sortAllLists() : void
      {
         try
         {
            if (Root.Game != null && Root.Game.world != null && Root.Game.world.myAvatar != null)
            {
               var items:Array = Root.Game.world.myAvatar.items;
               if (items != null)
               {
                  items.sort(compareItems);
               }
               
               if (Root.Game.world.bankinfo != null && Root.Game.world.bankinfo.items != null)
               {
                  var bankItems:Array = Root.Game.world.bankinfo.items;
                  bankItems.sort(compareItems);
               }
            }
         }
         catch(e:Error)
         {
            trace("Error sorting lists: " + e.message);
         }
      }
      
      private function refreshActiveLists() : void
      {
         try
         {
            var containers:Array = this.getListContainers();
            
            // 1. Sort all potential arrays inside the LPF frame and list objects
            for each(var item:Object in containers)
            {
               var iList:* = item.iList;
               if (iList != null)
               {
                  var frame:* = iList.parent;
                  if (frame != null)
                  {
                     // Sort frame.fData if it's an Array, or search inside it
                     if (frame.fData is Array)
                     {
                        (frame.fData as Array).sort(compareItems);
                     }
                     else if (frame.fData != null)
                     {
                        for (var prop:String in frame.fData)
                        {
                           if (frame.fData[prop] is Array)
                           {
                              (frame.fData[prop] as Array).sort(compareItems);
                           }
                        }
                     }
                     
                     // Sort iList.fData if it exists
                     if ("fData" in iList)
                     {
                        if (iList.fData is Array)
                        {
                           (iList.fData as Array).sort(compareItems);
                        }
                        else if (iList.fData != null)
                        {
                           for (var prop2:String in iList.fData)
                           {
                              if (iList.fData[prop2] is Array)
                              {
                                 (iList.fData[prop2] as Array).sort(compareItems);
                              }
                           }
                        }
                     }
                  }
               }
            }
            
            // 2. Trigger redraws on mcInventory / mcBank, frames, and iLists
            if (Root.Game && Root.Game.ui && Root.Game.ui.mcPopup)
            {
               var mcInv:* = Root.Game.ui.mcPopup.getChildByName("mcInventory") || Root.Game.ui.mcPopup.getChildByName("mcBank");
               if (mcInv != null)
               {
                  if ("draw" in mcInv) mcInv.draw();
                  if ("update" in mcInv)
                  {
                     try { mcInv.update(); } catch(e:Error) {}
                  }
               }
            }
            
            for each(var item2:Object in containers)
            {
               var iList2:* = item2.iList;
               if (iList2 != null)
               {
                  var frame2:* = iList2.parent;
                  if (frame2 != null)
                  {
                     if ("draw" in frame2) frame2.draw();
                     if ("update" in frame2)
                     {
                        try { frame2.update(); } catch(e:Error) {}
                     }
                  }
                  
                  if ("draw" in iList2) iList2.draw();
                  if ("update" in iList2)
                  {
                     try { iList2.update(); } catch(e:Error) {}
                  }
               }
            }

            // 3. Manually override the visual positioning of rows in iList
            for each(var item3:Object in containers)
            {
               var iList3:* = item3.iList;
               if (iList3 != null)
               {
                  var rows:Array = [];
                  var yCoords:Array = [];
                  
                  for (var k:int = 0; k < iList3.numChildren; k++)
                  {
                     var row:* = iList3.getChildAt(k);
                     if (row != null && row.fData != null)
                     {
                        rows.push(row);
                        yCoords.push(row.y);
                     }
                  }
                  
                  if (rows.length > 0)
                  {
                     yCoords.sort(Array.NUMERIC);
                     
                     rows.sort(function(rowA:*, rowB:*):int {
                        return compareItems(rowA.fData, rowB.fData);
                     });
                     
                     for (var m:int = 0; m < rows.length; m++)
                     {
                        var r:* = rows[m];
                        r.y = yCoords[m];
                        iList3.setChildIndex(r, m);
                     }
                      
                      var sortedChildren:Array = [];
                      for (var n:int = 0; n < iList3.numChildren; n++)
                      {
                         sortedChildren.push(iList3.getChildAt(n));
                      }
                      this.lastSortedChildren[iList3] = sortedChildren;
                  }
               }
            }
         }
         catch(e:Error)
         {
            trace("Error refreshing active lists: " + e.message);
         }
      }

      private function onLeftRefreshClick(e:MouseEvent) : void
      {
         if (this.msConfirmCallback != null) return;
         this.sortAllLists();
         this.refreshActiveLists();
      }

      private function onLeftLowQualityClick(e:MouseEvent) : void
      {
         if (Root.Game && Root.Game.stage)
         {
            try
            {
               var isLow:Boolean = Root.Game.stage.quality == "low";
               if (isLow)
               {
                  Root.Game.stage.quality = "high";
                  if (this.msLeftLowQualityBtn != null)
                  {
                     var txtHigh:TextField = this.msLeftLowQualityBtn.getChildAt(1) as TextField;
                     if (txtHigh != null) txtHigh.text = "U-Low Q";
                     
                     var bgHigh:Shape = this.msLeftLowQualityBtn.getChildAt(0) as Shape;
                     if (bgHigh != null)
                     {
                        bgHigh.graphics.clear();
                        bgHigh.graphics.beginFill(0xff9500, 0.85);
                        bgHigh.graphics.lineStyle(1, 0xffffff, 0.3);
                        bgHigh.graphics.drawRoundRect(0, 0, 70, 18, 4, 4);
                        bgHigh.graphics.endFill();
                     }
                  }
                  if (Root.Game.chatF)
                  {
                     Root.Game.chatF.pushMsg("server", "Stage quality set to HIGH.", "SERVER", "", 0);
                  }
               }
               else
               {
                  Root.Game.stage.quality = "low";
                  if (this.msLeftLowQualityBtn != null)
                  {
                     var txtLow:TextField = this.msLeftLowQualityBtn.getChildAt(1) as TextField;
                     if (txtLow != null) txtLow.text = "High Q";
                     
                     var bgLow:Shape = this.msLeftLowQualityBtn.getChildAt(0) as Shape;
                     if (bgLow != null)
                     {
                        bgLow.graphics.clear();
                        bgLow.graphics.beginFill(0x34c759, 0.85);
                        bgLow.graphics.lineStyle(1, 0xffffff, 0.3);
                        bgLow.graphics.drawRoundRect(0, 0, 70, 18, 4, 4);
                        bgLow.graphics.endFill();
                     }
                  }
                  if (Root.Game.chatF)
                  {
                     Root.Game.chatF.pushMsg("server", "Stage quality set to LOW (Ultra Smooth FPS).", "SERVER", "", 0);
                  }
               }
            }
            catch(err:Error)
            {
               trace("Error toggling quality: " + err.message);
            }
         }
      }



      private function getItemTypePriority(item:Object) : int
      {
         if (item == null) return 99;
         
         var ses:String = item.sES != null ? String(item.sES).toLowerCase() : "";
         var stype:String = item.sType != null ? String(item.sType).toLowerCase() : "";
         
         // 1. Check by sES
         if (ses == "weapon") return 1;
         if (ses == "ar" || ses == "co") return 2;
         if (ses == "he") return 3;
         if (ses == "ba") return 4;
         if (ses == "pe") return 5;
         if (ses == "am") return 6;
         if (ses == "it") return 7;
         if (ses == "po") return 8;
         
         // 2. Fallback check by sType
         if (stype == "sword" || stype == "axe" || stype == "dagger" || stype == "staff" || 
             stype == "polearm" || stype == "bow" || stype == "gun" || stype == "gauntlet" || 
             stype == "wand" || stype == "mace") return 1;
         if (stype == "armor" || stype == "class") return 2;
         if (stype == "helm") return 3;
         if (stype == "cape") return 4;
         if (stype == "pet") return 5;
         if (stype == "amulet") return 6;
         if (stype == "item" || stype == "resource" || stype == "quest item") return 7;
         if (stype == "potion" || stype == "scroll") return 8;
         
         return 9; // Fallback
      }

      private function compareItems(itemA:Object, itemB:Object) : int
      {
         if (itemA == null && itemB == null) return 0;
         if (itemA == null) return 1;
         if (itemB == null) return -1;
         
         // 1. First priority: Equipped status (Equipped items go to the absolute top of the entire list)
         var equipA:Boolean = (itemA.bEquip == 1);
         var equipB:Boolean = (itemB.bEquip == 1);
         if (equipA && !equipB) return -1;
         if (!equipA && equipB) return 1;
         
         // 2. Second priority: Shown status (Visually worn/shown items go directly below equipped items)
         var showA:Boolean = this.isItemShown(itemA);
         var showB:Boolean = this.isItemShown(itemB);
         if (showA && !showB) return -1;
         if (!showA && showB) return 1;
         
         // 3. Third priority: Favorite status (Starred items go below equipped/shown items)
         var favA:Boolean = this.isItemFavorited(itemA.ItemID);
         var favB:Boolean = this.isItemFavorited(itemB.ItemID);
         if (favA && !favB) return -1;
         if (!favA && favB) return 1;
         
         // 4. Fourth priority: Item Type/Slot priority (Weapons, Armors, Helms...)
         var typePriorityA:int = this.getItemTypePriority(itemA);
         var typePriorityB:int = this.getItemTypePriority(itemB);
         if (typePriorityA < typePriorityB) return -1;
         if (typePriorityA > typePriorityB) return 1;
         
         // 5. Fifth priority: Specific Subtype alphabetically (Sword, Mace, Dagger, Staff, Class, Armor...)
         var sTypeA:String = itemA.sType != null ? String(itemA.sType).toLowerCase() : "";
         var sTypeB:String = itemB.sType != null ? String(itemB.sType).toLowerCase() : "";
         if (sTypeA == "class" && sTypeB == "armor") return -1;
         if (sTypeA == "armor" && sTypeB == "class") return 1;
         if (sTypeA < sTypeB) return -1;
         if (sTypeA > sTypeB) return 1;
         
         // 6. Sixth priority: Name alphabetically
         var nameA:String = String(itemA.sName).toLowerCase();
         var nameB:String = String(itemB.sName).toLowerCase();
         if (nameA < nameB) return -1;
         if (nameA > nameB) return 1;
         
         return 0;
      }
   }
}