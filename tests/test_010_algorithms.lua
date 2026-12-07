#!/usr/bin/lua
require('busted.runner')()
require("os")
require("dcsext")

local graph = dcsext.containers.graph
local search_astar = dcsext.algorithms.search_astar

describe("algorithms", function()
	test("A* search", function()
		local G = graph.Graph()
		local a = graph.Node()
		a.name = "A"
		local b = graph.Node()
		b.name = "B"
		local c = graph.Node()
		c.name = "C"
		local d = graph.Node()
		d.name = "D"
		local e = graph.Node()
		e.name = "E"

		-- The test graph:
		--
		--             B <-- 1 -- E
		--  A <-- 4 -- B <- 2 -+
		--  |                  |
		--  +-- 3 --> C -------+
		--
		-- D is not in the graph

		assert(G:add_node(a) == graph.errno.ENONE)
		assert(G:add_node(b) == graph.errno.ENONE)
		assert(G:add_node(c) == graph.errno.ENONE)
		assert(G:add_node(c) == graph.errno.ENODEEXTS)
		assert(G:add_node(e) == graph.errno.ENONE)
		assert(G:add_edge(b,a,graph.Edge(4)) == graph.errno.ENONE)
		assert(G:add_edge(a,c,graph.Edge(3)) == graph.errno.ENONE)
		assert(G:add_edge(c,b,graph.Edge(2)) == graph.errno.ENONE)
		assert(G:add_edge(d,c,graph.Edge(2)) == graph.errno.ENODE)
		assert(G:add_edge(e,b,graph.Edge(1)) == graph.errno.ENONE)

		local path, cost = search_astar(G, b, c,
					function() return 1; end)
		assert.is.equal(cost, 7)
		local vpath = { "B", "A", "C" }
		local i = 1
		for _, v in path:iterate() do
			assert(vpath[i] == v.name)
			i = i + 1
		end

		path, cost = search_astar(G, d, c,
				function() return 1; end)
		assert.is_true(path:empty())
		assert.is.equal(cost, nil)
	end)

	test("A* lazy deletion expansion count", function()
		-- Improvement graph: X is first reached by an expensive short
		-- path (S->X, 10) and then improved by a cheap long path
		-- (S->Y->X, 2) before X pops. Without lazy deletion X expands
		-- twice; with it, only the cheaper entry expands.
		local G = graph.Graph()
		local s = graph.Node(); s.name = "S"
		local x = graph.Node(); x.name = "X"
		local y = graph.Node(); y.name = "Y"
		local goal = graph.Node(); goal.name = "G"
		assert(G:add_node(s) == graph.errno.ENONE)
		assert(G:add_node(x) == graph.errno.ENONE)
		assert(G:add_node(y) == graph.errno.ENONE)
		assert(G:add_node(goal) == graph.errno.ENONE)
		assert(G:add_edge(s, x, graph.Edge(10)) == graph.errno.ENONE)
		assert(G:add_edge(s, y, graph.Edge(1)) == graph.errno.ENONE)
		assert(G:add_edge(y, x, graph.Edge(1)) == graph.errno.ENONE)
		assert(G:add_edge(x, goal, graph.Edge(10)) == graph.errno.ENONE)

		local expansions = 0
		local orig = G.neighbors
		G.neighbors = function(self, node)
			if node == x then
				expansions = expansions + 1
			end
			return orig(self, node)
		end

		local path, cost = search_astar(G, s, goal,
					function() return 0; end)
		assert.is_false(path:empty())
		assert.is.equal(cost, 12)
		assert.is.equal(expansions, 1)
	end)

	test("A* lazy deletion optimality on improvement graph", function()
		local G = graph.Graph()
		local s = graph.Node(); s.name = "S"
		local x = graph.Node(); x.name = "X"
		local y = graph.Node(); y.name = "Y"
		local goal = graph.Node(); goal.name = "G"
		assert(G:add_node(s) == graph.errno.ENONE)
		assert(G:add_node(x) == graph.errno.ENONE)
		assert(G:add_node(y) == graph.errno.ENONE)
		assert(G:add_node(goal) == graph.errno.ENONE)
		assert(G:add_edge(s, x, graph.Edge(10)) == graph.errno.ENONE)
		assert(G:add_edge(s, y, graph.Edge(1)) == graph.errno.ENONE)
		assert(G:add_edge(y, x, graph.Edge(1)) == graph.errno.ENONE)
		assert(G:add_edge(x, goal, graph.Edge(10)) == graph.errno.ENONE)

		local path, cost = search_astar(G, s, goal,
					function() return 0; end)
		assert.is.equal(cost, 12)
		local vpath = { "S", "Y", "X", "G" }
		local i = 1
		for _, v in path:iterate() do
			assert(vpath[i] == v.name)
			i = i + 1
		end
		assert.is.equal(i - 1, #vpath)
	end)

	test("A* lazy deletion goal entry ordering", function()
		-- Goal node receives an improving push; the first goal pop must
		-- end the search with the cheapest goal cost.
		local G = graph.Graph()
		local s = graph.Node(); s.name = "S"
		local y = graph.Node(); y.name = "Y"
		local goal = graph.Node(); goal.name = "G"
		assert(G:add_node(s) == graph.errno.ENONE)
		assert(G:add_node(y) == graph.errno.ENONE)
		assert(G:add_node(goal) == graph.errno.ENONE)
		assert(G:add_edge(s, goal, graph.Edge(10)) == graph.errno.ENONE)
		assert(G:add_edge(s, y, graph.Edge(1)) == graph.errno.ENONE)
		assert(G:add_edge(y, goal, graph.Edge(1)) == graph.errno.ENONE)

		local path, cost = search_astar(G, s, goal,
					function() return 0; end)
		assert.is.equal(cost, 2)
		local vpath = { "S", "Y", "G" }
		local i = 1
		for _, v in path:iterate() do
			assert(vpath[i] == v.name)
			i = i + 1
		end
		assert.is.equal(i - 1, #vpath)
	end)
end)
