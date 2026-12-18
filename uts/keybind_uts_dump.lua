if not inGame() then
	printStrings = not printStrings

	if printStrings then
		if file.DirectoryExists("stringdump/") then
			local menu = QuickMenu:new("UTS Toggle", "String dumping: on", {
				[1] = {
					text = "Close",
					is_cancel_button = true
				}
			});
			menu:show();
		else
			missingDir = true
			printStrings = false
			local menu = QuickMenu:new("No stringdump directory", "You have enabled string dumping, but haven't made a stringdump/ directory in the root directory of your Payday 2 Install.\n"..
									"BLT mods can't create directories, so you'll need to create one if you'd like to have localization strings echoed out.", {
					[1] = {
						text = "Close",
						is_cancel_button = true
					}
				});
			NotificationsManager:AddNotification("no_stringdump_dir", "No stringdump directory exists", "You have enabled string dumping but no directory created", 1000, function()
				menu:show();
				NotificationsManager:RemoveNotification("no_stringdump_dir");
			end);
		end
	else
		local menu = QuickMenu:new("UTS Toggle", "String dumping: off", {
			[1] = {
				text = "Close",
				is_cancel_button = true
			}
		});
		menu:show();
	end
end

if inGame() and isPlaying() and not inChat() and not missingDir then
	printStrings = not printStrings

	if printStrings then
		managers.hud:show_hint({text = "String dumping: on"})
	else
		managers.hud:show_hint({text = "String dumping: off"})
	end
end

