return function(count: number, threads: number, work: (number) -> ())
	local running = math.min(threads, count)
	if running == 0 then return end

	local waiting = coroutine.running()
	local nextNumber, problem = 1, nil

	for _ = 1, running do
		task.defer(function()
			while nextNumber <= count and problem == nil do
				local number = nextNumber
				nextNumber += 1

				local ok, err = pcall(work, number)
				if not ok then problem = problem or err end
			end

			running -= 1
			if running == 0 then task.spawn(waiting) end
		end)
	end

	coroutine.yield()
	if problem ~= nil then error(problem, 0) end
end
