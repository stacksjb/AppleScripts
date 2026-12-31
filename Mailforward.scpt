on run argv
	set msgSender to (system attribute "msg_sender")
	set msgRecipient to (system attribute "msg_recipient")
	
	if msgSender is "" or msgRecipient is "" then error "Set msg_sender and msg_recipient in the Alfred workflow configuration."
	
	tell application "Mail"
		set theMessages to the selection
		repeat with currentMessage in theMessages
			set fwdMessage to forward currentMessage with opening window
			tell fwdMessage
				set sender to msgSender
				make new to recipient at end of to recipients with properties {address:msgRecipient}
				send
			end tell
			delete currentMessage
		end repeat
		activate
	end tell
end run
