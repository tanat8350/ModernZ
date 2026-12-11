local M = {}

local ctx = {}

function M.pass(elements, state, lo, add_layout, chapter_skip_buttons, refX, refY, offset, user_opts, osc_styles)
	ctx.elements = elements
	ctx.state = state
	ctx.lo = lo
	ctx.add_layout = add_layout
	ctx.chapter_skip_buttons = chapter_skip_buttons
	ctx.refX = refX
	ctx.refY = refY
	ctx.offset = offset
	ctx.user_opts = user_opts
	ctx.osc_styles = osc_styles
end

function M.move_playlist_button()
	ctx.elements["playlist"].visible = ctx.state.playlist_count > 1
	ctx.lo = ctx.add_layout("playlist")
	ctx.lo.geometry = {
		x = ctx.refX
			+ (60 + (ctx.chapter_skip_buttons and 60 or 0) + (ctx.elements["fullscreen"].visible and 45 or ctx.elements["playlist_next"].visible and 60 or 0))
			+ ctx.offset,
		y = ctx.refY - (ctx.user_opts.osc_height / 2),
		an = 5,
		w = 30,
		h = 24,
	}
	ctx.lo.style = ctx.osc_styles.control_2
end

function M.move_speed_button()
	ctx.elements["speed"].visible = true
	ctx.lo = ctx.add_layout("speed")
	ctx.lo.geometry = {
		x = ctx.refX
			- (60 + (ctx.chapter_skip_buttons and 60 or 0) + ((ctx.elements["audio_track"].visible and ctx.elements["playlist_prev"].visible) and 45 or ctx.elements["playlist_prev"].visible == true and 60 or 0))
			- ctx.offset,
		y = ctx.refY - (ctx.user_opts.osc_height / 2),
		an = 5,
		w = 30,
		h = 24,
	}
	ctx.lo.style = ctx.osc_styles.speed
end

return M
