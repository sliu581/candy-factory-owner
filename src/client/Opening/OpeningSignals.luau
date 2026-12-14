--!strict
-- Hook events for design (camera, music, animation, transitions). They fire on the client only
-- after the server has confirmed the change. Presentation code connects here and never touches
-- profile handling.
--
--   local OpeningSignals = require(<StarterPlayerScripts>.Client.Opening.OpeningSignals)
--   OpeningSignals.TitleShown:Connect(function(isNewPlayer) ... end)
--
--   LoadingStarted()            loading screen shown (first load or after Retry)
--   LoadFailed()                failed-load screen shown
--   TitleShown(isNewPlayer)     title shown with New Game (true) or Continue (false)
--   TitleChoiceMade(choice)     server accepted "newGame" or "continue"
--   HandoffReached(choice)      handoff point reached; VS-04 continues from here

export type Connection = { Disconnect: (self: Connection) -> () }
export type Signal = {
	Connect: (self: Signal, handler: (...any) -> ()) -> Connection,
	Fire: (self: Signal, ...any) -> (),
}

local function newSignal(name: string): Signal
	local handlers: { [number]: (...any) -> () } = {}
	local nextId = 0
	local signal = {}

	function signal.Connect(_self: Signal, handler: (...any) -> ()): Connection
		nextId += 1
		local id = nextId
		handlers[id] = handler
		return {
			Disconnect = function(_: Connection)
				handlers[id] = nil
			end,
		}
	end

	function signal.Fire(_self: Signal, ...: any)
		for _, handler in handlers do
			-- A broken presentation hook must never block the opening.
			task.spawn(function(...)
				local ok, err = pcall(handler, ...)
				if not ok then
					warn(`[OpeningSignals] {name} handler failed: {err}`)
				end
			end, ...)
		end
	end

	return (signal :: any) :: Signal
end

local OpeningSignals = {
	LoadingStarted = newSignal("LoadingStarted"),
	LoadFailed = newSignal("LoadFailed"),
	TitleShown = newSignal("TitleShown"),
	TitleChoiceMade = newSignal("TitleChoiceMade"),
	HandoffReached = newSignal("HandoffReached"),
}

return OpeningSignals
