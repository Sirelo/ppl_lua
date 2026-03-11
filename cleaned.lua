K)2K)K)K)>K)
K)?K)>K)0K):K)K)>K)
z4z8z?z
K)	K)
K):K)6K):K)2K)
K);K)7K)
K):K)K)>K)
I)'I)I)
K):K)
K)K)K)>K)
K)7K)8K)7K)
K);K)7K)
K)?K)>K)
I(8L1L<I+=I+I+%I+
K)?K)>K)
K)K)7K)6K):K)0K)	K)
C6*B+M3O?L#'B)N N
K)1K):K)0K)	K)
K)>K)3K)7K)
K)>K)8K)	K)0K):K)
C3E&OO,O+M+B7B
K)2K)K)K)>K)
K):K)
O%(O
K)9K)2K)K)K)>K)
K)?K):K)
K)9K)2K)K)K)>K)
z?z8z,z
K)>K)3K)7K)
I+&OO I+
K)>K)<K)>K)
K)7K)8K)7K)
M
I+;I(8O#L1I+=I+I+%I+
K)?K)>K)
I+&I+.I+	I+I+.I+
K):K)
K)>K)4K)7K)
O%(O
K)1K):K)0K)	K)
K)	K)6K)?K)>K)0K)
L
K)?K)>K)
K);K)7K)
K)1K):K)<K):K)
K)7K)8K)7K)
local letters = {1236,24,234,135,1345,12,15,13456,145,1245,125,2345}
local pos = {{-1,2},{-1,0},{-1,-2},{1,2},{1,0},{1,-2}}
function create_mesh(n)
local m = mh.new_mesh()
local a = math.tau/8
local color = 0xffffff0c
while n ~= 0 do
local v = n % 10
local p = {pos[v][1]*4, pos[v][2]*4, 0}
mh.add_horizontal_regular_polygon_to_mesh(m, p, 3, 6, color, a)
n = n // 10
p[2] = p[2] + 50
p[1] = p[1] + 8 * 50
mh.add_horizontal_regular_polygon_to_mesh(m, p, 3, 6, color, a)
p[1] = p[1] - 20 * 40
mh.add_horizontal_regular_polygon_to_mesh(m, p, 3, 6, color, a)
end
return m
end
meshes = {}
for m=1,#letters do
table.insert(meshes, create_mesh(letters[m]))
end
local a=0xff0000ff
local b=0xffffffff
local c=0xffff00f0
local d=0x902000ff
local e=0x20ff10ff
local f=0xff000032
meshes = {
vertexes={{-33,4},{-15,-14},{-2,59},{18,79},{-33,-4},{-15,-22},{26,79},{9,62},{-33,12},{-15,-6},{52,49},{35,32},{-32,51},{-16,35},{48,61},{34,47},{-34,45},{-16,27},{50,55},{34,39},{-30,57},{-15,42},{31,76},{15,60},{-33,-79},{-34,44},{-27,67},{-7,79},{29,79},{45,67},{53,49},{53,24},{43,18},{36,24},{33,50},{25,57},{-16,40},{-14,-73},{-15,-54},{-33,-36},{-18,-88},{-29,-88},{-15,-70},{-33,-52},{10,62},{-9,57},{-15,-62},{-33,-44}},
segments={{24,25,26,27,28,29,30,31,32,33,34,35,44,45,36,37,40,41,24},{19,18},{15,14},{10,11},{12,13},{16,17},{21,20},{0,1},{4,5},{9,8},{47,46},{43,42},{38,39},{7,6},{23,22},{3,2}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,a,a,b,b,a,a,b,b,a,a}
vertexes={{-3,88},{-7,92},{-3,93},{0,98},{3,93},{8,92},{4,88},{5,83},{0,86},{-5,83},{9,-56},{9,-79},{-9,-79},{-9,-56},{4,55},{25,26},{8,29},{35,-2},{15,0},{43,-29},{20,-27},{51,-61},{15,54},{0,79},{0,-54},{-4,55},{-25,26},{-8,29},{-35,-2},{-15,0},{-43,-29},{-20,-27},{-51,-61},{-15,54},{10,-35},{15,-35},{18,-40},{16,-45},{10,-45},{7,-40},{-17,-9},{-14,-14},{-8,-14},{-5,-9},{-8,-4},{-14,-4},{-2,16},{0,12},{5,12},{7,16},{5,20},{0,20}},
segments={{33,23,22,14,15,16,17,18,19,20,21,24,32,31,30,29,28,27,26,25,33},{13,12,11,10},{9,8,7,6,5,4,3,2,1,0,9},{45,40,41,42,43,44,45},{51,46,47,48,49,50,51},{34,39,38,37,36,35,34}},
colors={c,c,c,c,c,c,c,c,c,c,d,d,d,d,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,e,b,b,b,b,b,b,a,a,a,a,a,a,c,c,c,c,c,c}
vertexes={{29,15},{40,8},{46,12},{47,17},{-31,4},{33,32},{39,26},{42,15},{14,24},{24,22},{34,15},{1,13},{16,13},{32,6},{55,2},{54,-2},{56,-5},{60,-7},{64,-4},{68,-2},{65,5},{60,6},{57,4},{58,5},{55,9},{-12,7},{8,3},{33,5},{33,-5},{64,5},{63,16},{56,39},{40,53},{15,58},{-12,57},{-36,46},{-53,19},{-57,-5},{28,-19},{35,-16},{38,-12},{35,-7},{29,-6},{-56,-6},{-61,-7},{-64,-12},{-62,-16},{-58,-18}},
segments={{47,46,45,44,43,42,41,40,39,38,47},{29,30,31,32,33,34,35,36,37},{23,24,3,2,1,0,27,28},{22,21,20,19,18,17,16,15,14,22},{11,12,13},{8,9,10},{7,6},{6,5},{26,25,4}},
colors={a,a,a,a,f,f,f,f,f,f,f,f,f,f,b,b,b,b,b,b,b,b,b,a,a,f,f,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b}
vertexes={{13,41},{67,-26},{13,-26},{13,1},{67,1},{-13,-66},{-13,-26},{14,62},{67,2},{-67,1},{-67,-26},{-13,1},{13,-66},{-67,40},{-67,2},{-15,40},{67,41},{67,-66},{15,41},{-67,-27},{-67,-66},{-15,-66},{15,-66},{67,-27},{-30,42},{-40,49},{-47,60},{-45,73},{-38,80},{-29,82},{-17,82},{-7,78},{11,56},{-16,55},{-23,55},{-27,59},{-27,63},{-22,66},{-16,64},{-13,59},{-12,55},{28,45},{37,52},{40,57},{41,66},{38,77},{27,81},{15,81},{7,77},{-13,40},{17,56},{21,57},{26,60},{25,63},{22,65},{18,65},{-2,66}},
segments={{11,9,10,6,5,12,2,1,4,3},{15,13,14},{18,16,8},{22,17,23},{19,20,21},{33,34,35,36,37,38,39,40,33},{7,32,50,51,52,53,54,55,7},{3,0,41,42,43,44,45,46,47,48,56,31,30,29,28,27,26,25,24,49,11}},
colors={c,c,c,c,c,c,c,c,a,c,c,c,c,a,a,a,a,a,a,a,a,a,a,a,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c}
local helper = require("/static/graphics/helpers/mesh_helpers.lua")
local mesh = helper.new_mesh()
local width = 1000
local cell_size = 100
local step = 200
local color = 0xffffff15
for a = -width, width, cell_size do
for b = -width, width - step, step do
helper.add_line_to_mesh(mesh, {{b, a}, {b + step, a}}, {color, color}, false)
helper.add_line_to_mesh(mesh, {{a, b}, {a, b + step}}, {color, color}, false)
end
end
meshes = {
mesh
local a=0xff5000ff
local b=0x00ff2096
local c=0xffffffff
local d=0x6000ffff
local e=0xff800064
local f=0xffff00c8
local g=0xffffff96
meshes = {
vertexes={{29,-40},{-9,55},{-20,59},{-29,55},{-45,55},{-55,49},{-59,47},{-68,35},{-77,23},{-83,2},{-83,-4},{-85,-14},{-85,-27},{-81,-40},{-75,-55},{-68,-66},{-57,-77},{-49,-79},{-42,-80},{-30,-85},{-13,-87},{-3,-87},{18,-91},{32,-86},{38,-81},{55,-78},{63,-74},{71,-65},{78,-54},{82,-42},{83,-32},{83,2},{77,21},{66,41,1},{50,52},{38,55},{29,54},{26,52},{20,55},{9,57},{6,56},{6,67},{10,73},{15,78},{22,83},{20,88},{16,90},{10,92},{2,84},{-5,76},{-7,70},{-8,63},{-8,60},{-32,22},{-26,10},{-22,4},{-13,-6},{-25,-7},{-37,-4},{-45,0},{-41,10},{31,22},{39,10},{42,0},{30,-7},{21,-8},{10,-7},{18,2},{23,10},{-2,-10},{2,-21},{10,-32},{-6,-33},{-16,-32},{-9,-23},{45,-32},{39,-49},{23,-61},{16,-55},{7,-58},{8,-64},{-17,-65},{-15,-59},{-24,-53},{-30,-61},{-43,-52},{-52,-40},{-54,-33},{-41,-41},{-39,-47},{-30,-50},{-30,-46},{-10,-49},{-11,-54},{2,-54},{1,-49},{22,-45},{22,-51},{33,-46}},
segments={{1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,1},{53,54,55,56,57,58,59,60,53},{61,62,63,64,65,66,67,68,61},{69,70,71,72,73,74,69},{75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,0,75}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a}
vertexes={{0,-43},{-17,10},{-29,19},{-42,21},{-62,20},{-78,14},{-93,5},{-84,0},{-81,-8},{-81,-18},{-70,-12},{-56,-13},{-51,-18},{-49,-29},{-38,-22},{-25,-22},{-21,-23},{-16,-32},{-8,-30},{-4,-32},{4,-32},{17,10},{29,19},{42,21},{62,20},{78,14},{93,5},{84,0},{81,-8},{82,-19},{70,-12},{56,-13},{51,-18},{49,-29},{38,-22},{25,-22},{21,-23},{16,-32},{8,-30},{-10,9},{-6,27},{0,17},{5,28},{10,11}},
segments={{36,37,38,20,0,19,18,17,16,15,14,13,12,11,10,9,8,7,6,5,4,3,2,1,39,40,41,42,43,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36}},
vertexes={{51,-33},{46,-9},{92,-44},{81,-36},{14,-30},{-42,-33},{-82,-25},{-96,-14},{-13,-30},{-74,-15},{-58,-6},{-34,0},{0,6},{0,-8},{14,-9},{15,4},{-3,11},{-2,-12},{18,-14},{19,8},{-3,-8},{19,-10},{37,-12},{-18,-4},{-30,1},{-19,11},{-11,8},{20,6},{35,7},{91,-37},{81,-25},{66,-18},{52,-14},{44,-6},{36,7},{33,20},{25,33},{27,60},{38,69},{51,56},{62,53},{67,59},{57,57},{52,66},{48,73},{47,80},{39,84},{21,84},{16,80},{14,72},{4,70},{0,64},{-2,58},{-1,50},{-2,39},{-10,34},{-17,27},{-20,11},{-27,3},{-3,6}},
segments={{2,3,0,4,8,5,6,7,9,10,11,58,57,56,55,54,53,52,51,50,49,48,47,46,45,44,43,42,41,40,39,38,37,36,35,34,33,32,31,30,29,2},{28,27},{59,26,25},{24,23,20},{1,22,21},{19,18,17,16,19},{15,14,13,12,15}},
colors={d,e,d,d,d,d,d,d,d,d,d,d,f,f,f,f,f,f,f,f,e,e,e,e,e,e,e,e,e,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,e}
vertexes={{-55,29},{-74,18},{-41,66},{-44,44},{5,66},{-10,62},{102,-27},{18,75},{-90,-56},{-98,25},{53,-91},{83,49},{-23,-94},{-55,89},{23,95},{-64,-3},{26,1},{33,-11},{21,-17},{17,-33},{2,-30},{-9,-36},{-15,-24},{-27,-18},{-25,-4},{-33,9},{-21,12},{-18,28},{-5,25},{7,31},{15,18},{31,17},{22,39},{30,32},{48,27},{44,10},{45,1},{54,-14},{38,-23},{32,-33},{27,-49},{14,-47},{3,-48},{-11,-54},{-23,-43},{-34,-35},{-47,-29},{-46,-17},{-46,-6},{-52,13},{-41,20},{-32,34},{-31,48},{-10,44},{0,45},{12,51},{26,58},{39,46},{66,39},{59,13},{64,-3},{76,-20},{57,-31},{43,-50},{37,-65},{21,-63},{1,-65},{-18,-76},{-30,-58},{-44,-47},{-65,-40},{-61,-23}},
segments={{14,12},{13,10},{11,8},{9,6},{7,4,5,2,3,0,1,15,71,70,69,68,67,66,65,64,63,62,61,60,59,58,57,56,7},{55,54,53,52,51,50,49,48,47,46,45,44,43,42,41,40,39,38,37,36,35,34,33,32,55},{31,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31}},
colors={c,c,c,c,c,c,g,c,g,g,g,g,g,g,g,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c}
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local helper = require("/static/graphics/helpers/mesh_helpers.lua")
local frame_count = 20
local radius = 20
local c = 0xff101010
function make_heart()
local computed_vertexes = {}
local line = {}
local index = 0
for t=0.05,3.1415-0.2,0.1 do
local sin,cos = math.sincos(t)
local x = 16*sin*sin*sin
local cos2 = math.cos(t * 2)
local cos3 = math.cos(t * 3)
local cos4 = math.cos(t * 4)
local y = 13*cos- 5*cos2 - 2*cos3 - cos4
table.insert(computed_vertexes, {x, y})
table.insert(line, index)
index = index + 1
end
for t=3.1415+0.2, 3.1415*2, 0.1 do
local sin,cos = math.sincos(t)
local x = 16*sin*sin*sin
local cos2 = math.cos(t * 2)
local cos3 = math.cos(t * 3)
local cos4 = math.cos(t * 4)
local y = 13*cos- 5*cos2 - 2*cos3 - cos4
table.insert(computed_vertexes, {x, y})
table.insert(line, index)
index = index + 1
end
return  {
vertexes = computed_vertexes,
segments = {line},
end
meshes = {make_heart()}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local mesh = mh.new_mesh()
local radius = 10
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0, 0, 1}, radius, 6, 0xFFFFFF10, 0)
local mesh2 = mh.new_mesh()
local sqrt3 = 1.73205080757
mh.add_regular_polygon_to_mesh(mesh2, {0, 0, 0}, {0, 0, 1}, radius / sqrt3, 3, 0xFFFFFF10, 0)
meshes = {
mesh,
mesh2
}local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local mesh = mh.new_mesh()
local radius = 10
mh.add_regular_polygon_to_mesh(mesh, {0,0,0}, {0,0,1}, radius, 6, 0xFFFFFF10, 0)
local mesh2 = mh.new_mesh()
local sqrt3 = 1.73205080757
mh.add_regular_polygon_to_mesh(mesh2, {0,0,0}, {0,0,1}, radius / sqrt3, 3, 0xFFFFFF10, 0)
meshes = {
mesh,
mesh2
}local helper = require("/static/graphics/helpers/mesh_helpers.lua")
local inner_radius = 9
local thickness = 3
local dAngle = 10
local tau = 6.283185
local color = 0xffffff10
function add_section(mesh, radius, n, angle_start, angle_end, x, y)
angle_end = (tau * angle_end) / 360
angle_start = (tau * angle_start) / 360
local d_angle = (angle_end - angle_start) / n
local angle = angle_start
local vertexes = {{x,y}}
local vertexes2 = {{-x,y}}
local colors = {color}
for i=0,n do
local sin,cos = math.sincos(angle)
table.insert(vertexes, {cos * inner_radius, sin * inner_radius, 0})
table.insert(vertexes2, {-cos * inner_radius, sin * inner_radius, 0})
table.insert(colors, color)
angle = angle + d_angle
end
helper.add_line_to_mesh(mesh, vertexes2, colors, true)
helper.add_line_to_mesh(mesh, vertexes, colors, true)
end
mesh = helper.new_mesh()
add_section(mesh, inner_radius, 6, -90 + dAngle, -45 - dAngle, thickness / 2, -thickness * 1.1)
add_section(mesh, inner_radius, 12, -45 + dAngle, 90 - dAngle, thickness / 2, thickness * .3)
helper.add_horizontal_regular_polygon_to_mesh(mesh, {0,0,0}, inner_radius + thickness, 30, color, 0)
meshes = {
mesh
}local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local helper = require("/static/graphics/helpers/mesh_helpers.lua")
local frame_count = 20
local radius = 20
local c = 0xffffffff
function make_pi(frame)
mesh = helper.new_mesh()
helper.add_horizontal_regular_polygon_to_mesh(mesh, {0,0,0}, radius, frame + 3, c, 0)
return mesh
end
meshes = {}
for i = 0, frame_count do
table.insert(meshes, make_pi(i))
end
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local helper = require("/static/graphics/helpers/mesh_helpers.lua")
function make_snowflake()
mesh = helper.new_mesh()
local angle_of_branch = math.pi / 4
local sin,cos = math.sincos(angle_of_branch)
local radius = 9
local color = 0xffffff0c
vertexes = {{-radius,0, 0}, {radius,0, 0}}
colors = {color, color}
local x = 1
while x < radius do
local x0 = x
local y0 = 0
local r = math.random(1,7 - (x // 2))
if x < radius / 2 then
r = r * 0.8
end
local x1 = x + r * cos
local y1 = r * sin
table.insert(vertexes, {x0, y0, 0})
table.insert(vertexes, {x1, y1, 0})
table.insert(vertexes, {x0, -y0, 0})
table.insert(vertexes, {x1, -y1, 0})
table.insert(vertexes, {-x0, y0, 0})
table.insert(vertexes, {-x1, y1, 0})
table.insert(vertexes, {-x0, -y0, 0})
table.insert(vertexes, {-x1, -y1, 0})
for i=1,8 do
table.insert(colors, color)
end
x = x + math.random(1,4)
end
helper.add_segments_to_mesh(mesh, vertexes, colors)
vertexes2 = geometry.rotate_vertexes_around_z(vertexes, math.pi / 3)
vertexes3 = geometry.rotate_vertexes_around_z(vertexes, 2 * math.pi / 3)
helper.add_segments_to_mesh(mesh, vertexes2, colors)
helper.add_segments_to_mesh(mesh, vertexes3, colors)
return mesh
end
meshes = {make_snowflake(), make_snowflake(), make_snowflake(), make_snowflake()}
meshes = {
vertexes = {{10,10}, {-10,10}, {-10,-10}, {10, -10}},
segments = {{0,1,2,3,0}},
colors = 0xFFFFFF10
}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function CreateBox(color, sides, extra_radius)
local mesh = mh.new_mesh()
mh.add_vertical_cylinder_to_mesh(mesh, {0,0,20}, 38, 22 + extra_radius, sides, color)
return mesh
end
function CreateImplosion(color)
local mesh = mh.new_mesh()
mh.add_regular_polygon_to_mesh(mesh, {0,0,0}, {0,0,1}, 600, 10, color, 0)
mh.add_regular_polygon_to_mesh(mesh, {0,0,0}, {0,0,1}, 605, 10, color, 0)
return mesh
end
meshes = {
CreateBox(0x00ff00ff, 7, 0),
CreateBox(0xffffffff, 7, 0),
CreateBox(0xffffffff, 8, -3),
CreateImplosion(0xffffffff)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local gh = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local c1 = 0xffffffaa
local c2 = 0xffffffff
function CircleMesh()
local m = mh.new_mesh()
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, 8, 6, 0xffffffff, 0)
return m
end
function Sun()
local m = mh.new_mesh()
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, 2.5, 7, 0xffffffff, 0)
local v = {}
for i = 1,9 do
local a = i * math.tau / 9
local s,c = math.sincos(a)
table.insert(v, {s * 8, c * 8})
table.insert(v, {s * 5, c * 5})
end
local colors = nil
mh.add_segments_to_mesh(m, v, colors)
return m
end
function Disk()
local m = mh.new_mesh()
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, 7, 10, 0xffffffff, 0)
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, 3.5, 8, 0xffffffff, 0)
return m
end
function Triforce()
local m = mh.new_mesh()
local sides = 3
local r = 2
local r2 = 4.3
local n = 3
for i = 1, n do
local angle = i * math.tau / n
local dy,dx = math.sincos(angle)
mh.add_regular_polygon_to_mesh(m, {dx * r2,dy * r2,0}, {0,0,1}, r, sides, 0xffffffff, 0)
end
return m
end
function Trio()
local m = mh.new_mesh()
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, 2, 3, 0xffffffff, 0)
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, 8, 3, 0xffffffff, 0)
return m
end
function Swamp()
local a = 0xffffffaa
local b = 0xffffffff
local m = {
vertexes = {
segments={
colors = {}
mh.add_regular_polygon_to_mesh(m, {-9,0,0}, {0,0,1}, 4, 4, 0xffffffff, 0)
gh.scale_and_translate_in_place(m.vertexes, 0.6, 0, 0, 0)
m.colors = {a,b,a,a,b,a,b,a,a,a}
return m
end
local K = 10
meshes = {
vertexes = {{-10, -5}, {10, 0}, {-10, 5}},
segments = {{0, 1, 2}},
vertexes = {{-10, -6}, {10, 0}, {-10, 6}, {-6, 0}},
segments = {{0, 1, 2, 3, 0}, {1, 3}},
vertexes = {{-10, -6}, {-10,6}, {-5,-5},{-5,5}, {0, -4}, {0,4}, {5,-3}, {5, 3}, {10 , 2}, {10 , -2}},
segments = {{0, 1}, {2, 3}, {4, 5}, {6, 7}, {8,9}},
vertexes = {{8, 0}, {0, 6}, {-8, 0}, {0, -6}, {0, 0, 6}},
segments = {{0, 1, 2, 3, 0}, {0, 4, 2}},
vertexes = {{-10, 0}, {10, 0}, {0, -10}, {0, 10}, {0,0,-10},{0,0,10}},
segments = {{0, 1}, {2, 3}, {4,5}},
vertexes = {{-10, -5}, {10, 0}, {-10, 5}},
segments = {{0, 1, 2, 0}},
vertexes = {{-10, -5}, {2, 0}, {-10, 5}, {0, -5}, {12, 0}, {0, 5}},
segments = {{0, 1, 2}, {3, 4, 5}},
vertexes = {{-5, 10}, {-5, -10}, {5, 10}, {5, -10}},
segments = {{0, 1}, {2, 3}},
vertexes = {{-10, -6}, {10, -6}, {-10, 6}, {10, 6}, {-10, 0}, {10, 0}},
segments = {{0, 1}, {2, 3}, {4, 5}},
vertexes = {{-5, -10}, {5, 0}, {-5, 10}},
segments = {{0, 1, 2}},
CircleMesh(),
vertexes={{-8,0},{-4,2},{-2,4},{0,8},{2,4},{4,2},{8,0},{4,-2},{2,-4},{0,-8},{-2,-4},{-4,-2},{-1,-1},{-1,1},{1,1},{1,-1}},
segments={{0,1,2,3,4,5,6,7,8,9,10,11,0},{12,13,14,15,12}},
vertexes = {{-7,1},{-9,3},{-9,-3},{-7,-1},{-2,-8},{-2, -3}, {11, 0}, {-2, 3}, {-2,8}},
segments = {{0, 1, 2,3,4,5,6,7,8,0}},
vertexes={{-9,0},{-7,1},{-5,3},{-3,8},{-1,5},{3,2},{11,0},{3,-2},{-1,-5},{-3,-8},{-5,-3},{-7,-1}},
segments={{0,1,2,3,4,5,6,7,8,9,10,11,0}},
Sun(),
vertexes={{-9,2},{9,2},{-1,6},{-9,-2},{9,-2},{-1,-6}},
segments={{0,1,2},{3,4,5}},
Disk(),
Triforce(),
Trio(),
vertexes={{-2,0},{K-2,0},{-K/2-2,-K/2},{-K/2-2,K/2},{-2,-K/2},{K/2-2,0},{-2,K/2}},
segments={{0,1},{2,0,3},{4,5,6}},
vertexes = {{-2, 8}, {9, 0}, {-2, -8},{-7, 4}, {-1, 0}, {-7, -4}},
segments = {{0, 1, 2}, {3, 4, 5}},
colors = {0xffffff33, 0xffffffff, 0xffffff33, 0xffffff33, 0xffffffff, 0xffffff33}
Swamp(),
vertexes = {{-10,-6},{-10,0},{-10,6},{-6,5},{-6,0},{-6,-5}, {-2,-4},{-2,0},{-2,4},{2,3},{2,0},{2,-3}, {6,2},{6,0},{6,-2},{10,-1},{10,0},{10,1}},
segments = {{0,1,2,3,4,5,0},{6,7,8,9,10,11,6},{12,13,14,15,16,17,12}},
colors = {c1,c2,c1,c1,c2,c1, c1,c2,c1,c1,c2,c1, c1,c2,c1,c1,c2,c1}
meshes = {}
function AddCharacters(new_meshes)
for _,v in ipairs(new_meshes) do
table.insert(meshes, v)
end
end
files = {"cyrillic.lua", "greek.lua", "japanese.lua", "chinese_simplified.lua", "latin.lua", "medals.lua", "numbers.lua", "symbols.lua", "georgian.lua"}
for i=1,#files do
AddCharacters(require("/static/graphics/characters/" .. files[i]))
end
NGU\U
N
GU
U
N
U
U
U
U
N
U
U
U
AD
N\
U
U
GN
U
U
U
GN
U
U
U
U
U
GU
GU
GU
GU
GU
N
GU
GU
N
GU
U
U
U	\
U	\
U	\
U
U
U
U
U
U
NN\
NG\
U
U
U
GU
N
GU
GU
GU
N
GU
GU
NG\
NG\
NG\
NG\
NG\
NG\
vertexes = {{15,19}, {0,19}, {0,0}, {10,0}, {15,5}, {10,11}, {0,11}},
segments = {{0,1,2,3,4,5,6}},
extra = 'Б'
vertexes = {{0,-1}, {0,19}, {15,19}},
segments = {{0,1,2}},
extra = 'Г'
vertexes = {{0,-3}, {0,0}, {19,0}, {19,-3}, {3,0}, {3,13}, {9,19}, {16,19}, {16,0}},
segments = {{0,1,2,3}, {4,5,6,7,8}},
extra = 'Д'
vertexes = {{15,0}, {0,0}, {0,19}, {15,19}, {0,10}, {7,10}, {3,23}, {5,23}, {8,23}, {10,23}},
segments = {{0,1,2,3}, {4,5}, {6,7}, {8,9}},
extra = 'Ё'
vertexes = {{0,-1}, {0,4}, {15,15}, {15,20}, {15,-1}, {15,4}, {0,15}, {0,20}, {7.5,-1}, {7.5,20}},
segments = {{0,1,2,3}, {4,5,6,7}, {8,9}},
extra = 'Ж'
vertexes = {{0,0}, {10,0}, {15,4.5}, {10,9.5}, {15,14}, {10,19.5}, {0,19.5}, {4,9.5}},
segments = {{0,1,2,3,4,5,6},{3,7}},
extra = 'З'
vertexes = {{0,20}, {0,0}, {1,0}, {14,19}, {15,19}, {15,-1}},
segments = {{0,1,2,3,4,5}},
extra = 'И'
vertexes = {{0,20}, {0,0}, {1,0}, {14,19}, {15,19}, {15,-1}, {2,24}, {5,21}, {10,21}, {13,24}},
segments = {{0,1,2,3,4,5}, {6,7,8,9}},
extra = 'Й'
vertexes = {{0,0}, {3,0}, {6,3}, {6,19}, {15,19}, {15,-1}},
segments = {{0,1,2,3,4,5}},
extra = 'Л'
vertexes = {{0,-1}, {0,19}, {15,19}, {15,-1}},
segments = {{0,1,2,3}},
extra = 'П'
vertexes = {{0,-1}, {15,19}, {7.5,10}, {0,19}},
segments = {{0,1},{2,3}},
extra = 'У'
vertexes = {{5,19}, {14,19}, {19,10}, {14,0}, {5,0}, {0,10}, {9.5,24}, {9.5,-5}},
segments = {{0,1,2,3,4,5,0}, {6,7}},
extra = 'Ф'
vertexes = {{0,19}, {0,0}, {12,0}, {12,19}, {12,0}, {15,0}, {15,-4}},
segments = {{0,1,2,3}, {4,5,6}},
extra = 'Ц'
vertexes = {{0,19}, {0,12}, {4,8}, {15,8}, {15,19}, {15,-1}},
segments = {{0,1,2,3}, {4,5}},
extra = 'Ч'
vertexes = {{0,19}, {0,0}, {15,0}, {15,19}, {7.5,0}, {7.5,19}},
segments = {{0,1,2,3}, {4,5}},
extra = 'Ш'
vertexes = {{0,19}, {0,0}, {12,0}, {12,19}, {6,0}, {6,19}, {15,0}, {15,-3}},
segments = {{0,1,2,3}, {4,5}, {2,6,7}},
extra = 'Щ'
vertexes = {{0,19}, {5,19}, {5,0}, {11,0}, {15,4.5}, {11,9}, {5,9}},
segments = {{0,1,2,3,4,5,6}},
extra = 'Ъ'
vertexes = {{0,19}, {0,0}, {7,0}, {11,4.5}, {7,9}, {0,9}, {15,19}, {15,-1}},
segments = {{0,1,2,3,4,5},{6,7}},
extra = 'Ы'
vertexes = {{0,19}, {0,0}, {11,0}, {15,4.5}, {11,9}, {0,9}},
segments = {{0,1,2,3,4,5}},
extra = 'Ь'
vertexes = {{0,19}, {0,0}, {11,0}, {15,4.5}, {11,9}, {0,9}, {-3,15}, {6,15}},
segments = {{0,1,2,3,4,5}, {6,7}},
extra = 'Ѣ'
vertexes = {{0,19}, {10,19}, {15,14}, {15,5}, {10,0}, {0,0}, {15,9.5}, {6,9.5}},
segments = {{0,1,2,3,4,5},{6,7}},
extra = 'Э'
vertexes = {{0,20}, {0,-1}, {0,9.5}, {5,9.5}, {8,19}, {12,19}, {15,9.5}, {12,0}, {8,0}, {5,9.5}},
segments = {{0,1},{2,3,4,5,6,7,8,9}},
extra = 'Ю'
vertexes = {{0,-1}, {0,5}, {5,10}, {0,15}, {5,19}, {15,19}, {15,-1}, {15,10}, {5,10}},
segments = {{0,1,2,3,4,5,6},{7,8}},
extra = 'Я'
vertexes = {{12,0}, {12,7}, {0,7}, {0,0}, {0,13}, {10,13}},
segments = {{0,1,2,3,0},{2,4,5}},
extra = 'б'
vertexes = {{0,0}, {0,8}, {12,8}, {12,0}, {0,13}, {6,13}, {6,8}},
segments = {{0,1,2,3,0},{1,4,5,6}},
extra = 'в'
vertexes = {{0,-1}, {0,13}, {12,13}},
segments = {{0,1,2}},
extra = 'г'
vertexes = {{0,-2}, {0,0}, {12,0}, {12,-2}, {3,0}, {3,13}, {9,13}, {9,0}},
segments = {{0,1,2,3},{4,5,6,7}},
extra = 'д'
vertexes = {{13,0}, {0,0}, {0,13}, {12,13}, {12,7}, {0.5,7}, {3,17}, {5,17}, {8,17}, {10,17}},
segments = {{0,1,2,3,4,5},{6,7},{8,9}},
extra = 'ё'
vertexes = {{0,-1}, {12,14}, {0,14}, {12,-1}, {6,14}, {6,-1}},
segments = {{0,1},{2,3},{4,5}},
extra = 'ж'
vertexes = {{0,13}, {12,13}, {12,0}, {0,0}, {12,7}, {3,7}},
segments = {{0,1,2,3},{4,5}},
extra = 'з'
vertexes = {{0,14}, {0,0}, {1,0}, {11,13}, {12,13}, {12,-1}},
segments = {{0,1,2,3,4,5}},
extra = 'и'
vertexes = {{0,14}, {0,0}, {1,0}, {11,13}, {12,13}, {12,-1}, {3,17}, {6,15}, {9,17}},
segments = {{0,1,2,3,4,5}, {6,7,8}},
extra = 'й'
vertexes = {{0,-1}, {0,14}, {0,6.5}, {6,6.5}, {12,-1}, {6,6.5}, {12,14}},
segments = {{0,1},{2,3},{4,5,6}},
extra = 'к'
vertexes = {{0,-1}, {4,13}, {8,13}, {12,-1}},
segments = {{0,1,2,3}},
extra = 'л'
vertexes = {{0,-1}, {0,12}, {6,6.5}, {12,12}, {12,-1}},
segments = {{0,1,2,3,4}},
extra = 'м'
vertexes = {{0,-1}, {0,13.5}, {0,6.75}, {12,6.75}, {12,-1}, {12,13.5}},
segments = {{0,1},{2,3},{4,5}},
extra = 'н'
vertexes = {{0,-1}, {0,13}, {12,13}, {12,-1}},
segments = {{0,1,2,3}},
extra = 'п'
vertexes = {{0,13}, {12,13}, {6,13}, {6,-1}},
segments = {{0,1}, {2,3}},
extra = 'т'
vertexes = {{0,0}, {0,13}, {12,13}, {12,0}, {6,19}, {6,-6}},
segments = {{0,1,2,3,0},{4,5}},
extra = 'ф'
vertexes = {{0,14}, {0,0}, {8,0}, {8,14}, {12,0}, {12,-3}},
segments = {{0,1,2,3},{2,4,5}},
extra = 'ц'
vertexes = {{0,14}, {0,6.5}, {12,6.5}, {12,14}, {12,-1}},
segments = {{0,1,2},{3,4}},
extra = 'ч'
vertexes = {{0,14}, {0,0}, {12,0}, {12,14}, {6,14}, {6,0}},
segments = {{0,1,2,3},{4,5}},
extra = 'ш'
vertexes = {{0,14}, {0,0}, {12,0}, {12,-3}, {4.5,14}, {4.5,0}, {9,14}, {9,0.1}},
segments = {{0,1,2,3}, {4,5}, {6,7}},
extra = 'щ'
vertexes = {{0,13.3}, {3,13.3}, {3,0}, {12,0}, {12,7}, {3,7}},
segments = {{0,1,2,3,4,5}},
extra = 'ъ'
vertexes = {{0,14}, {0,0}, {7,0}, {7,7}, {0,7}, {12,14}, {12,-1}},
segments = {{0,1,2,3,4}, {5,6}},
extra = 'ы'
vertexes = {{0,14}, {0,0}, {12,0}, {12,7}, {0,7}},
segments = {{0,1,2,3,4}},
extra = 'ь'
vertexes = {{0,14}, {0,0}, {12,0}, {12,7}, {0,7}, {-3,11}, {6,11}},
segments = {{0,1,2,3,4}, {5,6}},
extra = 'ѣ'
vertexes = {{0,13}, {9,13}, {12,6.5}, {9,0}, {0,0}, {3,6.5}},
segments = {{0,1,2,3,4},{2,5}},
extra = 'э'
vertexes = {{0,13.6}, {0,-1}, {0,6.5}, {5,6.5}, {5,13}, {12,13}, {12,0}, {5,0}},
segments = {{0,1}, {2,3}, {4,5,6,7,4}},
extra = 'ю'
vertexes = {{0,-0.5}, {6,6.5}, {12,-1}, {12,13}, {0,13}, {0,6.5}, {12,6.5}},
segments = {{0,1}, {2,3,4,5,6}},
extra = 'я'
vertexes = {{15,0}, {6,0}, {0,6}, {0,13}, {6,19}, {15,19}, {0.5,9.5}, {12,9.5}},
segments = {{0,1,2,3,4,5}, {6,7}},
extra = 'Є'
vertexes = {{12,13}, {3,13}, {0,6.5}, {3,0}, {12,0}, {9,6.5}},
segments = {{0,1,2,3,4}, {2,5}},
extra = 'є'
vertexes = {{0,-1}, {0,19}, {15,19}, {15,24}},
segments = {{0,1,2,3}},
extra = 'Ґ'
vertexes = {{0,-1}, {15,19}, {7.5,10}, {0,19}, {2,24}, {5,21}, {10,21}, {13,24}},
segments = {{0,1} ,{2,3}, {4,5,6,7}},
extra = 'Ў'
vertexes = {{0,-1}, {0,13}, {12,13}, {12,17}},
segments = {{0,1,2,3}},
extra = 'ґ'
vertexes = {{0,14}, {0,2}, {12,2}, {12,14}, {12,-5}, {0,-5}, {3,17}, {6,15}, {9,17}},
segments = {{0,1,2}, {3,4,5}, {6,7,8}},
extra = 'ў'
vertexes = {{0,19}, {0,0}, {15,0}, {15,19}, {7.5,0}, {7.5,-5}},
segments = {{0,1,2,3},{4,5}},
extra = 'Џ'
vertexes = {{0,0}, {1.5,0}, {2.5,1}, {2.5,19}, {7.5,19}, {7.5,0}, {12,0}, {15,5}, {12,10}, {7.5,10}},
segments = {{0,1,2,3,4,5,6,7,8,9}},
extra = 'Љ'
vertexes = {{0,19}, {7.5,19}, {3.75,19}, {3.75,-1}, {3.75,10}, {12,10}, {15,5}, {12,0}, {7.5,0}},
segments = {{0,1}, {2,3}, {4,5,6,7,8}},
extra = 'Ђ'
vertexes = {{0,-1}, {0,20}, {0,10.5}, {7.5,10.5}, {7.5,20}, {7.5,0}, {12,0}, {15,5}, {12,10.5}},
segments = {{0,1} ,{2,3}, {4,5,6,7,8,3}},
extra = 'Њ'
vertexes = {{0,19}, {7.5,19}, {3.75,19}, {3.75,-1}, {3.75,12}, {11,12}, {15,8}, {15,-1}},
segments = {{0,1}, {2,3}, {4,5,6,7}},
extra = 'Ћ'
vertexes = {{0,13.5}, {0,0}, {12,0}, {12,13.5}, {6,0}, {6,-5}},
segments = {{0,1,2,3}, {4,5}},
extra = 'џ'
vertexes = {{0,-1}, {3.5,13}, {6.5,13}, {6.5,0}, {12,0}, {12,7}, {6.5,7}},
segments = {{0,1,2,3,4,5,6}},
extra = 'љ'
vertexes = {{0,-1}, {0,19}, {-2,16.5}, {6,16.5}, {0,10}, {3,13}, {11,13}, {11,0}, {6,-5}},
segments = {{0,1}, {2,3}, {4,5,6,7,8}},
extra = 'ђ'
vertexes = {{0,-1}, {0,13.5}, {0,6.5}, {6.25,6.5}, {6.25,13.5}, {6.25,0}, {12,0}, {12,6.5}, {6.25,6.5}},
segments = {{0,1},{2,3},{4,5,6,7,8}},
extra = 'њ'
vertexes = {{0,-1}, {0,19}, {-2,16.5}, {6,16.5}, {0,13}, {11,13}, {11,-1}},
segments = {{0,1}, {2,3}, {4,5,6}},
extra = 'ћ'
vertexes = {{0,20}, {0,19}, {9,10}, {18,19}, {18,20}, {9,-1}, {9,10}, {2, 10}, {16, 10}},
segments = {{0,1,2,3,4}, {5,6}, {7,8}},
extra = 'Ұ'
vertexes = {{13,13}, {6.5,2}, {6.5,-7}, {0,13}, {1, 2}, {12, 2}},
segments = {{0,1,3},{1,2}, {4,5}},
extra = 'ұ'
vertexes = {{4,19},{11,19},{15,15},{15,4},{11,0},{4,0},{0,4},{0,15}, {0,9.5},{15,9.5}},
segments = {{0,1,2,3,4,5,6,7,0}, {8,9}},
extra = 'Ө'
vertexes = {{0,8}, {3, 12}, {9,12}, {12,8}, {12,4}, {9,0}, {3,0}, {0,4},  {0,6},{12,6}},
segments = {{0,1,2,3,4,5,6,7,0},{8,9}},
extra = 'ө'
vertexes = {{0,18}, {1,19}, {16,19}, {16,0}, {0,0}, {0,10},{16,10}},
segments = {{0,1,2,3,4,5,6}},
extra = 'Ә'
vertexes = {{0,13}, {13,13},{13,0}, {0,0}, {0,7}, {13,7}},
segments = {{0,1,2,3,4,5}},
extra = 'ә'
vertexes = {{0,-1}, {0,19}, {15,19}, {-2, 10}, {6, 10}},
segments = {{0,1,2}, {3,4}},
extra = 'Ғ'
vertexes = {{0,-1}, {0,13}, {12,13}, {-2, 7}, {4, 7}},
segments = {{0,1,2}, {3,4}},
extra = 'ғ'
vertexes = {{0,-1}, {0,20}, {0,10}, {15,10}, {15,-1}, {15,20}, {16.5,-1}, {16.5, -6}},
segments = {{0,1}, {2,3}, {5,4,6,7}},
extra = 'Ң'
vertexes = {{0,-1}, {0,13.5}, {0,6.75}, {12,6.75}, {12,-1}, {12,13.5}, {14,-1}, {14, -6}},
segments = {{0,1},{2,3},{5,4,6,7}},
extra = 'ң'
vertexes = {{0,20}, {0,-1}, {0,10}, {10,10}, {15,20}, {15,19}, {15,0},{15,-1}, {16,-1}, {16, -6}},
segments = {{0,1}, {2,3}, {4,5,3,6,7,8,9}},
extra = 'Қ'
vertexes = {{0,-1}, {0,14}, {0,6.5}, {6,6.5}, {12,-1}, {6,6.5}, {12,14}, {14,-1}, {14, -6}},
segments = {{0,1},{2,3},{6,5,4,7,8}},
extra = 'қ'
vertexes = {{15,0}, {15,7}, {11,11}, {0,11}, {0,19}, {0,0}},
segments = {{0,1,2,3}, {4,5}},
extra = 'Һ'
vertexes = {{0,14}, {0,0}, {0,6.5}, {12,6.5}, {12,0}},
segments = {{0,1}, {2,3,4}},
extra = 'һ'
require("/static/graphics/characters/helpers.lua")
local mesh_alpha = {
vertexes = {{0,10}, {3, 13}, {10,13}, {13,10}, {13,3}, {10,0}, {3,0}, {0,3}, {16,-1},{16,14}},
segments = {{0,1,2,3,4,5,6,7,0},{4,8},{3,9}},
extra = 'α'
local mesh_epsilon = {
vertexes = {{12,11}, {9,13}, {3, 13}, {0,10}, {2,6.5}, {0,3}, {3,0}, {9,0}, {12,2}, {5,6.5}},
segments = {{0,1,2,3,4,5,6,7,8},{4,9}},
extra = 'ε'
local mesh_eta = {
vertexes = {{0,14},{0,0}, {0,4},{1,7},{3,10},{5,13},{10,13},{13,10},{13,-6},{14,-7}},
segments = {{0,1},{2,3,4,5,6,7,8,9}},
extra = 'η'
local mesh_omega = {
vertexes = {{0,10}, {2,0}, {11,0}, {13,10}, {6.5,6.5}, {6.5, 2}, {4.5,0},{8.5,0}, {0,2}, {13,2}, {3,13},  {10,13}},
segments = {{10,0,8,1,6,5,7,2,9,3,11},{4,5}},
extra = 'ω'
local mesh_omicron = {
vertexes = {{0,10}, {3, 13}, {10,13}, {13,10}, {13,3}, {10,0}, {3,0}, {0,3}},
segments = {{0,1,2,3,4,5,6,7,0}},
extra = 'ο'
local mesh_iota = {
vertexes = {{0,13},{0,2},{3,0}},
segments = {{0,1,2}},
extra = 'ι'
local mesh_upsilon = {
vertexes = {{0,13},{0,3},{3,0},{10,0},{13,3},{13,13}},
segments = {{0,1,2,3,4,5}},
extra = 'υ'
return {
mesh_alpha,
add_acute_accent(mesh_alpha, 'ά', {6,17}),
vertexes = {{-1,-10},{0,-7},{0,16},{3,20},{7,20},{10,17},{10,14},{8,11},{11,8},{11,4},{8,1},{5,1},{2,4}},
segments = {{0,1,2,3,4,5,6,7,8,9,10,11,12}},
extra = 'β'
vertexes = {{13,13}, {6.5,2}, {6.5,-7}, {0,13}},
segments = {{0,1,3},{1,2}},
extra = 'γү'
vertexes = {{0,10}, {3, 13}, {10,13}, {13,10}, {13,3}, {10,0}, {3,0}, {0,3},  {0,24}, {13,24}},
segments = {{0,1,2,3,4,5,6,7,0},{3,8},{8,9}},
extra = 'δ'
mesh_epsilon,
add_acute_accent(mesh_epsilon, 'έ', {5,16}),
vertexes = {{2,24}, {13,24},{11,22},{6,13},{6,11.5},{6,8.5},{6,7},{7.5,5},{9.5,4},{11,3.5},{13,3},{13,0}},
segments = {{0,1,2,3,4,5,6,7,8,9,10,11}},
extra = 'ζ'
mesh_eta,
add_acute_accent(mesh_eta, 'ή', {5,16}),
vertexes = {{0,16}, {3, 20}, {9,20}, {12,16}, {12,4}, {9,0}, {3,0}, {0,4},  {0,10},{12,10}},
segments = {{0,1,2,3,4,5,6,7,0},{8,9}},
extra = 'θ'
mesh_iota,
add_acute_accent(mesh_iota, 'ί', {0,16}),
vertexes = {{0,13},{0,0}, {0,6.5},{6.5,6.5}, {13,13},{13,0}},
segments = {{0,1},{2,3},{3,4},{3,5}},
extra = 'κ'
vertexes = {{0,18},{3,20},{7,20},{10,18},{13,-1},  {11,10.5},{7,9.5},{4,7},{2,-1}},
segments = {{0,1,2,3,4},{5,6,7,8}},
extra = 'λ'
vertexes = {{0,13},{0,-8}, {0,4},{4,0},{9,0},{13,3,},{13,13},{15,-1}},
segments = {{0,1},{0,2,3,4,5,6},{5,7}},
extra = 'μ'
vertexes = {{6.5,0}, {0,13},{13,13}},
segments = {{0,1},{0,2}},
extra = 'ν'
vertexes = {{0,20},{14,20},{6,20},{4,17},{4,13},{6,10},{11,10}, {4,8},{4,2},{6,0},{11,0},  {13,-2},{13,-4},{9,-6}},
segments = {{0,1},{2,3,4,5,6},{5,7,8,9,10,11,12,13}},
extra = 'ξ'
mesh_omicron,
add_acute_accent(mesh_omicron, 'ό', {5,16}),
vertexes = {{1,0},{1,13},{12,13},{12,2}, {-1,13}, {14,13}, {14,0}},
segments = {{0,1,2,3},{1,4},{2,5},{3,6}},
extra = 'π'
vertexes = {{0,10}, {3, 13}, {10,13}, {13,10}, {13,3}, {10,0}, {3,0}, {0,3},  {0,-8}},
segments = {{0,1,2,3,4,5,6,7,0}, {7,8}},
extra = 'ρ'
vertexes = {{0,10}, {3, 13}, {10,13}, {13,10}, {13,3}, {10,0}, {3,0}, {0,3}, {15,13}},
segments = {{0,1,2,3,4,5,6,7,0},{2,8}},
extra = 'σ'
vertexes = {{13,10},{10,13},{3,13},{0,10},{0,3},{3,0},{10,0},{12,-2},{12,-4},{10,-6}},
segments = {{0,1,2,3,4,5,6,7,8,9}},
extra = 'ς'
vertexes = {{0,13},{13,13}, {5,13},{5,3},{7,0},{13,0}},
segments = {{0,1},{2,3,4,5}},
extra = 'τ'
mesh_upsilon,
add_acute_accent(mesh_upsilon, 'ύ', {6,16}),
vertexes = {{3,13},{0,10},{0,3},{3,0},{10,0},{13,3},{13,10},{10,13},{6.5,10},{6.5,-8}},
segments = {{0,1,2,3,4,5,6,7,8,9}},
extra = 'φ'
vertexes = {{0,13}, {13,-7}, {0,-7}, {13,13}},
segments = {{0,1}, {2,3}},
extra = 'χ'
vertexes = {{0,10},{0,3},{3,0},{10,0},{13,3},{13,10}, {6.5,-8}, {6.5,13}},
segments = {{0,1,2,3,4,5},{6,7}},
extra = 'ψ'
mesh_omega,
add_acute_accent(mesh_omega, 'ώ', {6,16}),
vertexes = {{2,0},{2,19},{15,19},{0,0},{4,0},{0,19},{15,17}},
segments = {{0,1,2,6},{3,4},{1,5}},
extra = 'Γ'
vertexes = {{2,0},{17,0},{9,19}},
segments = {{0,1,2,0}},
extra = 'Δ'
vertexes = {{2,0},{17,0},{9,19},{0,0},{4,0},{19,0},{15,0},{5,19}},
segments = {{0,2,1},{3,4},{5,6}},
extra = 'Λ'
vertexes = {{17,0},{0,0},{9,9.5},{0,19},{17,19},{17,17},{17,2}},
segments = {{6,0,1,2,3,4,5}},
extra = 'Σ'
vertexes = {{9.5,-2},{9.5,21},{6,3},{2,6},{2,13},{6,16},{13,16},{17,13},{17,6},{13,3}},
segments = {{0,1},{2,3,4,5,6,7,8,9,2}},
extra = 'Φ'
vertexes = {{9.5,0},{9.5,6},{2,19},{9.5,19},{17,19},{2,10},{9.5,10},{17,10},{12,0},{7,0},{12,19},{7,19},{0,19},{4,19},{15,19},{19,19}},
segments = {{0,3},{2,5,1},{3,6,1},{4,7,1},{8,9},{10,11},{12,13},{14,15}},
extra = 'Ψ'
vertexes = {{2,0},{2,19},{17,19},{17,0},{0,19},{19,19},{0,0},{19,0},{4,0},{15,0}},
segments = {{0,1,2,3},{4,5},{8,6},{9,7}},
extra = 'Π'
vertexes = {{4,19},{13,19},{17,15},{17,4},{13,0},{4,0},{0,4},{0,15}, {2,9.5},{15,9.5}},
segments = {{0,1,2,3,4,5,6,7,0}, {8,9}},
extra = 'ϴΘ'
vertexes = {{2,0},{17,0},{2,19},{17,19},{4,9.5},{14,9.5},{2,2},{17,2},{2,17},{17,17}},
segments = {{6,0,1,7},{8,2,3,9},{4,5}},
extra = 'Ξ'
vertexes = {{0,0},{6,0},{6,4},{3,4},{0,7},{0,16},{3,19},{16,19},{19,16},{19,7},{16,4},{13,4},{13,0},{19,0}},
segments = {{0,1,2,3,4,5,6,7,8,9,10,11,12,13}},
extra = 'Ω'
local function shallow_copy(original)
local copy = {}
for key, value in pairs(original) do
copy[key] = value
end
return copy
end
function add_lines(mesh, extra, vertexes, segments)
local new_mesh = {}
new_mesh.vertexes = shallow_copy(mesh.vertexes)
new_mesh.segments = shallow_copy(mesh.segments)
new_mesh.extra = extra
local vertex_count = #new_mesh.vertexes
for i=1,#vertexes do
table.insert(new_mesh.vertexes, vertexes[i])
end
for i=1,#segments do
for j=1,#segments[i] do
segments[i][j] = segments[i][j] + vertex_count
end
table.insert(new_mesh.segments, segments[i])
end
return new_mesh
end
function add_ogonek(mesh, extra, position)
return add_lines(mesh, extra, {position, {position[1] - 3, position[2] - 3}, {position[1], position[2] - 6}}, {{0, 1, 2}})
end
function add_grave_accent(mesh, extra, position)
return add_lines(mesh, extra, {{position[1] + 5, position[2]}, {position[1], position[2] + 5}}, {{0, 1}})
end
function add_acute_accent(mesh, extra, position)
return add_lines(mesh, extra, {position, {position[1] + 5, position[2] + 5}}, {{0, 1}})
end
function add_double_acute_accent(mesh, extra, position)
return add_lines(mesh, extra, {{position[1] - 2.5, position[2]}, {position[1] + 2.5, position[2] + 5}, {position[1] + 5, position[2]}, {position[1] + 10, position[2] + 5}}, {{0, 1}, {2, 3}})
end
function add_overdot(mesh, extra, position)
return add_lines(mesh, extra, {position, {position[1], position[2] + 3}}, {{0, 1}})
end
function add_caron(mesh, extra, position)
return add_lines(mesh, extra, {{position[1] - 4, position[2] + 3}, position, {position[1] + 4, position[2] + 3}}, {{0, 1, 2}})
end
function add_trema(mesh, extra, position)
return add_lines(mesh, extra, {{position[1] - 3, position[2]}, {position[1] - 3, position[2] + 3}, {position[1] + 3, position[2]}, {position[1] + 3, position[2] + 3}}, {{0, 1}, {2, 3}})
end
function add_tilde(mesh, extra, position)
return add_lines(mesh, extra, {{position[1], position[2]}, {position[1] + 4, position[2] + 4}, {position[1] + 7, position[2] + 1}, {position[1] + 11, position[2] + 5}}, {{0, 1, 2, 3}})
end
function add_circumflex(mesh, extra, position)
return add_lines(mesh, extra, {{position[1], position[2]}, {position[1] + 4, position[2] + 4}, {position[1] + 8, position[2] + 0}}, {{0, 1, 2}})
end
function add_macron(mesh, extra, position)
return add_lines(mesh, extra, {{position[1], position[2]}, {position[1] + 8, position[2]}}, {{0, 1}})
end
function add_cedilla(mesh, extra, position)
return add_lines(mesh, extra, {{position[1], position[2]}, {position[1], position[2] - 4}, {position[1] - 5, position[2] - 4}}, {{0, 1, 2}})
end
function add_comma(mesh, extra, position)
return add_lines(mesh, extra, {{position[1], position[2]}, {position[1] - 3, position[2] - 5}}, {{0, 1}})
end
function add_breve(mesh, extra, position)
return add_lines(mesh, extra, {{position[1] - 4, position[2] + 3}, {position[1] - 2, position[2]}, {position[1] + 2, position[2]}, {position[1] + 4, position[2] + 3}}, {{0, 1, 2, 3}})
end
function add_hook(mesh, extra, position)
return add_lines(mesh, extra, {{position[1], position[2]}, {position[1]+3, position[2] + 3}, {position[1], position[2] + 6}, {position[1]-4, position[2]+4}}, {{0, 1, 2, 3}})
end
function add_horn(mesh, extra, position)
return add_lines(mesh, extra, {{position[1], position[2]}, {position[1] + 5, position[2]}, {position[1] + 5, position[2] + 5}}, {{0, 1, 2}})
end
function add_multiple(mesh, extra, diacritics)
for i = 1, #diacritics, 2 do
mesh = diacritics[i](mesh, 'a', diacritics[i+1])
end
mesh.extra = extra
return mesh
end
return {{
vertexes = {{24.321428,25.250000},{33.535713,25.250000},{24.285713,3.678571},},
segments = {{0,1},{0,2},},
extra = '「'},
vertexes = {{11.392857,-6.107143},{2.178572,-6.107143},{11.428572,15.464285},},
segments = {{0,1},{0,2},},
extra = '」'},
vertexes = {{5.219104,0.666419},{13.743247,11.781501},{14.069025,11.664834},{31.043905,5.190157},{20.459375,-4.103849},{24.033186,13.079485},{23.794214,13.063855},{15.172400,-0.396036},{15.246897,0.083690},{23.853243,12.948620},{8.357973,-2.573076},{8.178102,-2.534537},{23.491615,12.937422},{21.333038,13.017076},{15.042658,-0.375757},{14.995331,-0.136400},{14.556334,18.495110},{15.096606,22.540041},{13.982587,8.678433},{14.866306,-0.056871},{27.386099,19.937292},{14.949873,0.084000},{10.942212,18.500174},{6.359613,18.782337},{23.694231,13.205413},{24.126608,14.544363},{15.119602,22.776630},{15.174878,23.142689},{24.287041,15.119790},{15.754411,-2.440705},},
segments = {{0,1},{1,2},{3,4},{3,5},{5,6},{7,8},{8,9},{10,11},{0,11},{6,12},{12,13},{2,13},{6,9},{7,14},{14,15},{2,16},{16,17},{2,18},{15,19},{10,19},{16,20},{18,21},{19,21},{16,22},{22,23},{6,24},{24,25},{17,26},{26,27},{25,28},{7,29},},
extra = 'あ'},
vertexes = {{12.786757,-3.006617},{6.411488,8.461122},{17.721333,3.861438},{6.054331,17.667112},{6.078210,19.560955},{31.178738,2.679500},{25.685524,18.262066},},
segments = {{0,1},{0,2},{1,3},{3,4},{5,6},},
extra = 'い'},
vertexes = {{19.979223,14.404484},{27.366844,7.981732},{12.815981,-3.929052},{19.678751,14.488131},{9.552747,12.695632},{7.741045,12.226990},{11.633367,22.468502},{24.530077,20.995485},},
segments = {{0,1},{1,2},{0,3},{3,4},{4,5},{6,7},},
extra = 'う'},
vertexes = {{11.845459,22.734930},{23.996603,21.014688},{14.649103,4.632621},{16.971418,5.129214},{17.487276,4.947322},{14.507285,4.962960},{23.036386,13.321495},{25.745020,-4.250383},{25.401197,-4.177313},{21.482224,-1.791855},{21.270229,-1.517595},{6.545588,-3.380069},{13.556804,3.900405},{19.935160,2.857708},{20.049654,2.678982},{23.878271,14.463899},{24.071457,14.385435},{24.066874,14.255095},{22.810688,14.295663},{9.494221,13.194504},{31.132215,-3.694963},{7.712147,13.113530},{6.142260,-3.771199},},
segments = {{0,1},{2,3},{3,4},{2,5},{5,6},{7,8},{8,9},{9,10},{11,12},{2,12},{4,13},{13,14},{15,16},{16,17},{15,18},{18,19},{6,17},{7,20},{19,21},{10,14},{11,22},},
extra = 'え'},
vertexes = {{22.267284,9.531499},{29.630178,3.761366},{10.874977,-3.721622},{5.191813,0.735505},{12.627889,7.984749},{12.821428,8.442077},{21.897764,9.621556},{10.975196,-3.708174},{22.697779,-3.310127},{12.862653,-1.159153},{12.978863,-0.800083},{12.847743,7.899513},{12.921349,16.509119},{20.704323,17.995245},{8.993105,16.357792},{5.520632,16.555235},{12.821429,9.994866},{12.822178,10.114740},{13.052977,22.100573},{19.480671,-3.588937},{13.050425,22.201050},{13.060905,23.272497},{32.300133,14.688870},{25.978262,19.073385},},
segments = {{0,1},{2,3},{3,4},{4,5},{0,6},{2,7},{1,8},{7,9},{9,10},{6,11},{12,13},{5,11},{12,14},{14,15},{16,17},{12,17},{5,16},{10,11},{12,18},{8,19},{18,20},{20,21},{22,23},},
extra = 'お'},
vertexes = {{18.120384,15.597982},{18.375599,15.498961},{22.822330,10.838895},{22.917664,10.537648},{20.991909,-1.464536},{17.010727,-3.800249},{16.714897,-3.854010},{12.857684,15.226841},{12.789864,15.374353},{12.649285,15.238130},{6.116187,14.677604},{5.231770,-3.491249},{4.315544,14.559376},{13.556150,-3.393097},{13.815834,22.218866},{13.900898,22.739862},{32.769341,7.522436},{27.043892,18.383665},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{0,7},{8,9},{9,10},{7,8},{7,11},{3,4},{10,12},{6,13},{8,14},{14,15},{16,17},},
extra = 'か'},
vertexes = {{17.472210,15.543995},{17.736643,15.441899},{22.227646,10.771925},{22.312977,10.502419},{12.179329,15.299390},{12.042511,15.166733},{5.509748,14.606236},{20.333344,-1.531091},{16.368555,-3.859720},{16.100445,-3.909473},{4.623589,-3.563111},{3.689406,14.488205},{12.965481,-3.449952},{13.207820,22.174343},{13.287543,22.691620},{32.158554,7.163993},{26.407795,17.968050},{29.704084,19.917770},{27.518547,23.542849},{33.551132,21.266338},{31.289143,24.882927},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{7,8},{8,9},{0,4},{4,10},{3,7},{6,11},{9,12},{4,13},{13,14},{15,16},{17,18},{19,20},},
extra = 'が'},
vertexes = {{26.425728,4.515362},{26.399328,4.080719},{26.154009,3.971870},{19.937887,4.797175},{7.655557,18.889570},{19.827429,18.605253},{19.929861,18.529669},{6.941889,11.678095},{22.354542,11.676257},{19.209621,21.362164},{25.765753,5.465681},{19.932903,18.636776},{27.300140,20.180254},{21.175991,14.836229},{29.461720,13.192960},{18.782911,23.009090},{17.417042,-4.451905},{8.115275,0.903132},{7.977695,1.289521},{17.851452,-4.551503},{9.026786,4.583962},{24.885498,-3.969578},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{7,8},{5,9},{8,10},{5,11},{11,12},{8,13},{6,13},{0,10},{8,14},{9,15},{16,17},{17,18},{16,19},{18,20},{19,21},},
extra = 'き'},
vertexes = {{28.724497,19.560833},{26.495314,23.351595},{32.489632,20.909077},{30.164328,24.672607},{24.965839,4.437602},{24.941950,4.004630},{24.675293,3.884540},{18.491518,4.705550},{5.457860,11.572037},{20.878880,11.587485},{24.302683,5.392502},{18.407246,18.553501},{6.192424,18.816957},{27.999472,13.088822},{19.717501,14.731173},{19.677650,14.842511},{25.513041,20.035500},{17.745930,21.281967},{17.319635,22.921831},{15.956057,-4.543286},{6.670537,0.802397},{6.521141,1.220137},{16.382837,-4.641135},{7.563012,4.496533},{23.438862,-4.057391},},
segments = {{0,1},{2,3},{4,5},{5,6},{6,7},{8,9},{9,10},{11,12},{9,13},{9,14},{14,15},{11,15},{4,10},{11,16},{11,17},{17,18},{19,20},{20,21},{19,22},{21,23},{22,24},},
extra = 'ぎ'},
vertexes = {{11.030896,6.914519},{11.036980,12.321630},{11.190423,12.634949},{21.823874,21.589161},{22.387602,-3.088486},{23.872927,-4.514144},{22.884319,22.706509},},
segments = {{0,1},{1,2},{2,3},{0,4},{4,5},{3,6},},
extra = 'く'},
vertexes = {{25.095524,2.600421},{21.129433,-2.919639},{19.679295,-4.284575},{19.270550,-4.612356},{25.772177,22.514128},{25.507160,22.747828},{26.000906,22.731796},{26.015831,12.903895},{25.396210,3.534237},{26.017857,14.774673},{29.957901,15.200633},{25.885843,19.220583},{22.761553,14.656985},{20.361250,14.625053},{17.264629,14.718650},{26.017857,13.428572},{17.110403,14.726427},{15.296199,14.883944},{25.803602,21.621988},{32.016548,15.564083},{30.146479,15.226719},{7.189495,-3.235230},{7.530250,-3.493872},{7.113441,-2.735098},{6.825931,-2.725609},{6.312402,0.711255},{8.775925,3.265808},{9.601000,5.779572},{7.422562,-1.211944},{8.485856,2.345190},{7.227134,-2.081792},{5.802553,7.050283},{5.825890,11.096892},{6.273028,15.081306},{7.132530,-2.930940},{7.357440,22.191572},{7.500021,22.292437},{7.175368,21.157909},},
segments = {{0,1},{1,2},{2,3},{4,5},{4,6},{7,8},{0,8},{9,10},{9,11},{9,12},{13,14},{12,13},{9,15},{7,15},{14,16},{16,17},{11,18},{19,20},{10,20},{4,18},{21,22},{23,24},{24,25},{26,27},{28,29},{26,29},{28,30},{31,32},{32,33},{23,30},{21,34},{23,34},{35,36},{25,31},{33,37},{35,37},},
extra = 'け'},
vertexes = {{26.290472,19.596128},{18.001812,19.178490},{9.674006,19.564167},{17.453962,-3.503145},{7.752193,1.966203},{7.588097,2.327073},{17.840199,-3.583987},{8.185452,5.791725},{28.707663,-2.390865},},
segments = {{0,1},{1,2},{3,4},{4,5},{3,6},{5,7},{6,8},},
extra = 'こ'},
vertexes = {{6.919888,16.914423},{21.355890,16.700191},{27.178816,6.274464},{27.156252,5.953521},{26.993761,5.880359},{20.133743,6.581434},{26.376034,7.439117},{29.561152,18.405500},{21.461460,16.734877},{19.990519,21.579819},{19.585840,22.980619},{17.577946,-4.200531},{8.217048,1.668269},{8.040488,2.178305},{17.865244,-4.271393},{9.315024,6.267335},{25.796291,-3.548881},},
segments = {{0,1},{2,3},{3,4},{4,5},{2,6},{1,6},{7,8},{1,8},{1,9},{9,10},{11,12},{12,13},{11,14},{13,15},{14,16},},
extra = 'さ'},
vertexes = {{17.127586,-4.566358},{10.217438,1.642262},{9.885230,2.426687},{17.228001,-4.578071},{30.132103,2.475218},{10.286351,20.636892},{10.296307,22.443741},},
segments = {{0,1},{1,2},{0,3},{3,4},{2,5},{5,6},},
extra = 'し'},
vertexes = {{23.680286,14.957905},{21.089048,19.335756},{28.274508,16.769346},{25.612171,21.070200},{16.734293,-4.851746},{9.822797,1.392546},{9.492345,2.175394},{16.835379,-4.863552},{29.740253,2.223515},{9.893495,20.386892},{9.904375,22.176407},},
segments = {{0,1},{2,3},{4,5},{5,6},{4,7},{7,8},{6,9},{9,10},},
extra = 'じ'},
vertexes = {{21.307613,5.980107},{22.013254,5.513914},{19.790081,0.519957},{17.907585,-1.401492},{12.710167,-4.269861},{20.789955,23.037388},{20.451624,23.348589},{20.441751,4.654999},{18.614935,3.503070},{13.589353,11.451862},{13.696956,11.562092},{17.080347,12.994945},{17.185957,12.998997},{17.181116,3.018817},{17.021290,3.029800},{18.456287,12.712626},{12.134626,7.891754},{13.619983,4.263144},{20.972450,23.211361},{20.825052,18.408676},{11.425385,18.132856},{21.668264,9.149678},{21.762316,8.845243},{21.623224,7.098486},{11.111093,18.120060},{29.194748,18.323748},{32.169315,18.266476},{22.930611,18.357130},{22.316965,18.357143},{4.539756,17.826862},{20.894665,11.758650},{20.863169,14.231189},{20.856426,15.104918},{20.639353,11.585410},{20.073542,12.100930},{20.812531,20.935760},{20.803539,22.247099},{20.758299,11.124419},},
segments = {{0,1},{1,2},{2,3},{3,4},{5,6},{0,7},{7,8},{9,10},{10,11},{11,12},{8,13},{13,14},{12,15},{9,16},{14,17},{5,18},{19,20},{21,22},{22,23},{20,24},{16,17},{25,26},{25,27},{19,28},{27,28},{24,29},{30,31},{31,32},{19,32},{30,33},{15,34},{33,34},{19,35},{35,36},{21,37},{5,36},{33,37},{0,23},},
extra = 'す'},
vertexes = {{18.070362,-3.191877},{10.943207,2.925178},{10.731400,3.386751},{18.618406,-3.372408},{22.376305,4.990297},{22.228914,4.952495},{19.108316,5.330101},{24.341061,6.421584},{24.915638,14.446370},{10.712664,13.091918},{10.709572,13.210691},{5.107924,12.569635},{30.337156,14.766120},{24.910788,20.958181},{24.900051,22.317307},{10.749952,19.671206},{27.919720,-2.759040},{10.728105,21.164131},{2.851311,12.369680},{31.877615,14.800955},},
segments = {{0,1},{1,2},{0,3},{4,5},{5,6},{4,7},{7,8},{8,9},{9,10},{9,11},{8,12},{8,13},{2,9},{13,14},{10,15},{3,16},{15,17},{11,18},{12,19},},
extra = 'せ'},
vertexes = {{25.345304,-3.340661},{18.152851,0.759669},{17.976946,1.136539},{25.670786,-3.413269},{18.342827,3.677845},{31.282946,-2.922295},{20.435434,18.186556},{12.934669,16.910685},{7.957143,16.697809},{4.703174,16.849928},{11.568384,11.560610},{11.529680,11.428369},{6.194057,-3.591421},{13.707410,21.396027},{13.725994,21.544096},{13.922873,22.936186},{25.606592,12.372214},{25.718584,12.372720},{30.830694,12.085498},{20.155098,12.097595},},
segments = {{0,1},{1,2},{0,3},{2,4},{3,5},{6,7},{7,8},{8,9},{7,10},{10,11},{11,12},{7,13},{13,14},{14,15},{16,17},{17,18},{16,19},},
extra = 'た'},
vertexes = {{24.273876,-3.912089},{17.081421,0.188241},{16.903669,0.569069},{24.599358,-3.984697},{17.255337,3.092433},{30.211519,-3.493724},{19.364006,17.615128},{11.863238,16.339256},{11.728485,16.342863},{6.885869,16.126400},{3.631744,16.278498},{10.496635,10.989274},{10.459358,10.860054},{5.122628,-4.162850},{12.635541,20.820902},{12.654530,20.972675},{12.853198,22.381384},{24.532789,11.800776},{24.647156,11.801291},{29.759266,11.514070},{19.099033,11.542407},{28.694618,17.582502},{26.492256,21.235485},{32.541893,18.931255},{30.262663,22.575409},},
segments = {{0,1},{1,2},{0,3},{2,4},{3,5},{6,7},{7,8},{8,9},{9,10},{11,12},{12,13},{7,11},{7,14},{14,15},{15,16},{17,18},{18,19},{17,20},{21,22},{23,24},},
extra = 'だ'},
vertexes = {{28.814001,3.972480},{28.787596,3.699196},{12.526191,-3.560546},{21.244503,9.761095},{21.107603,9.780800},{9.429364,5.525229},{8.958449,5.361616},{12.527400,17.469496},{13.104554,21.115391},{26.922031,19.129679},{10.665657,17.535715},{5.092629,17.918797},{13.328256,22.769997},{9.070286,5.250966},{8.584041,4.243190},},
segments = {{0,1},{1,2},{0,3},{3,4},{4,5},{6,7},{7,8},{7,9},{10,11},{7,10},{8,12},{13,14},{5,13},{6,13},},
extra = 'ち'},
vertexes = {{29.005930,6.243228},{28.999493,6.139614},{14.598588,-3.024962},{21.730135,12.638248},{21.426840,12.707769},{9.433196,9.569057},{7.537226,9.047345},},
segments = {{0,1},{1,2},{0,3},{3,4},{4,5},{5,6},},
extra = 'っ'},
vertexes = {{14.999486,6.770780},{14.972676,6.913444},{23.273655,19.729174},{27.534187,-3.332922},{22.169569,20.148838},{22.969927,20.222490},{6.396190,18.460773},{23.852140,20.052145},{30.510824,20.556246},{4.452740,18.287403},},
segments = {{0,1},{1,2},{0,3},{4,5},{2,5},{4,6},{7,8},{6,9},{2,7},},
extra = 'て'},
vertexes = {{14.679099,6.484120},{14.652086,6.628700},{22.991655,19.446999},{27.222748,-3.629566},{21.849174,19.861097},{22.689922,19.938360},{6.109946,18.157103},{23.567087,19.767431},{30.224987,20.270645},{4.133657,17.981497},{27.905453,9.822401},{25.674376,13.603171},{31.891359,11.227882},{29.528522,15.062392},},
segments = {{0,1},{1,2},{0,3},{4,5},{2,5},{4,6},{7,8},{6,9},{2,7},{10,11},{12,13},},
extra = 'で'},
vertexes = {{18.375051,-3.628736},{8.675542,2.263164},{8.639645,2.448463},{14.454690,10.688106},{18.865259,-3.743677},{14.957751,11.144078},{25.981924,17.099382},{27.364176,17.938482},{10.003881,22.083563},{14.972841,11.311696},{28.855568,-2.857771},},
segments = {{0,1},{1,2},{2,3},{0,4},{3,5},{5,6},{6,7},{8,9},{5,9},{4,10},},
extra = 'と'},
vertexes = {{19.428200,18.525812},{13.149340,17.166407},{13.041500,17.182245},{5.326125,2.871444},{7.927386,16.964687},{4.701825,17.075008},{14.416825,23.225376},{12.875448,-0.847468},{12.871853,-0.713736},{18.468536,3.175022},{18.471001,-4.653817},{18.811083,3.259248},{18.577106,-4.649895},{23.590815,2.576162},{23.704859,2.642502},{30.516441,-1.625346},{23.553696,-0.588778},{23.640867,-0.401855},{23.266867,9.705374},{23.241272,12.259859},{31.609425,13.965227},{25.116573,17.829420},},
segments = {{0,1},{1,2},{1,3},{2,4},{4,5},{1,6},{7,8},{8,9},{7,10},{9,11},{10,12},{13,14},{14,15},{12,16},{16,17},{11,13},{13,18},{18,19},{13,17},{20,21},},
extra = 'な'},
vertexes = {{29.767857,18.660713},{17.410713,18.660713},{22.883434,-2.333558},{15.810963,1.731229},{15.624137,2.132091},{23.354853,-2.438541},{16.003689,4.726570},{30.886812,-1.700999},{6.858315,-2.943308},{6.568528,-2.907801},{5.741051,6.391278},{7.081967,-2.007879},{9.590003,5.121357},{6.901574,-4.116530},{6.858000,-3.756225},{5.747199,6.632463},{7.460565,20.685369},{7.476498,20.820223},{7.646402,21.704605},},
segments = {{0,1},{2,3},{3,4},{2,5},{4,6},{5,7},{8,9},{9,10},{11,12},{8,11},{13,14},{8,14},{10,15},{15,16},{16,17},{17,18},},
extra = 'に'},
vertexes = {{18.019135,0.572948},{18.017519,0.678132},{22.570335,4.177823},{22.950140,-3.198602},{23.036615,4.273412},{23.704647,18.004780},{29.662012,9.523954},{29.897005,8.687510},{11.186391,11.018847},{29.731167,2.083886},{29.542444,2.481298},{29.733643,2.379579},{29.411394,2.668034},{10.752398,5.121699},{10.977660,10.671413},{11.056407,11.830307},{11.299150,15.322764},{11.803548,16.872311},{10.995567,11.660901},{11.828100,21.673698},{11.431562,17.184916},{11.004108,11.134641},{29.882999,2.078546},{33.252708,-0.973360},{5.024577,16.338228},{10.785935,-3.326472},{10.749555,4.972922},{3.369816,0.868073},{4.123721,16.267986},{12.463466,17.362167},{10.794214,-4.157340},{11.873610,22.910513},},
segments = {{0,1},{1,2},{0,3},{2,4},{5,6},{6,7},{5,8},{3,9},{10,11},{9,11},{10,12},{4,12},{13,14},{8,14},{15,16},{16,17},{15,18},{19,20},{8,21},{18,21},{9,22},{22,23},{7,12},{17,20},{20,24},{25,26},{13,26},{18,27},{24,28},{17,29},{25,30},{19,31},},
extra = 'ね'},
vertexes = {{31.069386,8.453609},{20.652239,-2.762769},{18.898180,-3.617537},{4.702770,7.267666},{17.934338,20.041510},{18.566080,19.688644},{18.778866,20.070450},{19.205078,20.205574},{31.063921,8.564324},{16.361925,8.892156},{9.546452,-0.997931},{4.649550,6.909361},{16.477108,9.154896},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{7,8},{9,10},{3,11},{10,11},{0,8},{5,6},{9,12},{5,12},},
extra = 'の'},
vertexes = {{14.639811,-0.062698},{14.637467,0.075921},{20.450327,3.970616},{20.388483,-3.884722},{20.941193,4.085423},{20.707188,-3.856737},{32.307323,-1.079879},{25.701887,3.427804},{25.530899,3.746000},{25.479269,3.442008},{25.555655,0.775949},{25.605169,0.894249},{31.635956,16.341991},{25.121119,15.558809},{20.348486,15.482498},{15.297732,15.695086},{25.142649,21.157982},{25.178375,22.283514},{6.526233,-3.057954},{6.254766,-3.024879},{5.384394,6.214849},{6.754215,-2.057398},{9.292836,5.057635},{6.576543,-4.152557},{6.537280,-3.839426},{5.389650,6.450117},{7.158407,21.196106},{7.170103,21.305927},{7.331600,22.251554},},
segments = {{0,1},{1,2},{0,3},{2,4},{3,5},{6,7},{7,8},{4,9},{5,10},{10,11},{12,13},{13,14},{14,15},{9,11},{13,16},{8,13},{8,9},{16,17},{18,19},{19,20},{21,22},{18,21},{23,24},{18,24},{20,25},{25,26},{26,27},{27,28},},
extra = 'は'},
vertexes = {{13.899544,-0.453474},{13.896917,-0.281212},{19.666973,3.597854},{19.601778,-4.243878},{20.154316,3.711838},{19.921408,-4.215248},{31.514221,-1.446395},{24.971695,3.044233},{24.760338,3.439161},{24.697741,3.088590},{24.781521,0.414045},{24.837101,0.546258},{19.558664,15.107903},{24.267931,15.214745},{30.848177,15.982508},{24.392637,20.805037},{14.514553,15.335283},{24.418810,21.917744},{5.997310,-2.420601},{8.510626,4.701569},{5.757329,-3.490971},{5.516356,-3.462460},{4.618143,5.823065},{5.812442,-4.561028},{5.767273,-4.194523},{4.623096,6.090449},{6.372813,20.840097},{6.384596,20.950729},{6.544964,21.877398},{29.912489,19.281851},{28.286045,23.019423},{33.440475,20.385447},{31.793329,24.058233},},
segments = {{0,1},{1,2},{0,3},{2,4},{3,5},{6,7},{7,8},{4,9},{5,10},{10,11},{12,13},{13,14},{13,15},{8,13},{12,16},{9,11},{8,9},{15,17},{18,19},{20,21},{21,22},{18,20},{23,24},{20,24},{22,25},{25,26},{26,27},{27,28},{29,30},{31,32},},
extra = 'ば'},
vertexes = {{13.899544,-0.453474},{13.896917,-0.281212},{19.666973,3.597854},{19.601778,-4.243878},{20.154316,3.711838},{19.921408,-4.215248},{31.514221,-1.446395},{24.971695,3.044233},{24.760338,3.439161},{24.697741,3.088590},{24.781521,0.414045},{24.837101,0.546258},{19.558664,15.107903},{24.267931,15.214745},{30.848177,15.982508},{24.392637,20.805037},{14.514553,15.335283},{24.418810,21.917744},{5.997310,-2.420601},{8.510626,4.701569},{5.757329,-3.490971},{5.516356,-3.462460},{4.618143,5.823065},{5.812442,-4.561028},{5.767273,-4.194523},{4.623096,6.090449},{6.372813,20.840097},{6.384596,20.950729},{6.544964,21.877398},{27.965124,21.964285},{30.961874,24.998419},{34.016254,21.964285},{30.961817,18.950529},},
segments = {{0,1},{1,2},{0,3},{2,4},{3,5},{6,7},{7,8},{4,9},{5,10},{10,11},{12,13},{13,14},{13,15},{8,13},{12,16},{9,11},{8,9},{15,17},{18,19},{20,21},{21,22},{18,20},{23,24},{20,24},{22,25},{25,26},{26,27},{27,28},{29,30},{30,31},{29,32},{31,32},},
extra = 'ぱ'},
vertexes = {{12.360600,15.392558},{12.627881,15.529868},{17.073671,15.706520},{17.196829,15.653716},{23.949862,7.852941},{5.379517,6.761237},{24.175846,7.608305},{32.191601,-0.682645},{5.278448,6.653397},{3.962538,5.282611},},
segments = {{0,1},{1,2},{2,3},{3,4},{0,5},{4,6},{6,7},{5,8},{8,9},},
extra = 'へ'},
vertexes = {{12.040207,14.714386},{12.308342,14.851430},{16.715094,15.027858},{16.840757,14.974195},{23.628286,7.173894},{5.032613,6.072479},{23.854603,6.929058},{31.847134,-1.387064},{3.602719,4.560823},{26.618444,14.471771},{24.043755,18.821667},{31.258343,16.279289},{28.578569,20.572273},},
segments = {{0,1},{1,2},{2,3},{3,4},{0,5},{4,6},{6,7},{5,8},{9,10},{11,12},},
extra = 'べ'},
vertexes = {{14.795270,0.098424},{20.333321,3.730539},{20.448236,-3.731057},{20.693169,3.815831},{24.945974,0.124559},{24.967487,3.304296},{25.090425,3.376439},{32.178562,-1.179270},{25.066696,0.418749},{24.572233,11.878166},{31.578602,12.465977},{15.710802,11.989716},{24.607143,20.250000},{24.440969,20.416174},{16.246004,20.281719},{30.751280,20.758249},{6.563292,-3.107707},{6.293404,-3.075341},{5.420071,6.214921},{6.793535,-2.093094},{9.322505,5.037305},{6.572714,-3.825123},{6.608613,-4.155309},{5.425352,6.450141},{7.156247,20.910686},{7.172065,21.059441},{7.328535,21.951427},},
segments = {{0,1},{0,2},{1,3},{2,4},{5,6},{6,7},{3,5},{5,8},{4,8},{5,9},{9,10},{9,11},{9,12},{12,13},{13,14},{13,15},{16,17},{17,18},{19,20},{16,19},{21,22},{16,21},{18,23},{23,24},{24,25},{25,26},},
extra = 'ほ'},
vertexes = {{7.751106,-0.469148},{14.477050,3.629268},{14.273171,-4.497984},{15.017317,3.755609},{19.077473,-0.642315},{19.311613,-0.145080},{19.222166,3.317901},{19.380352,3.417513},{29.292458,-2.116074},{18.910715,18.179743},{28.902576,19.170752},{16.303431,18.250704},{7.828409,18.881100},{18.905155,18.301271},{18.918003,10.830799},{29.081148,11.776179},{16.015398,10.857404},{7.688114,11.373067},{18.928753,21.746504},{18.910713,12.928572},{18.939468,22.095085},{18.943001,23.108929},},
segments = {{0,1},{0,2},{1,3},{2,4},{4,5},{6,7},{7,8},{9,10},{11,12},{11,13},{3,6},{14,15},{16,17},{14,16},{9,13},{13,18},{6,14},{9,19},{14,19},{18,20},{20,21},{5,6},},
extra = 'ま'},
vertexes = {{16.192366,12.432342},{15.034468,10.960517},{4.063365,2.341130},{4.035816,2.030804},{7.332145,-1.317728},{7.078769,-1.276743},{10.368825,0.456020},{10.112611,0.190320},{15.372820,10.636259},{28.152822,6.722366},{28.466848,6.577796},{28.485586,6.443238},{28.827532,13.440811},{28.717951,11.452333},{28.192461,6.917526},{15.325459,10.535980},{28.075455,6.839236},{20.228535,21.318655},{19.210876,21.187830},{10.730720,20.785635},{9.154441,20.749729},{20.091837,20.751627},{18.926575,-4.545445},{20.341114,21.167059},{32.346348,3.801902},},
segments = {{0,1},{1,2},{2,3},{4,5},{3,5},{6,7},{4,7},{0,8},{9,10},{10,11},{12,13},{13,14},{6,15},{8,15},{14,16},{17,18},{18,19},{19,20},{9,16},{0,21},{11,22},{8,16},{17,23},{11,24},{21,23},},
extra = 'み'},
vertexes = {{8.218220,-1.558426},{8.056313,-1.536784},{4.348915,3.550152},{9.781214,14.236769},{10.034442,14.229377},{21.170103,17.856339},{20.894957,17.554983},{20.279732,17.460150},{30.999674,6.931312},{19.348461,-3.843137},{21.433411,17.763817},{15.281871,3.550658},{21.301531,17.742306},{10.095190,14.389557},{16.089558,5.305086},{15.749981,4.672626},{13.504009,6.504238},{13.236554,7.017956},{8.822772,18.245134},{21.918255,21.154669},{15.154260,3.791620},{21.940483,21.291052},{22.130142,22.592400},{8.204648,20.306551},{17.250954,1.236969},},
segments = {{0,1},{1,2},{2,3},{3,4},{5,6},{6,7},{8,9},{8,10},{0,11},{10,12},{7,13},{5,12},{12,14},{14,15},{4,13},{16,17},{4,17},{13,18},{5,19},{15,20},{16,20},{11,20},{19,21},{21,22},{18,23},{11,24},},
extra = 'め'},
vertexes = {{29.683777,3.036127},{29.623802,2.777474},{19.381466,-4.385321},{19.219952,-4.373150},{12.113626,2.329464},{11.962404,2.707536},{26.299931,9.762356},{14.204090,7.555859},{12.335108,7.581812},{4.463028,8.880735},{21.149973,16.937803},{14.630792,16.608046},{13.424685,16.607143},{5.345955,17.828983},{14.348491,7.558255},{20.881800,7.915423},{13.999250,21.693956},{14.104252,22.846737},},
segments = {{0,1},{1,2},{2,3},{3,4},{4,5},{0,6},{7,8},{8,9},{10,11},{11,12},{12,13},{5,8},{7,14},{8,12},{14,15},{12,16},{16,17},},
extra = 'も'},
vertexes = {{20.398293,19.748894},{16.367876,23.248074},{24.810402,17.631077},{31.223797,12.404670},{24.491772,6.580587},{24.539541,17.685518},{24.121597,6.488750},{11.192102,13.621467},{5.475292,10.885921},{11.139340,13.485198},{20.053082,7.344779},{8.473920,18.693985},{13.130157,9.348521},{17.898670,-4.330008},{7.638795,20.065495},{4.007794,10.291744},},
segments = {{0,1},{2,3},{3,4},{2,5},{4,6},{5,7},{8,9},{6,10},{7,9},{7,11},{12,13},{9,12},{11,14},{8,15},},
extra = 'や'},
vertexes = {{7.879050,-1.649219},{14.128134,1.964728},{13.763846,-5.143334},{14.575296,2.068131},{17.769770,-1.721782},{17.759975,1.792139},{17.918510,1.889868},{26.602425,-3.081163},{17.654781,1.812874},{17.853773,-1.536990},{17.482143,11.395630},{26.806688,11.983810},{17.483780,9.127513},{17.482143,9.227966},{17.481941,15.356346},{17.492828,16.933262},},
segments = {{0,1},{0,2},{1,3},{2,4},{5,6},{6,7},{3,8},{4,9},{5,8},{10,11},{5,12},{12,13},{10,13},{10,14},{14,15},{5,9},},
extra = 'ょ'},
vertexes = {{5.833804,-0.214193},{13.183583,4.200802},{12.946973,-4.457026},{13.664106,4.313050},{18.001417,-0.104136},{17.976025,3.911219},{18.121784,4.000661},{28.672318,-1.983579},{18.069206,0.046442},{17.625000,15.377008},{28.591732,16.036669},{17.625488,13.520226},{17.625000,22.674294},{17.625000,20.570072},},
segments = {{0,1},{0,2},{1,3},{2,4},{5,6},{6,7},{3,5},{4,8},{9,10},{5,11},{12,13},{9,13},{9,11},{5,8},},
extra = 'よ'},
vertexes = {{12.657087,22.493431},{24.415274,20.092203},{28.975126,4.394443},{28.961119,4.252785},{12.274847,-3.571946},{21.345215,10.499337},{21.193151,10.520348},{8.886025,5.370291},{8.219745,4.792730},{7.930894,5.016725},{9.497709,16.611675},{8.057733,4.314936},},
segments = {{0,1},{2,3},{3,4},{2,5},{5,6},{6,7},{8,9},{9,10},{7,8},{8,11},},
extra = 'ら'},
vertexes = {{9.496587,10.280597},{19.892038,21.143311},{26.811483,10.060253},{26.783976,9.821164},{13.200698,-3.946361},{8.867064,10.593595},{10.210438,21.150690},{9.149644,9.422957},{9.304179,5.153685},{10.439522,22.924868},{9.215667,9.622060},},
segments = {{0,1},{1,2},{2,3},{3,4},{0,5},{5,6},{7,8},{6,9},{7,10},{0,10},},
extra = 'り'},
vertexes = {{26.099413,-2.043805},{22.819374,-3.521955},{22.245802,-3.257893},{22.036058,-3.702946},{19.786320,-4.158931},{29.221716,3.865328},{27.321871,-0.677425},{18.201447,-4.410897},{12.804589,1.630063},{13.072098,1.859266},{15.843528,2.785435},{20.156708,1.097446},{24.814566,21.491077},{25.186010,21.337967},{25.175314,21.151838},{17.936728,-4.384717},{13.670824,-3.414837},{13.311236,-3.162150},{20.342438,0.920992},{17.444237,10.783861},{19.993877,11.163188},{20.159979,11.143688},{26.516056,9.124861},{26.779835,8.899956},{11.728773,-0.576257},{19.527012,16.367714},{19.420290,16.276304},{14.994858,12.518497},{24.114004,20.284479},{11.304116,9.403408},{25.037443,21.041958},{23.716045,21.386786},{17.350126,21.097893},{17.050539,21.087471},{11.007260,20.875517},{11.406919,9.199853},{24.698654,21.475700},{9.957357,20.835735},{12.023335,9.504411},{9.808937,20.833609},{10.555636,8.501109},{5.880779,4.660976},},
segments = {{0,1},{1,2},{2,3},{3,4},{5,6},{0,6},{4,7},{8,9},{9,10},{10,11},{12,13},{13,14},{15,16},{16,17},{11,18},{19,20},{20,21},{21,22},{22,23},{8,24},{17,24},{25,26},{26,27},{25,28},{27,29},{7,15},{28,30},{31,32},{32,33},{33,34},{29,35},{5,23},{31,36},{2,18},{14,30},{34,37},{12,36},{35,38},{19,38},{37,39},{40,41},{35,40},},
extra = 'る'},
vertexes = {{11.151929,10.705440},{22.945766,17.846930},{23.068172,17.830666},{28.498417,-2.977677},{28.374853,-2.957682},{25.544994,0.211415},{26.783123,14.173305},{26.891649,13.877559},{11.808947,16.900785},{11.413996,17.227537},{11.821394,21.680855},{10.752050,5.121524},{10.952163,10.360795},{10.974709,10.813752},{11.021441,11.576122},{33.723320,-0.268730},{11.298685,15.322437},{11.047498,11.832861},{25.506586,0.326941},{5.023360,16.355909},{10.785935,-3.326472},{10.749564,4.970772},{3.381808,0.884406},{4.107008,16.284460},{12.469093,17.383366},{10.794214,-4.157340},{11.860865,22.905258},},
segments = {{0,1},{1,2},{3,4},{4,5},{2,6},{6,7},{8,9},{9,10},{11,12},{0,12},{0,13},{13,14},{3,15},{16,17},{14,17},{5,18},{8,16},{9,19},{20,21},{11,21},{7,18},{14,22},{19,23},{8,24},{20,25},{10,26},},
extra = 'れ'},
vertexes = {{28.942898,4.177302},{28.929754,4.041007},{12.450541,-3.807407},{20.144472,11.214972},{11.776767,8.285195},{24.516994,21.196318},{24.854582,21.049561},{24.836691,20.818909},{23.295357,21.064974},{10.869839,20.606272},{11.277845,9.314742},{24.312981,20.420135},{9.598722,20.565992},{6.025176,4.409469},},
segments = {{0,1},{1,2},{0,3},{3,4},{5,6},{6,7},{5,8},{8,9},{4,10},{10,11},{7,11},{9,12},{4,13},},
extra = 'ろ'},
vertexes = {{23.625746,16.156826},{31.932066,8.341796},{20.326717,-2.128577},{11.155307,10.658956},{10.752079,5.121523},{10.953170,10.357630},{11.055975,11.830462},{11.300304,15.357901},{11.788710,16.858316},{10.984418,10.778306},{11.032875,11.609682},{11.828734,21.680872},{11.431562,17.184916},{5.024577,16.338228},{10.785935,-3.326472},{10.749563,4.970944},{3.393299,0.876765},{12.466653,17.374929},{4.123721,16.267986},{10.794214,-4.157340},{11.864286,22.901886},},
segments = {{0,1},{1,2},{0,3},{4,5},{3,5},{6,7},{7,8},{3,9},{9,10},{6,10},{11,12},{8,12},{12,13},{14,15},{4,15},{10,16},{8,17},{13,18},{14,19},{11,20},},
extra = 'わ'},
vertexes = {{19.274519,-4.397793},{11.375673,-0.144133},{19.080774,8.003734},{19.358650,8.207980},{19.614511,8.046835},{8.114439,9.520137},{15.318267,12.132945},{15.564629,12.086276},{7.590684,9.273904},{13.719286,18.569593},{13.877849,18.658714},{20.206188,8.385221},{13.665124,18.731092},{19.523245,-4.454137},{25.225563,19.703827},{28.244917,11.943917},{19.608047,1.413856},{10.266340,18.643480},{5.289206,18.869110},{14.726471,23.163029},{28.007566,-3.834329},{29.805910,12.615402},{5.343034,6.488586},},
segments = {{0,1},{2,3},{3,4},{1,2},{5,6},{6,7},{8,9},{9,10},{4,11},{7,11},{9,12},{0,13},{10,14},{11,15},{4,16},{12,17},{17,18},{12,19},{13,20},{15,21},{5,8},{8,22},},
extra = 'を'},
vertexes = {{32.138256,4.398750},{24.113022,-3.986569},{23.802433,-3.993004},{9.835517,6.045095},{16.072599,9.879898},{16.505148,9.810474},{9.259859,6.632949},{16.661684,20.671463},{4.512930,-3.766733},{7.818449,3.584872},{19.690012,6.677102},{19.860905,6.271094},{20.115902,-0.658406},{19.978451,-0.354043},{16.929815,21.204062},{17.377575,22.028811},},
segments = {{0,1},{1,2},{3,4},{4,5},{3,6},{6,7},{8,9},{3,9},{5,10},{10,11},{2,12},{12,13},{11,13},{7,14},{14,15},},
extra = 'ん'},
vertexes = {{31.264479,20.266224},{31.726204,20.079119},{31.425617,19.703775},{22.866310,10.654076},{29.865070,20.196428},{8.555379,20.196428},{5.709382,20.247904},{17.100307,13.177612},{9.919244,-2.203755},{8.412820,-3.686494},{17.413052,14.696428},},
segments = {{0,1},{1,2},{2,3},{0,4},{4,5},{5,6},{7,8},{8,9},{7,10},},
extra = 'ア'},
vertexes = {{18.205999,9.446636},{18.262966,9.570498},{25.823612,15.974543},{18.250000,-3.911672},{18.239254,-5.530818},{6.049847,4.160817},},
segments = {{0,1},{1,2},{0,3},{3,4},{0,5},},
extra = 'ィ'},
vertexes = {{19.642288,14.311255},{28.759687,22.042044},{19.625000,14.196267},{19.625000,-1.556279},{19.636848,-3.767131},{4.968847,7.845739},},
segments = {{0,1},{0,2},{2,3},{3,4},{0,5},},
extra = 'イ'},
vertexes = {{25.682425,4.966180},{14.688076,-2.971861},{13.171440,-3.673689},{26.072996,5.498586},{17.464287,17.392857},{8.511383,17.392857},{6.367721,17.453709},{29.452631,17.501402},{27.585546,17.392857},{17.607143,17.392857},{29.767971,17.410526},{29.820923,17.265789},{6.392857,15.875736},{6.392857,9.509980},{6.400185,8.629459},{17.535496,21.999954},{17.545212,23.269262},{29.532400,16.239975},},
segments = {{0,1},{1,2},{0,3},{4,5},{5,6},{7,8},{8,9},{4,9},{7,10},{10,11},{6,12},{12,13},{13,14},{4,15},{15,16},{3,17},{11,17},},
extra = 'ウ'},
vertexes = {{17.767857,12.910714},{26.191555,12.964286},{9.664969,12.964286},{27.624483,12.974978},{8.337809,12.974275},{17.785715,-2.857143},{27.835825,-2.857143},{8.051145,-2.857245},{6.659904,-2.846721},{29.092405,-2.847199},},
segments = {{0,1},{0,2},{1,3},{2,4},{5,6},{5,7},{7,8},{6,9},{0,5},},
extra = 'ェ'},
vertexes = {{8.089978,18.214287},{17.678574,18.214287},{17.785713,18.214287},{27.837957,18.214287},{29.739477,18.225866},{6.294618,18.225624},{29.803682,-1.125000},{17.767857,-1.125000},{6.126203,-1.125000},{4.217645,-1.102118},{31.500504,-1.103128},},
segments = {{0,1},{2,3},{1,2},{3,4},{0,5},{6,7},{7,8},{8,9},{6,10},{1,7},},
extra = 'エ'},
vertexes = {{22.079927,11.339286},{22.079927,11.124914},{21.790293,10.481801},{22.009146,-3.508262},{20.474831,-5.005514},{16.569910,-4.773351},{21.883881,11.339286},{9.695221,11.339286},{28.450262,11.339286},{29.592182,11.348845},{8.271194,11.349400},{21.785526,15.554044},{21.767813,16.640530},{8.136627,-1.285218},},
segments = {{0,1},{1,2},{3,4},{4,5},{0,6},{6,7},{0,8},{8,9},{7,10},{6,11},{2,3},{11,12},{2,13},},
extra = 'ォ'},
vertexes = {{22.262922,16.107143},{22.262922,15.907548},{21.954702,15.221544},{22.214743,-1.921837},{20.250587,-3.744505},{20.021576,-3.818963},{15.766273,-3.560219},{22.086599,16.107143},{7.479106,16.107143},{29.267384,16.107960},{5.534942,16.118803},{30.945101,16.129814},{22.062813,15.173111},{21.963871,20.986858},{21.933735,22.542345},{5.057429,0.547516},},
segments = {{0,1},{1,2},{3,4},{4,5},{5,6},{0,7},{7,8},{0,9},{8,10},{9,11},{2,12},{3,12},{7,13},{13,14},{2,15},},
extra = 'オ'},
vertexes = {{16.558865,16.126200},{7.692712,-1.233671},{5.884023,-3.260618},{28.631689,16.244368},{29.098230,16.136768},{29.199053,15.951632},{27.006628,-1.725417},{24.256269,-3.227539},{19.667377,-3.013170},{26.808725,16.196428},{16.282366,16.196428},{8.523335,16.196428},{5.717341,16.209391},{29.073383,14.939575},{16.534634,21.009007},{16.524546,22.722883},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{7,8},{3,9},{0,9},{0,10},{10,11},{11,12},{6,13},{10,14},{14,15},{5,13},},
extra = 'カ'},
vertexes = {{28.446022,19.083317},{26.276628,22.698935},{32.257481,20.432016},{30.011463,24.038895},{15.843955,15.733701},{6.977407,-1.661247},{5.169219,-3.689173},{27.915472,15.849286},{28.377079,15.737825},{28.484238,15.536158},{26.291857,-2.122655},{23.547472,-3.653734},{26.101467,15.785714},{15.561683,15.812786},{7.805262,15.785714},{5.011046,15.798547},{18.938477,-3.425706},{28.356991,14.511396},{15.820329,20.580050},{15.810180,22.329250},},
segments = {{0,1},{2,3},{4,5},{5,6},{7,8},{8,9},{10,11},{7,12},{4,12},{13,14},{4,13},{14,15},{11,16},{10,17},{13,18},{18,19},{9,17},},
extra = 'ガ'},
vertexes = {{7.291100,4.782232},{18.405670,6.565100},{28.746933,8.270353},{16.474833,16.320780},{7.225203,14.891645},{15.478139,21.322855},{20.108458,-1.899702},{26.327242,17.908951},{30.620749,8.633653},{15.206994,22.610502},{27.486071,18.134640},{7.048285,4.738447},{5.535975,14.656903},{20.599405,-4.023778},{5.347319,4.476721},},
segments = {{0,1},{1,2},{3,4},{3,5},{1,6},{1,3},{3,7},{2,8},{5,9},{7,10},{0,11},{4,12},{6,13},{11,14},},
extra = 'キ'},
vertexes = {{28.479462,20.214411},{26.311817,23.840109},{32.320442,21.564089},{30.080458,25.182493},{6.543665,4.155251},{17.653292,5.959311},{27.995836,7.660186},{15.740685,15.698456},{14.726511,20.706905},{6.477446,14.264408},{25.613882,17.304785},{19.391224,-2.510401},{6.327399,4.115548},{4.626250,3.862574},{29.914732,8.017795},{14.467708,21.993896},{26.753584,17.527498},{19.860926,-4.649718},{4.827826,14.045095},},
segments = {{0,1},{2,3},{4,5},{5,6},{7,8},{7,9},{5,7},{7,10},{5,11},{4,12},{12,13},{6,14},{8,15},{10,16},{11,17},{9,18},},
extra = 'ギ'},
vertexes = {{28.740347,18.354862},{29.364197,18.187595},{29.409256,18.036182},{27.135611,18.232143},{14.457808,18.232143},{22.824839,4.986773},{22.657064,4.796740},{9.544913,-3.777533},{29.069620,17.280613},{14.068645,18.576838},{16.344912,21.812965},{16.241350,21.584902},{16.891148,23.055393},{5.627136,9.818971},},
segments = {{0,1},{1,2},{3,4},{0,3},{5,6},{6,7},{2,8},{5,8},{4,9},{10,11},{9,11},{10,12},{9,13},},
extra = 'ク'},
vertexes = {{28.910309,19.619030},{26.740915,23.234650},{32.721767,20.967731},{30.475748,24.574610},{27.088785,17.461338},{27.711689,17.288805},{27.760124,17.120993},{25.492754,17.339287},{12.859336,17.339287},{12.782344,17.470135},{21.181980,4.093916},{21.014734,3.904479},{7.892157,-4.693420},{27.428497,16.391167},{14.694568,20.882122},{14.605515,20.685907},{12.469942,17.708216},{15.248221,22.143972},{3.984182,8.891462},},
segments = {{0,1},{2,3},{4,5},{5,6},{7,8},{8,9},{4,7},{10,11},{11,12},{6,13},{10,13},{14,15},{15,16},{14,17},{9,16},{16,18},},
extra = 'グ'},
vertexes = {{22.200697,15.995016},{12.970934,-2.486484},{11.724428,-3.765486},{10.357018,16.035713},{10.287489,16.135845},{29.367289,16.035713},{31.521957,16.071953},{12.302081,21.464851},{12.234336,21.211243},{10.147388,15.908153},{4.463419,8.804423},{12.579191,22.580540},},
segments = {{0,1},{1,2},{0,3},{3,4},{0,5},{5,6},{7,8},{4,8},{3,9},{9,10},{7,11},},
extra = 'ケ'},
vertexes = {{28.803165,19.261887},{26.633772,22.877506},{32.614628,20.610588},{30.368605,24.217468},{21.584269,15.368923},{12.329510,-3.130676},{11.082536,-4.408393},{9.710317,15.392858},{28.724430,15.392858},{30.890713,15.417215},{11.658776,20.785461},{11.591219,20.532747},{9.516846,15.257958},{3.816643,8.138636},{11.940082,21.935516},},
segments = {{0,1},{2,3},{4,5},{5,6},{4,7},{4,8},{8,9},{10,11},{7,11},{7,12},{12,13},{10,14},},
extra = 'ゲ'},
vertexes = {{28.742161,18.885017},{27.399652,18.875000},{10.093753,18.875000},{7.477056,18.900139},{28.767857,-1.017857},{9.700895,-1.035714},{7.030724,-1.010544},{28.785076,-3.035714},{28.767857,17.406773},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{4,7},{4,8},{0,8},},
extra = 'コ'},
vertexes = {{27.795349,20.852251},{25.671606,24.330626},{32.160915,21.852634},{30.028473,25.264576},{28.152893,17.867178},{26.828192,17.857143},{9.482500,17.857143},{6.865001,17.869585},{28.178572,-2.071428},{28.195890,-4.053464},{9.048887,-2.072076},{28.178572,16.370796},{6.423581,-2.046258},},
segments = {{0,1},{2,3},{4,5},{5,6},{6,7},{8,9},{8,10},{8,11},{4,11},{10,12},},
extra = 'ゴ'},
vertexes = {{24.232143,13.018680},{24.048769,12.301827},{14.994694,-3.642824},{24.232143,14.946428},{29.837830,14.946428},{5.976986,14.946283},{11.232142,14.946428},{3.582993,14.971438},{31.710405,14.969436},{11.250000,5.807851},{11.250000,7.728236},{11.248833,21.064997},{11.249454,22.243750},{24.232141,20.738554},{24.232143,22.393978},},
segments = {{0,1},{1,2},{3,4},{5,6},{3,6},{5,7},{4,8},{9,10},{6,10},{6,11},{11,12},{0,3},{3,13},{13,14},},
extra = 'サ'},
vertexes = {{29.284704,18.347155},{27.629425,22.111290},{32.787762,19.454500},{31.126198,23.146593},{23.535713,12.334817},{23.355156,11.626732},{14.303592,-4.311611},{23.535713,14.267857},{10.589286,14.267857},{29.123341,14.267857},{5.298415,14.267712},{2.904421,14.292868},{31.031237,14.291021},{10.570261,20.386425},{10.571628,7.044226},{23.535713,21.711906},{23.535713,20.065445},{10.548329,5.129211},{10.570882,21.565180},},
segments = {{0,1},{2,3},{4,5},{5,6},{7,8},{7,9},{8,10},{10,11},{9,12},{8,13},{8,14},{15,16},{7,16},{4,7},{14,17},{13,18},},
extra = 'ザ'},
vertexes = {{16.780174,17.691772},{10.835536,21.683420},{30.945074,12.814722},{18.344484,0.751723},{7.470472,-3.246809},{11.574964,9.987645},{5.559032,13.707082},},
segments = {{0,1},{2,3},{3,4},{5,6},},
extra = 'シ'},
vertexes = {{27.561081,16.942558},{24.993906,21.243969},{32.154957,18.684469},{29.506498,22.930229},{16.376524,17.365738},{10.431326,21.357576},{30.539927,12.498915},{17.921906,0.419465},{7.068031,-3.565398},{11.172576,9.661147},{5.139927,13.390921},},
segments = {{0,1},{2,3},{4,5},{6,7},{7,8},{9,10},},
extra = 'ジ'},
vertexes = {{19.816881,7.496025},{30.170780,-3.197289},{26.383547,19.624977},{26.658310,19.529739},{10.118344,19.535606},{24.653202,19.535713},{7.895602,19.547791},{26.398094,18.992395},{19.537249,7.316281},{5.624959,-2.969573},},
segments = {{0,1},{2,3},{4,5},{2,5},{4,6},{3,7},{0,7},{0,8},{8,9},},
extra = 'ス'},
vertexes = {{28.660309,20.119030},{26.490915,23.734650},{32.543198,21.396301},{30.297176,25.003181},{25.669260,19.124977},{25.945667,19.029171},{19.004160,7.021076},{19.173754,7.007901},{29.456549,-3.696085},{9.399161,19.035500},{23.938915,19.035715},{7.192688,19.059673},{25.684748,18.492630},{18.833706,6.842343},{4.910784,-3.468348},},
segments = {{0,1},{2,3},{4,5},{6,7},{7,8},{9,10},{4,10},{9,11},{5,12},{6,12},{6,13},{13,14},},
extra = 'ズ'},
vertexes = {{18.584599,-3.287298},{12.523623,0.576231},{12.303572,0.987399},{29.611383,16.568581},{30.038506,16.467321},{29.706295,15.919829},{22.845215,6.344100},{18.703573,-3.317749},{12.303572,12.988945},{3.574573,11.330947},{28.519569,16.265091},{28.815283,-2.541492},{12.303390,20.463114},{12.314439,22.217276},},
segments = {{0,1},{1,2},{3,4},{4,5},{5,6},{0,7},{8,9},{3,10},{8,10},{7,11},{2,8},{8,12},{12,13},},
extra = 'セ'},
vertexes = {{23.584797,6.993579},{23.480822,6.844841},{11.567482,-3.191635},{28.225084,19.315071},{28.296537,19.619122},{28.440252,20.440756},{11.327639,11.471087},{6.422631,19.754551},},
segments = {{0,1},{1,2},{0,3},{3,4},{4,5},{6,7},},
extra = 'ソ'},
vertexes = {{27.390724,17.425627},{27.143782,16.838099},{10.863297,-3.741135},{27.524597,18.038301},{10.756210,10.756803},{5.851202,19.040266},{27.840534,20.865849},{25.733772,24.316412},{32.223179,21.838774},{30.073389,25.278477},},
segments = {{0,1},{1,2},{0,3},{4,5},{6,7},{8,9},},
extra = 'ゾ'},
vertexes = {{28.801245,18.857685},{29.423067,18.690962},{29.469769,18.537548},{23.049692,5.493853},{14.649390,11.056714},{9.019859,-3.818558},{23.048748,5.345014},{23.205633,5.335949},{14.512072,18.710321},{27.163502,18.750000},{14.188877,18.958210},{29.145733,17.812410},{16.377357,22.033482},{16.277672,21.824703},{26.876047,2.425219},{16.939922,23.283279},{5.411585,9.669038},},
segments = {{0,1},{1,2},{3,4},{5,6},{6,7},{8,9},{0,9},{8,10},{2,11},{3,11},{3,7},{12,13},{10,13},{7,14},{12,15},{10,16},},
extra = 'タ'},
vertexes = {{28.910309,19.904743},{26.740915,23.520363},{32.721767,21.253447},{30.475748,24.860325},{27.519499,18.033422},{28.106932,17.872833},{28.153004,17.718782},{25.884415,17.910713},{13.303760,17.910713},{21.728643,4.671667},{13.373240,10.210945},{7.706025,-4.646128},{21.764246,4.536261},{21.881495,4.529553},{27.815666,16.955580},{12.948293,18.219515},{25.590603,1.600762},{15.057241,21.213625},{14.953503,20.998020},{15.640929,22.466913},{4.088863,8.812787},},
segments = {{0,1},{2,3},{4,5},{5,6},{4,7},{7,8},{9,10},{11,12},{12,13},{9,14},{8,15},{6,14},{9,13},{13,16},{17,18},{15,18},{17,19},{15,20},},
extra = 'ダ'},
vertexes = {{18.930851,10.857143},{18.930851,10.754747},{9.940800,-3.560617},{18.535713,10.857143},{18.428572,10.857143},{6.449340,10.857143},{29.839567,10.858953},{4.347035,10.880901},{31.421520,10.868849},{18.468712,20.052731},{18.220993,20.019871},{7.365846,19.474363},{26.917114,21.778364},{27.025980,21.805208},},
segments = {{0,1},{1,2},{0,3},{3,4},{4,5},{0,6},{5,7},{6,8},{9,10},{10,11},{9,12},{3,9},{12,13},},
extra = 'チ'},
vertexes = {{16.268250,15.042582},{18.393715,9.096780},{23.330082,2.542772},{23.200514,2.379741},{12.692613,-4.889174},{28.186724,13.679968},{28.249641,13.845532},{10.517207,6.955977},{7.997637,13.247921},},
segments = {{0,1},{2,3},{3,4},{2,5},{5,6},{7,8},},
extra = 'ッ'},
vertexes = {{18.127260,13.563573},{15.348426,21.114382},{24.379753,5.980606},{24.267818,5.836725},{11.249857,-3.433397},{29.973299,19.155361},{30.106539,19.537901},{8.617223,11.071772},{5.397235,18.954231},},
segments = {{0,1},{2,3},{3,4},{2,5},{5,6},{7,8},},
extra = 'ツ'},
vertexes = {{10.794621,20.819918},{25.372265,20.821428},{27.438871,20.845392},{8.915895,20.844202},{16.688984,1.444650},{16.541456,1.186584},{10.545370,-3.998026},{18.836988,11.967719},{29.941069,11.982143},{6.524913,11.982143},{4.577823,11.994050},{31.498131,11.993116},},
segments = {{0,1},{1,2},{0,3},{4,5},{5,6},{7,8},{7,9},{9,10},{8,11},{4,7},},
extra = 'テ'},
vertexes = {{10.437479,20.569918},{23.265121,20.571428},{25.331730,20.595392},{8.558751,20.594202},{16.332659,1.196079},{16.184315,0.936584},{10.188228,-4.248026},{18.487698,11.663245},{29.589787,11.714285},{6.198612,11.714285},{4.226814,11.726159},{31.137190,11.725136},{29.836605,20.214411},{27.668959,23.840109},{33.650341,21.574873},{31.404320,25.181753},},
segments = {{0,1},{1,2},{0,3},{4,5},{5,6},{7,8},{7,9},{9,10},{8,11},{4,7},{12,13},{14,15},},
extra = 'デ'},
vertexes = {{28.483099,7.108606},{13.451480,13.095565},{13.464314,-1.021889},{13.446428,19.921587},{13.434572,22.218395},{13.464286,-3.729564},},
segments = {{0,1},{1,2},{1,3},{3,4},{2,5},},
extra = 'ト'},
vertexes = {{25.024868,16.156294},{22.601700,20.208401},{29.227303,17.899096},{26.720074,21.929567},{27.304308,6.646431},{12.291867,12.657434},{12.303595,-1.446256},{12.285714,19.493578},{12.285714,21.784189},{12.303572,-4.200674},},
segments = {{0,1},{2,3},{4,5},{5,6},{5,7},{7,8},{6,9},},
extra = 'ド'},
vertexes = {{18.821428,12.529200},{18.698334,12.059753},{9.687593,-3.321170},{18.821428,13.892858},{6.667816,13.892858},{30.083330,13.892858},{31.800329,13.903905},{4.678147,13.915938},{18.821428,20.138409},{18.810074,22.206696},},
segments = {{0,1},{1,2},{3,4},{3,5},{5,6},{4,7},{0,3},{3,8},{8,9},},
extra = 'ナ'},
vertexes = {{9.621520,17.607021},{25.260092,17.607143},{27.533281,17.631607},{7.536266,17.630960},{6.734451,-0.285714},{28.696875,-0.285714},{4.489060,-0.261893},{30.447577,-0.263995},},
segments = {{0,1},{1,2},{0,3},{4,5},{4,6},{5,7},},
extra = 'ニ'},
vertexes = {{27.375908,17.856592},{27.738785,17.709446},{26.730564,16.640772},{25.898258,17.785713},{18.178574,17.785713},{18.071426,17.785713},{9.735353,17.785713},{6.550881,17.799225},{18.363066,9.023155},{17.924604,8.637387},{18.056767,8.549315},{18.017796,-1.623532},{18.125000,21.276762},{18.125000,23.258623},{18.005299,-4.189543},{18.219891,8.886850},{4.820590,3.103464},{31.038424,2.600386},{24.021704,6.900101},},
segments = {{0,1},{1,2},{0,3},{3,4},{4,5},{5,6},{6,7},{2,8},{9,10},{10,11},{4,12},{12,13},{11,14},{8,15},{9,15},{9,16},{17,18},},
extra = 'ネ'},
vertexes = {{19.872787,6.505310},{7.336471,-2.661062},{25.917395,19.258808},{26.468792,20.638258},},
segments = {{0,1},{0,2},{2,3},},
extra = 'ノ'},
vertexes = {{12.758859,17.954498},{9.546107,6.675047},{4.661927,-2.053880},{13.019306,18.920740},{22.402391,19.284090},{27.154961,9.139833},{27.198586,9.032559},{31.128538,-2.069901},},
segments = {{0,1},{1,2},{0,3},{4,5},{5,6},{6,7},},
extra = 'ハ'},
vertexes = {{28.908033,18.892982},{26.740389,22.518681},{32.745754,20.228172},{30.484568,23.872534},{12.368389,17.418119},{9.173493,6.147033},{4.278930,-2.603722},{12.627951,18.385967},{22.009533,18.748377},{26.762104,8.604120},{26.805729,8.496844},{30.735682,-2.605615},},
segments = {{0,1},{2,3},{4,5},{5,6},{4,7},{8,9},{9,10},{10,11},},
extra = 'バ'},
vertexes = {{26.915291,20.430119},{30.066912,23.641346},{33.284214,20.430071},{30.072929,17.252226},{12.368389,17.418119},{9.173493,6.147033},{4.278930,-2.603722},{12.627951,18.385967},{22.009533,18.748377},{26.762104,8.604120},{26.805729,8.496844},{30.735682,-2.605615},},
segments = {{0,1},{2,3},{0,3},{1,2},{4,5},{5,6},{4,7},{8,9},{9,10},{10,11},},
extra = 'パ'},
vertexes = {{13.131463,-2.471540},{12.874338,-2.348517},{9.825268,1.007370},{9.732143,1.246911},{29.393507,-1.919750},{18.333618,-2.766808},{27.744635,16.667059},{25.848890,15.777431},{9.740088,10.565489},{9.732143,22.095011},{9.732143,20.712009},},
segments = {{0,1},{1,2},{2,3},{4,5},{0,5},{6,7},{7,8},{9,10},{8,10},{3,8},},
extra = 'ヒ'},
vertexes = {{27.660309,18.869030},{25.490915,22.484650},{31.499016,20.206945},{29.259029,23.825348},{11.738710,-3.080994},{11.448966,-2.942014},{8.432666,0.364931},{8.321428,0.649144},{27.965084,-2.562748},{16.938021,-3.408780},{8.321428,9.943772},{23.890623,14.915718},{25.783892,15.832936},{8.321428,20.063002},{8.311563,21.444727},},
segments = {{0,1},{2,3},{4,5},{5,6},{6,7},{8,9},{4,9},{10,11},{11,12},{7,10},{10,13},{13,14},},
extra = 'ビ'},
vertexes = {{26.145084,20.644358},{29.321428,23.857904},{32.514027,20.644402},{29.322924,17.464287},{11.738710,-3.080994},{11.448966,-2.942014},{8.432666,0.364931},{8.321428,0.649144},{27.965084,-2.562748},{16.938021,-3.408780},{8.321428,9.943772},{23.890623,14.915718},{25.783892,15.832936},{8.321428,20.063002},{8.311563,21.444727},},
segments = {{0,1},{1,2},{0,3},{2,3},{4,5},{5,6},{6,7},{8,9},{4,9},{10,11},{11,12},{7,10},{10,13},{13,14},},
extra = 'ピ'},
vertexes = {{28.556822,19.646530},{29.024334,19.509550},{29.091671,19.301542},{27.437611,19.589285},{8.649111,19.589285},{6.484352,19.625624},{23.717146,5.674851},{10.781786,-2.805738},{28.867079,18.634447},},
segments = {{0,1},{1,2},{0,3},{3,4},{4,5},{6,7},{6,8},{2,8},},
extra = 'フ'},
vertexes = {{28.722282,21.067009},{26.604561,24.522743},{30.993685,25.410431},{33.149174,21.982426},{28.235392,19.110817},{28.730022,18.965891},{28.791868,18.774040},{27.116182,19.053572},{8.327682,19.053572},{6.162923,19.089911},{23.417246,5.149884},{23.330612,5.042216},{10.461239,-3.341571},{28.561377,18.092205},},
segments = {{0,1},{2,3},{4,5},{5,6},{4,7},{7,8},{8,9},{10,11},{11,12},{6,13},{10,13},},
extra = 'ブ'},
vertexes = {{28.139101,21.316874},{31.321428,24.536476},{34.514027,21.322973},{28.140234,21.123878},{31.321428,18.161510},{31.141554,18.161291},{29.070200,19.369101},{29.243122,19.233053},{28.547676,18.057735},{28.833012,19.023661},{27.094439,19.053572},{8.327682,19.053572},{6.162923,19.089911},{23.417246,5.149884},{23.330612,5.042216},{10.461239,-3.341571},},
segments = {{0,1},{1,2},{0,3},{2,4},{4,5},{3,6},{5,7},{8,9},{7,9},{9,10},{10,11},{11,12},{13,14},{14,15},{6,9},{8,13},{6,7},},
extra = 'プ'},
vertexes = {{12.692393,15.539690},{16.916916,15.851066},{17.148483,15.760993},{12.513760,15.447659},{24.173697,8.491251},{5.603946,7.111958},{24.374540,8.278425},{31.976332,-0.159304},{5.478995,6.978191},{4.224882,5.616772},},
segments = {{0,1},{1,2},{0,3},{2,4},{3,5},{4,6},{6,7},{5,8},{8,9},},
extra = 'ヘ'},
vertexes = {{26.556181,14.610281},{23.984659,18.909590},{31.117897,16.391375},{28.497156,20.641562},{12.336258,14.859202},{16.554377,15.155395},{16.824244,15.048970},{12.154248,14.766231},{23.807228,7.805086},{5.249265,6.436357},{24.025606,7.572676},{31.650433,-0.872707},{5.122248,6.299302},{3.876738,4.936511},},
segments = {{0,1},{2,3},{4,5},{5,6},{4,7},{6,8},{7,9},{8,10},{10,11},{9,12},{12,13},},
extra = 'ベ'},
vertexes = {{18.387255,-1.924148},{16.409285,-3.848669},{12.888313,-3.593126},{18.446430,-1.786645},{18.446430,16.410715},{29.488571,16.410715},{7.090535,16.410715},{31.104612,16.444307},{5.252868,16.433149},{18.446430,21.457918},{18.428225,22.637999},{31.500082,1.510383},{26.361919,9.329387},{4.870179,1.409886},{10.669859,9.446807},},
segments = {{0,1},{1,2},{0,3},{4,5},{4,6},{5,7},{6,8},{3,4},{4,9},{9,10},{11,12},{13,14},},
extra = 'ホ'},
vertexes = {{30.607376,1.010991},{25.490215,8.805461},{4.002158,0.921422},{9.777404,8.945174},{28.411739,19.334141},{26.275263,22.912374},{32.473095,20.361361},{30.260241,23.930941},{17.494396,-2.424148},{15.516427,-4.348669},{12.009463,-4.108945},{17.553570,-2.286645},{17.553570,15.910715},{6.197465,15.910715},{28.595715,15.910715},{30.201052,15.932993},{4.384367,15.921836},{17.553570,20.957920},{17.535368,22.137999},},
segments = {{0,1},{2,3},{4,5},{6,7},{8,9},{9,10},{8,11},{12,13},{12,14},{14,15},{13,16},{11,12},{12,17},{17,18},},
extra = 'ボ'},
vertexes = {{32.141335,22.145897},{29.000000,19.036493},{25.858679,22.140551},{29.000000,25.302013},{17.494396,-2.424148},{15.516427,-4.348669},{12.009463,-4.108945},{17.553570,-2.286645},{17.553570,15.910715},{6.197465,15.910715},{28.595715,15.910715},{30.201052,15.932993},{4.384367,15.921836},{17.553570,20.957920},{17.535368,22.137999},{30.607376,1.010991},{25.490215,8.805461},{4.002158,0.921422},{9.777404,8.945174},},
segments = {{0,1},{1,2},{0,3},{2,3},{4,5},{5,6},{4,7},{8,9},{8,10},{10,11},{9,12},{7,8},{8,13},{13,14},{15,16},{17,18},},
extra = 'ポ'},
vertexes = {{30.890980,18.892696},{31.396799,18.717752},{31.408138,18.580341},{31.289089,18.443905},{7.292956,18.821226},{29.547359,18.821428},{4.980183,18.845762},{17.266802,3.029686},{10.132938,8.978540},{17.701740,2.537738},{23.411158,-3.736278},},
segments = {{0,1},{1,2},{2,3},{4,5},{0,5},{4,6},{3,7},{7,8},{7,9},{9,10},},
extra = 'マ'},
vertexes = {{27.289797,17.713528},{10.883080,21.438005},{24.997663,8.278963},{9.225087,12.102173},{26.143999,-3.313535},{7.221381,1.588141},},
segments = {{0,1},{2,3},{4,5},},
extra = 'ミ'},
vertexes = {{24.617241,9.034412},{29.259310,1.001990},{29.178934,0.846730},{29.367039,0.749413},{31.541056,-3.647354},{8.932215,-1.390379},{8.807621,-1.388216},{5.941638,-1.660604},{15.996161,19.850204},{15.942812,19.650183},{4.106515,-1.789271},{16.500099,21.642710},},
segments = {{0,1},{1,2},{2,3},{3,4},{2,5},{5,6},{6,7},{8,9},{5,9},{7,10},{8,11},},
extra = 'ム'},
vertexes = {{5.988715,-3.326487},{20.403339,8.368751},{26.379625,19.973776},{20.432091,8.478362},{9.949290,15.960360},{29.066732,0.199865},{26.833467,21.245598},},
segments = {{0,1},{2,3},{1,3},{3,4},{1,5},{2,6},},
extra = 'メ'},
vertexes = {{21.394743,-3.132091},{16.062576,0.297001},{15.892857,0.610250},{21.675926,-3.207638},{15.892857,19.785713},{26.582415,19.857143},{9.740035,19.857143},{7.597872,19.869499},{28.440582,19.868937},{15.892857,9.732142},{29.588921,9.732142},{7.341707,9.732142},{5.281084,9.744123},{31.317509,9.743749},{30.095201,-2.812472},},
segments = {{0,1},{1,2},{0,3},{4,5},{4,6},{6,7},{5,8},{9,10},{9,11},{11,12},{10,13},{3,14},{2,9},{4,9},},
extra = 'モ'},
vertexes = {{29.474802,12.658484},{29.555674,12.528053},{22.676991,3.953575},{29.280842,12.700981},{14.539891,9.689278},{14.606254,9.796820},{28.522545,12.505797},{8.672903,8.651512},{14.431383,9.758076},{6.904334,8.348560},{13.023798,15.104525},{18.480280,-4.439808},{12.995676,15.214556},{12.700474,16.177166},{18.807240,-5.709006},},
segments = {{0,1},{1,2},{0,3},{4,5},{5,6},{3,6},{7,8},{4,8},{7,9},{4,10},{4,11},{10,12},{12,13},{11,14},},
extra = 'ャ'},
vertexes = {{31.193670,18.271002},{22.857649,7.925583},{30.781660,18.357449},{29.880585,18.128389},{13.110274,14.873299},{12.990553,14.839627},{6.065195,13.489497},{17.798126,-2.373658},{11.282762,21.171417},{3.894241,13.138771},{10.864177,22.603678},{18.214870,-3.866349},},
segments = {{0,1},{0,2},{2,3},{3,4},{4,5},{5,6},{4,7},{4,8},{6,9},{8,10},{7,11},},
extra = 'ヤ'},
vertexes = {{24.267578,12.698553},{24.661301,12.605608},{24.753702,12.430069},{23.203331,12.625000},{11.344464,12.625000},{22.688354,-2.171722},{8.095321,-2.232143},{28.048580,-2.232143},{28.149599,-2.230658},{6.396524,-2.220797},{9.832726,12.646077},{29.556301,-2.220797},{24.726685,12.274300},},
segments = {{0,1},{1,2},{0,3},{3,4},{5,6},{5,7},{7,8},{6,9},{4,10},{8,11},{5,12},{2,12},},
extra = 'ュ'},
vertexes = {{25.791010,18.518593},{24.426311,18.410715},{10.086565,18.410715},{8.064361,18.433615},{26.205326,18.428848},{26.312000,18.234779},{30.202211,-0.482143},{23.697506,-0.482143},{5.864771,-0.482281},{23.577909,-0.482143},{4.013539,-0.470889},{31.917950,-0.471231},{26.283543,18.080914},},
segments = {{0,1},{1,2},{2,3},{0,4},{4,5},{6,7},{8,9},{7,9},{8,10},{6,11},{7,12},{5,12},},
extra = 'ユ'},
vertexes = {{26.321428,5.732143},{11.667950,5.732143},{26.276630,14.312343},{25.329199,14.303571},{11.383533,14.303571},{9.093925,14.328776},{9.767943,5.755580},{10.549998,-3.286289},{26.285715,-3.285714},{8.643161,-3.262193},{26.323139,-4.009686},{26.322390,-4.735193},{26.321428,13.761159},},
segments = {{0,1},{2,3},{3,4},{4,5},{1,6},{7,8},{7,9},{8,10},{10,11},{0,8},{0,12},{2,12},},
extra = 'ョ'},
vertexes = {{28.285713,-1.857143},{9.196616,-1.910714},{10.476967,9.052691},{28.232143,9.053572},{10.126952,19.517803},{27.085768,19.517857},{28.251244,19.536957},{7.182964,19.531172},{6.655932,-1.910924},{8.071070,9.091149},{28.285629,-2.803567},{28.285713,18.759672},{28.294132,-3.688680},},
segments = {{0,1},{2,3},{4,5},{5,6},{4,7},{1,8},{2,9},{0,10},{3,11},{6,11},{0,3},{10,12},},
extra = 'ヨ'},
vertexes = {{11.310628,21.089285},{25.546516,21.089285},{9.374944,21.112885},{27.482496,21.112581},{29.259192,13.124997},{29.705893,13.000339},{24.582926,2.844203},{24.377058,2.629593},{12.727126,-3.772440},{29.660500,12.839935},{8.327270,13.035454},{27.914034,13.035714},{6.251565,13.071559},},
segments = {{0,1},{0,2},{1,3},{4,5},{6,7},{7,8},{5,9},{6,9},{10,11},{4,11},{10,12},},
extra = 'ラ'},
vertexes = {{26.068752,14.827456},{22.864933,0.829065},{22.748186,0.671898},{15.310225,-3.809111},{26.089287,15.003346},{26.089287,19.946766},{26.078289,21.689875},{9.500000,20.020176},{9.500000,8.152435},{9.489767,21.462826},{9.489236,6.645448},},
segments = {{0,1},{1,2},{2,3},{0,4},{4,5},{5,6},{7,8},{7,9},{8,10},},
extra = 'リ'},
vertexes = {{20.456104,-3.329484},{20.209522,-2.864674},{20.968428,-2.954761},{32.390102,6.498230},{20.285713,20.127922},{20.285715,-1.666174},{20.275709,21.500055},{10.091594,5.370996},{4.325439,-3.055767},{11.178752,20.204912},{11.160360,21.334349},},
segments = {{0,1},{0,2},{2,3},{4,5},{1,5},{4,6},{7,8},{7,9},{9,10},},
extra = 'ル'},
vertexes = {{9.942856,-3.180504},{9.596424,-2.633740},{10.545076,-2.886635},{30.582605,9.293369},{9.678572,19.464233},{9.678572,-1.687780},{9.678002,21.156490},},
segments = {{0,1},{0,2},{2,3},{4,5},{1,5},{4,6},},
extra = 'レ'},
vertexes = {{29.293682,-0.956319},{6.625000,-1.017857},{29.273232,19.023232},{27.368031,19.000000},{8.488841,19.000000},{6.583328,19.023815},{6.581571,-3.043128},{6.589286,17.614042},{6.589286,-0.079707},{29.293570,-3.025731},{29.285715,-0.079870},{29.285713,17.621210},},
segments = {{0,1},{2,3},{3,4},{4,5},{1,6},{5,7},{7,8},{1,8},{0,9},{0,10},{10,11},{2,11},},
extra = 'ロ'},
vertexes = {{29.090189,19.698095},{29.482449,19.581814},{29.582764,19.318382},{25.775785,5.694756},{25.674419,5.546857},{13.165807,-3.453767},{27.799557,19.625000},{8.633838,19.625000},{6.279300,19.649271},{29.439137,18.812027},{6.232142,18.560604},{6.232142,10.839292},{6.232143,9.944458},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{7,8},{0,6},{3,9},{8,10},{10,11},{11,12},{2,9},},
extra = 'ワ'},
vertexes = {{27.188368,10.964285},{27.410673,10.664056},{25.653425,6.087463},{29.597998,19.294245},{27.551722,11.233331},{25.376614,5.751478},{11.957188,-3.683901},{29.128567,20.112352},{29.561996,19.987556},{29.697100,19.671967},{10.092196,10.964285},{7.978425,10.976169},{27.862038,20.053572},{9.557900,20.053572},{7.107605,20.103310},},
segments = {{0,1},{1,2},{3,4},{0,4},{2,5},{5,6},{7,8},{8,9},{0,10},{10,11},{7,12},{12,13},{13,14},{3,9},},
extra = 'ヲ'},
vertexes = {{15.358182,14.233575},{7.905374,20.330145},{31.282085,14.070304},{20.755341,2.360421},{7.214396,-2.970154},},
segments = {{0,1},{2,3},{3,4},},
extra = 'ン'},
vertexes = {{28.228878,9.697038},{8.381259,9.696429},{4.934186,9.709929},{30.751791,9.709023},},
segments = {{0,1},{1,2},{0,3},},
extra = 'ー'},
vertexes = {{33.160713,9.946428},{2.696429,9.946428},},
segments = {{0,1},},
extra = '一'},
vertexes = {{16.696430,12.875000},{30.446430,12.875000},{16.678572,-4.071428},{32.857143,-4.071428},{2.892857,-4.071428},{16.642857,24.250000},},
segments = {{0,1},{2,3},{2,4},{0,5},{0,2},},
extra = '上'},
vertexes = {{17.767857,5.607143},{27.285713,5.607143},{27.357143,15.785714},{33.035713,15.785714},{17.767857,15.785714},{8.285715,15.785714},{2.785715,15.785714},{8.339286,-2.910714},{31.839285,-2.910714},{17.767857,3.696429},{17.767857,24.803570},{8.321428,24.000000},{8.321428,-5.750000},{27.321428,3.964286},{27.321428,24.321428},},
segments = {{0,1},{2,3},{2,4},{5,6},{4,5},{7,8},{0,9},{4,10},{0,4},{5,11},{7,12},{5,7},{1,13},{2,14},{1,2},},
extra = '世'},
vertexes = {{4.517857,6.196428},{4.517857,3.839286},{4.517857,18.410713},{31.053572,6.196428},{17.803570,6.196428},{17.767857,18.410713},{31.017857,18.410713},{17.767857,-5.696428},{31.053572,4.053571},{17.767857,24.839285},},
segments = {{0,1},{0,2},{3,4},{5,6},{2,5},{0,4},{4,7},{3,8},{3,6},{4,5},{5,9},},
extra = '中'},
vertexes = {{33.793613,0.921135},{32.026775,-4.703203},{31.292997,-5.196428},{28.049566,-5.196428},{27.576914,-4.987500},{25.900099,-3.137257},{25.660715,-2.518581},{12.915848,6.531703},{6.038511,10.673928},{13.047816,6.439417},{13.056562,6.332705},{13.167538,6.341931},{18.953474,1.609273},{14.673765,17.153843},{14.573745,17.160713},{4.017858,17.160713},{25.625000,17.160713},{14.751505,24.768009},{2.553010,-5.341630},},
segments = {{0,1},{1,2},{3,4},{4,5},{5,6},{7,8},{7,9},{9,10},{10,11},{11,12},{7,13},{2,3},{13,14},{14,15},{13,16},{13,17},{6,16},{10,18},},
extra = '丸'},
vertexes = {{29.916063,21.925968},{29.971325,21.766834},{18.610294,12.900079},{17.839285,-3.758887},{17.654003,-4.344527},{16.646538,-5.476243},{16.234600,-5.642889},{10.516397,-5.741995},{17.939877,12.667266},{29.801516,21.962191},{29.683823,21.946430},{4.339286,21.946430},{17.839285,12.459642},},
segments = {{0,1},{1,2},{3,4},{4,5},{5,6},{6,7},{2,8},{0,9},{10,11},{9,10},{3,12},{8,12},},
extra = '了'},
vertexes = {{17.304190,20.295769},{2.666534,-4.782761},{17.723286,20.282784},{33.262398,-4.719282},{17.249695,22.928263},{17.380121,23.406824},},
segments = {{0,1},{2,3},{4,5},{0,4},{0,2},},
extra = '人'},
vertexes = {{19.201969,13.004397},{14.538713,20.132637},{7.412245,0.485666},{15.708135,4.190627},{6.911141,23.142712},{2.687244,-1.598851},{23.766390,4.676493},{24.283642,4.633499},{33.058865,-5.130251},{21.448395,6.200364},{28.707428,22.956215},{11.214241,-5.127066},},
segments = {{0,1},{2,3},{2,4},{2,5},{6,7},{7,8},{9,10},{6,9},{9,11},},
extra = '以'},
vertexes = {{7.875000,17.014040},{7.875000,-5.696428},{7.316028,17.214277},{7.435506,17.626631},{11.316620,24.562454},{2.785569,10.948212},{21.660713,11.232143},{32.517860,11.232143},{21.642857,18.857143},{33.214287,18.857143},{17.209328,18.857143},{17.106932,18.803102},{21.607143,3.357143},{33.000000,3.357143},{21.607143,-5.750000},{16.792965,18.974674},{19.418488,24.240261},{12.130640,11.570656},},
segments = {{0,1},{0,2},{3,4},{2,5},{2,3},{6,7},{8,9},{8,10},{10,11},{12,13},{12,14},{6,12},{6,8},{15,16},{11,15},{15,17},},
extra = '作'},
vertexes = {{7.017857,17.279034},{7.017857,-5.767857},{6.462363,17.466021},{6.586321,17.917887},{10.010554,24.481253},{1.838968,10.597165},{15.757697,2.296242},{10.990717,-3.951650},{20.504908,21.117220},{20.411486,21.631237},{20.707462,21.809404},{20.645699,22.261667},{27.520620,11.722114},{31.554562,7.275978},{31.469479,7.084597},{31.797655,6.941318},{33.391590,4.848446},{27.300388,18.166552},{20.313961,10.576146},{20.123695,10.566195},{20.135788,10.401349},{16.355282,6.673131},{15.339230,14.448582},{15.310658,14.737210},{22.030279,6.798104},{12.338818,21.288578},{12.728038,16.303671},{21.924452,6.805155},{30.558931,23.908287},{11.055277,6.537439},{21.982143,-5.732142},{32.877041,-3.997375},{28.087763,2.268879},},
segments = {{0,1},{0,2},{3,4},{2,5},{2,3},{6,7},{8,9},{9,10},{10,11},{12,13},{13,14},{14,15},{15,16},{17,18},{18,19},{19,20},{20,21},{22,23},{8,23},{14,24},{11,25},{22,26},{19,22},{21,27},{24,27},{11,28},{21,29},{24,30},{31,32},},
extra = '係'},
vertexes = {{29.821428,23.142857},{14.821428,23.142857},{7.339286,17.256147},{7.339286,-5.660714},{6.760409,17.464882},{6.872576,17.842724},{10.754146,24.630522},{2.084088,11.113412},{14.321428,3.678571},{14.428572,3.785714},{30.464285,3.785714},{30.571428,3.678571},{14.321428,-3.982143},{30.482141,-3.982143},{14.321428,-5.750000},{30.571428,-5.642857},{14.482143,8.589285},{30.410715,8.589285},{30.446426,13.482142},{14.482143,13.482142},{33.303574,18.303572},{11.517857,18.303572},},
segments = {{0,1},{2,3},{2,4},{5,6},{4,7},{4,5},{8,9},{9,10},{10,11},{12,13},{8,12},{12,14},{11,13},{13,15},{16,17},{18,19},{20,21},},
extra = '信'},
vertexes = {{6.821428,17.690948},{6.821428,-5.821428},{6.286284,17.861078},{6.422825,18.387781},{9.420680,24.565840},{1.883639,10.861511},{18.250000,1.500000},{18.250000,9.571427},{22.642857,9.607142},{27.142857,9.571428},{27.142857,1.500000},{22.642857,15.410714},{28.910713,15.410714},{16.446428,15.410714},{22.642857,19.678572},{31.892857,-3.642857},{13.107143,-3.642857},{13.089286,22.589285},{31.875000,22.589287},{13.089286,-5.767857},{31.892857,-5.499999},},
segments = {{0,1},{0,2},{3,4},{2,5},{2,3},{6,7},{7,8},{8,9},{6,10},{11,12},{9,10},{11,13},{8,11},{11,14},{15,16},{17,18},{16,19},{16,17},{15,20},{15,18},},
extra = '個'},
vertexes = {{22.285713,21.321430},{11.785714,21.321430},{22.428570,21.321430},{33.107143,21.321430},{22.357143,24.714287},{14.982143,17.482143},{29.910713,17.482143},{30.071428,17.321428},{14.857143,17.357143},{30.071428,12.107143},{29.928570,11.964286},{14.964286,11.964286},{14.857143,12.071428},{7.000000,17.061779},{7.000000,-5.714285},{6.427080,17.265350},{6.520227,17.587877},{10.428039,24.585136},{1.890941,10.945727},{21.587164,-5.534486},{21.063198,-5.741803},{17.280979,-5.828822},{22.357143,-4.289072},{22.202415,-4.826789},{22.446428,3.589286},{30.267859,3.589286},{22.267857,3.589286},{14.874999,3.589286},{11.357143,8.035713},{33.321430,8.071428},{11.357143,3.892858},{33.375000,3.982141},},
segments = {{0,1},{2,3},{0,2},{0,4},{5,6},{6,7},{5,8},{9,10},{10,11},{11,12},{8,12},{7,9},{13,14},{13,15},{16,17},{15,18},{15,16},{19,20},{20,21},{22,23},{19,23},{24,25},{26,27},{24,26},{22,24},{28,29},{28,30},{29,31},},
extra = '停'},
vertexes = {{27.107143,21.321430},{33.214287,21.321430},{17.928570,21.321430},{11.678572,21.321430},{17.892857,24.607143},{17.892857,18.107143},{27.071428,18.107143},{27.071428,24.607143},{6.750000,17.498329},{6.750000,-5.785714},{6.199733,17.669466},{6.341841,18.237902},{9.264476,24.509352},{1.859565,10.534605},{31.734463,-5.565439},{31.238750,-5.780602},{28.222166,-5.877034},{32.392857,-4.369286},{32.259182,-4.888871},{16.857143,0.214286},{16.964285,0.214286},{24.464287,0.214286},{24.607143,0.214286},{32.285713,0.214286},{32.392857,0.214286},{24.535715,5.303571},{16.946428,5.303571},{32.392857,5.303571},{16.857143,10.392858},{24.517859,10.446428},{32.339287,10.446428},{24.535715,-5.607143},{16.857143,-5.821429},{12.571121,8.203372},{9.781009,-5.177141},{12.642858,15.071429},{33.321430,15.071429},{12.589286,8.374699},},
segments = {{0,1},{0,2},{2,3},{2,4},{2,5},{0,6},{0,7},{8,9},{8,10},{11,12},{10,13},{10,11},{14,15},{15,16},{17,18},{14,18},{19,20},{20,21},{21,22},{22,23},{23,24},{25,26},{25,27},{28,29},{29,30},{25,29},{21,31},{21,25},{27,30},{17,24},{24,27},{19,32},{26,28},{19,26},{33,34},{35,36},{33,37},{35,37},},
extra = '備'},
vertexes = {{17.152290,15.688416},{18.074371,16.065023},{18.870077,15.548590},{18.107761,22.607143},{9.000000,22.607143},{18.352148,22.382944},{20.235861,16.040094},{33.018757,-4.902826},{2.896435,-4.981182},},
segments = {{0,1},{1,2},{3,4},{3,5},{2,6},{6,7},{0,8},{5,6},},
extra = '入'},
vertexes = {{3.215002,-4.993805},{11.460892,8.624271},{31.904156,-5.129420},{23.858076,8.440269},{17.750000,16.107143},{3.214285,16.107143},{32.571426,16.107143},{17.767857,24.660715},},
segments = {{0,1},{2,3},{4,5},{4,6},{4,7},},
extra = '六'},
vertexes = {{28.839287,-3.911461},{28.693855,-4.438947},{27.843767,-5.506763},{27.432430,-5.684967},{22.905628,-5.806134},{17.732143,10.035714},{28.785713,10.035714},{6.892857,10.035714},{6.803572,3.089286},{2.482143,3.089286},{28.839287,3.089286},{33.303574,3.089286},{17.767857,3.089286},{17.732143,16.803572},{28.803572,16.803572},{6.839286,16.767859},{17.732143,22.589287},{32.071426,22.607143},{3.714285,22.607143},{6.839286,-5.875000},},
segments = {{0,1},{1,2},{2,3},{3,4},{5,6},{5,7},{8,9},{10,11},{10,12},{8,12},{13,14},{13,15},{16,17},{16,18},{8,19},{7,15},{7,8},{0,10},{13,16},{6,14},{6,10},{5,13},{5,12},},
extra = '再'},
vertexes = {{4.053571,22.339287},{31.803570,22.339287},{4.035714,15.571427},{31.857143,15.607142},{33.040909,0.583869},{31.201443,-4.882812},{30.450159,-5.375000},{26.415726,-5.193410},{24.595901,-3.408102},{24.339285,-2.783414},{26.850523,-5.375000},{11.232142,7.764652},{11.093944,7.307734},{2.622101,-5.242149},{11.232142,14.089285},{24.285713,14.142857},},
segments = {{0,1},{0,2},{1,3},{4,5},{5,6},{7,8},{8,9},{7,10},{11,12},{12,13},{14,15},{6,10},{9,15},{11,14},},
extra = '冗'},
vertexes = {{30.732143,-3.428571},{17.750000,-3.428571},{5.178572,-3.428571},{17.714287,11.303572},{29.267857,11.303572},{6.517858,11.303572},{6.517857,21.482143},{17.714287,24.785713},{5.178572,-5.750000},{5.178572,7.107143},{30.732143,-5.625000},{29.303572,21.446428},{30.732143,7.089286},},
segments = {{0,1},{1,2},{3,4},{3,5},{5,6},{1,3},{3,7},{2,8},{2,9},{0,10},{4,11},{0,12},},
extra = '出'},
vertexes = {{5.842139,17.979654},{3.631019,23.291689},{16.358562,-5.293697},{15.874571,-5.510208},{12.275393,-5.596283},{17.160713,-3.916466},{17.021435,-4.432809},{4.250000,9.071428},{17.107143,9.071428},{4.250000,3.071429},{17.107143,3.071429},{4.250000,-5.750000},{4.250000,15.035713},{17.142857,15.035714},{10.678571,15.035714},{10.660714,24.910713},{18.242601,23.509157},{15.546931,17.877922},{23.339287,20.696430},{23.339287,2.910715},{31.517859,-3.835855},{31.360250,-4.397365},{30.462301,-5.516579},{30.030840,-5.703848},{25.485704,-5.810021},{31.517857,24.232143},},
segments = {{0,1},{2,3},{3,4},{5,6},{2,6},{7,8},{9,10},{9,11},{7,12},{7,9},{13,14},{12,14},{14,15},{5,10},{8,10},{8,13},{16,17},{18,19},{20,21},{21,22},{22,23},{23,24},{20,25},},
extra = '削'},
vertexes = {{28.135859,-4.728839},{28.029865,-4.864204},{26.025320,-5.576371},{16.458029,16.857143},{3.279322,-5.290782},{25.818140,-5.603879},{21.100206,-5.428399},{31.254557,16.857143},{16.059095,16.857143},{4.035714,16.857143},{16.124908,20.172232},{16.125000,24.767857},},
segments = {{0,1},{1,2},{3,4},{2,5},{5,6},{0,7},{8,9},{3,8},{3,7},{8,10},{10,11},},
extra = '力'},
vertexes = {{16.417294,17.815138},{14.894951,-4.377501},{13.268292,-5.185141},{8.524682,17.946430},{2.199052,-5.246437},{13.127465,-5.214377},{9.956636,-5.132379},{16.410713,17.946430},{8.330064,17.946480},{8.401492,24.446480},{2.875000,17.946430},{21.500000,-2.642858},{21.500000,-5.321429},{21.500000,20.250000},{31.482141,-2.625000},{31.482143,20.267857},{31.500000,-5.035714},},
segments = {{0,1},{1,2},{3,4},{2,5},{5,6},{0,7},{8,9},{3,7},{8,10},{3,8},{11,12},{11,13},{11,14},{13,15},{14,16},{14,15},},
extra = '加'},
vertexes = {{10.625000,19.803572},{2.589286,19.803572},{18.303572,19.803572},{10.660714,24.875000},{17.948650,10.952394},{14.322042,16.470942},{2.484914,9.991792},{6.756218,16.518902},{13.958307,10.406604},{11.519953,4.160055},{11.575284,4.014906},{15.952473,-0.590642},{6.148083,8.612578},{2.524202,-5.213014},{30.484642,-4.783310},{28.818092,-5.549193},{28.589945,-5.591079},{25.031662,-5.493271},{32.261395,16.320520},{24.588509,16.482143},{16.728695,-5.345388},{32.232143,16.482143},{24.363958,16.482143},{24.471100,24.625072},{19.339287,16.482143},},
segments = {{0,1},{0,2},{0,3},{4,5},{6,7},{8,9},{10,11},{9,12},{9,10},{10,13},{14,15},{15,16},{16,17},{14,18},{19,20},{18,21},{22,23},{19,21},{22,24},{19,22},},
extra = '効'},
vertexes = {{18.240795,-2.563091},{18.713722,-2.981696},{18.504246,-3.474419},{22.419243,3.062149},{18.668203,-3.526349},{17.202644,-4.992650},{3.240071,22.876312},{3.043813,23.013210},{25.376833,-5.542527},{25.123199,-5.325448},{16.676319,-5.543397},{24.700783,16.443949},{23.174124,5.616859},{10.642857,5.678571},{10.785715,5.678571},{17.857143,5.678571},{10.500000,5.678571},{3.678572,5.678571},{3.589286,10.250000},{10.500000,10.250000},{10.642857,10.250000},{17.946428,10.250000},{10.785714,10.250000},{10.642857,14.732143},{10.767858,14.732143},{17.875000,14.732143},{10.517857,14.732143},{3.660715,14.732143},{6.149137,23.077818},{15.270523,-2.918545},{10.708489,-3.451903},{10.553571,18.910713},{2.446428,18.910713},{10.732143,18.910713},{18.732143,18.910713},{10.732143,1.625000},{18.017857,1.625000},{10.553572,1.625000},{3.482143,1.625000},{10.558131,23.443914},{10.699601,23.427469},{15.272367,24.084927},{17.384665,24.441793},{10.580077,-3.464737},{9.367895,-3.606214},{5.564735,-4.044993},{29.895927,-5.322422},{29.519045,-5.488991},{28.910555,-5.585528},{2.732615,-4.358039},{28.503838,-5.611455},{27.135471,-5.615598},{26.757477,-5.605545},{32.378510,16.446428},{19.839287,16.446428},{24.729958,21.278648},{24.746000,24.572771},{31.631678,0.413481},{30.486778,-4.833120},{32.408279,16.269772},{31.673143,0.741337},},
segments = {{0,1},{1,2},{3,4},{2,4},{2,5},{6,7},{8,9},{5,10},{11,12},{3,12},{13,14},{14,15},{13,16},{16,17},{18,19},{19,20},{21,22},{20,22},{23,24},{24,25},{23,26},{26,27},{6,28},{0,29},{29,30},{31,32},{33,34},{31,33},{35,36},{37,38},{35,37},{28,39},{40,41},{41,42},{30,43},{43,44},{39,40},{44,45},{15,21},{21,25},{17,18},{18,27},{46,47},{47,48},{45,49},{48,50},{50,51},{51,52},{8,52},{11,53},{11,54},{11,55},{55,56},{57,58},{31,39},{30,35},{23,31},{13,35},{20,23},{13,20},{46,58},{53,59},{59,60},{57,60},},
extra = '動'},
vertexes = {{12.964285,3.263018},{2.811552,-0.834760},{12.964285,-5.464285},{12.964285,24.214285},{12.964285,15.500000},{3.392858,15.500000},{33.451038,2.332255},{30.904284,-4.387237},{30.141727,-4.875000},{24.716274,-4.875000},{24.166498,-4.639750},{21.735285,-2.066955},{21.482143,-1.435139},{21.482143,11.091478},{21.654865,11.091478},{31.989544,18.238791},{21.482143,24.160715},},
segments = {{0,1},{0,2},{3,4},{0,4},{4,5},{6,7},{7,8},{9,10},{10,11},{11,12},{13,14},{14,15},{8,9},{12,13},{13,16},},
extra = '北'},
vertexes = {{22.409655,20.875000},{22.409655,20.666962},{13.868546,12.339429},{29.615240,13.160813},{28.263134,12.683565},{27.929377,12.642888},{25.392267,12.720263},{31.261568,20.875000},{22.067814,20.875000},{14.910714,20.875000},{22.644657,24.971069},{7.250000,15.250000},{11.750000,15.250000},{2.500000,15.250000},{7.232142,24.910715},{7.232142,-5.732142},{18.380413,-5.832255},{18.164717,-5.875535},{16.550386,-5.828567},{15.898431,6.196429},{10.804886,-5.413778},{20.844923,6.129026},{19.519493,-5.311882},{15.696614,6.227950},{11.660715,6.196429},{15.888976,10.040299},{30.552290,-5.803717},{30.260912,-5.857968},{28.415226,-5.797382},{32.891777,6.111909},{31.699846,-5.285887},{27.609507,6.192059},{22.184975,-5.356022},{27.374611,6.266664},{23.446428,6.196429},{27.581234,10.054764},},
segments = {{0,1},{1,2},{3,4},{4,5},{5,6},{3,7},{8,9},{0,7},{0,8},{8,10},{11,12},{11,13},{11,14},{11,15},{16,17},{17,18},{19,20},{21,22},{16,22},{23,24},{19,23},{19,21},{23,25},{26,27},{27,28},{29,30},{31,32},{33,34},{29,31},{31,33},{26,30},{33,35},},
extra = '協'},
vertexes = {{20.564817,7.392858},{23.173441,12.453195},{17.678572,7.392858},{10.107142,7.392858},{17.821428,7.392858},{25.964285,7.392858},{17.750000,1.482143},{26.517859,1.482143},{9.410715,1.482143},{17.750000,-5.321429},{14.101292,9.277124},{12.417633,12.392945},{29.468155,-5.559542},{29.037197,-5.756163},{24.611773,-5.833869},{30.410715,-3.969658},{30.251987,-4.537409},{5.446428,14.874999},{17.696426,14.910714},{17.982143,14.910714},{30.339287,14.910714},{17.839287,15.053573},{17.714287,20.964287},{3.107144,20.964287},{17.964287,20.964287},{32.678570,20.964287},{17.839287,20.964287},{5.446428,-5.767858},{17.839287,24.910713},},
segments = {{0,1},{2,3},{2,4},{0,4},{0,5},{6,7},{6,8},{2,6},{6,9},{10,11},{12,13},{13,14},{15,16},{12,16},{17,18},{19,20},{18,21},{19,21},{22,23},{24,25},{22,26},{24,26},{17,27},{15,20},{26,28},{21,26},},
extra = '南'},
vertexes = {{8.289147,-5.834987},{27.916433,1.414077},{10.163883,0.171307},{23.081089,5.610103},{10.220629,5.666916},{19.163111,9.873974},{23.230549,23.218029},{28.688293,19.272846},{28.634661,19.107685},{22.230076,13.410714},{22.230076,13.200761},{33.146404,4.962656},{13.577940,13.410953},{13.577940,13.249896},{2.262265,4.840419},{28.919834,19.016743},{31.325846,16.944416},{16.416157,18.764891},{32.946430,13.410714},{13.506438,13.530057},{13.299086,13.410714},{2.839286,13.410714},{13.991132,24.698746},{9.740532,18.618507},{4.452855,18.482014},},
segments = {{0,1},{2,3},{4,5},{6,7},{7,8},{9,10},{10,11},{12,13},{13,14},{8,15},{15,16},{8,17},{9,18},{19,20},{20,21},{9,12},{12,19},{17,19},{22,23},{17,23},{23,24},},
extra = '参'},
vertexes = {{7.035714,-3.821429},{28.750000,-3.821429},{28.750000,8.107143},{17.928572,8.107143},{17.785713,8.107143},{7.071428,8.107143},{17.910713,18.232143},{32.839283,18.232143},{17.803570,18.232143},{3.017857,18.232143},{7.035714,-5.857143},{28.821428,-5.678572},{17.857143,24.857143},},
segments = {{0,1},{2,3},{3,4},{4,5},{6,7},{6,8},{8,9},{0,10},{0,5},{1,11},{1,2},{6,12},{3,6},},
extra = '古'},
vertexes = {{8.107143,-4.250000},{27.607143,-4.250000},{8.160714,6.625000},{27.625000,6.625000},{8.107143,-5.750000},{27.678572,-5.750000},{26.107141,13.250000},{9.642858,13.250000},{17.220522,24.680792},{17.809919,24.900055},{18.218723,24.753464},{2.742162,12.051523},{33.211731,12.462699},},
segments = {{0,1},{2,3},{0,4},{0,2},{1,3},{1,5},{6,7},{8,9},{9,10},{8,11},{10,12},},
extra = '合'},
vertexes = {{11.553572,1.625000},{24.125000,1.625000},{11.553572,10.982143},{24.125000,11.017857},{11.553572,-1.089286},{26.321430,16.928570},{9.607142,16.928570},{31.517859,-3.878911},{31.364422,-4.443144},{30.514917,-5.497522},{30.024960,-5.703249},{25.814774,-5.807786},{4.267857,22.946430},{31.500000,22.964287},{4.267857,-5.875000},},
segments = {{0,1},{2,3},{0,4},{0,2},{1,3},{5,6},{7,8},{8,9},{9,10},{10,11},{12,13},{12,14},{7,13},},
extra = '同'},
vertexes = {{9.547345,5.226704},{9.951108,5.370321},{10.428572,4.892857},{8.939721,5.766930},{12.820343,10.750000},{12.820343,10.616438},{28.857143,10.821428},{16.446243,23.178570},{6.607143,23.178570},{12.644411,10.750000},{6.285714,10.750000},{16.661758,23.178570},{28.785713,23.178570},{16.529978,23.073921},{10.428572,-3.964286},{29.714287,-3.964286},{28.785715,17.000000},{15.224877,17.000000},{28.928570,17.000000},{32.892853,17.000000},{15.057262,17.000000},{2.857144,17.000000},{29.732143,4.946429},{10.428572,-5.857143},{29.803572,-5.803572},{2.773103,0.188506},},
segments = {{0,1},{1,2},{0,3},{4,5},{3,5},{4,6},{7,8},{9,10},{11,12},{7,13},{11,13},{4,9},{14,15},{16,17},{18,19},{16,18},{20,21},{17,20},{2,22},{4,17},{6,16},{12,16},{14,23},{2,14},{13,17},{15,24},{15,22},{3,25},},
extra = '君'},
vertexes = {{7.785714,16.428572},{12.464286,16.428572},{2.892857,16.428572},{7.773494,2.709226},{12.985600,4.856527},{7.767857,24.839287},{2.661648,0.658578},{15.315515,0.272829},{26.906796,4.668415},{26.267857,11.767857},{16.446428,11.767857},{30.098654,-4.888467},{29.975121,-5.058442},{28.079079,-5.787566},{27.861822,-5.819264},{23.174366,-5.658784},{32.579304,18.892857},{32.571991,18.699032},{17.049173,18.892857},{16.858139,19.163818},{16.666109,19.256609},{18.995203,24.653145},{13.027362,12.826244},},
segments = {{0,1},{0,2},{3,4},{0,5},{0,3},{3,6},{7,8},{9,10},{11,12},{12,13},{13,14},{14,15},{16,17},{16,18},{18,19},{11,17},{20,21},{20,22},{19,20},},
extra = '均'},
vertexes = {{9.553572,8.017857},{2.910714,8.017857},{16.196428,8.017857},{9.589286,1.928571},{15.678571,1.928571},{3.321429,1.928571},{9.589286,-5.732142},{6.600358,9.707894},{5.303569,13.453845},{14.027805,13.389191},{12.526858,9.730643},{9.571428,15.214286},{2.571428,15.214286},{16.571430,15.214286},{9.589286,21.000000},{15.178571,21.000000},{3.821429,21.000000},{9.589286,24.946428},{31.357143,17.316139},{31.181183,16.725487},{30.515972,15.993386},{30.048958,15.815646},{26.037638,15.710158},{21.625450,11.267858},{27.164215,-0.382145},{32.026161,11.246500},{27.387049,-0.385694},{31.799637,11.287577},{27.127478,-0.586578},{27.298010,-0.574407},{19.607143,11.267858},{31.620005,11.267858},{27.427034,-0.543297},{19.607143,23.178572},{31.339287,23.196428},{19.607143,-5.821429},{21.964643,-5.493667},{33.011723,-5.221230},},
segments = {{0,1},{0,2},{3,4},{3,5},{3,6},{0,3},{7,8},{9,10},{11,12},{11,13},{14,15},{14,16},{14,17},{11,14},{18,19},{19,20},{20,21},{21,22},{23,24},{25,26},{25,27},{24,28},{28,29},{23,30},{27,31},{23,31},{29,32},{26,32},{33,34},{18,34},{30,35},{30,33},{28,36},{32,37},},
extra = '報'},
vertexes = {{21.898893,10.567130},{21.383007,10.363522},{17.970999,10.280582},{22.625000,11.768183},{22.480381,11.246063},{15.000000,20.101294},{14.907722,19.737633},{9.231945,9.461295},{14.982143,21.053572},{3.232143,21.053572},{17.910713,21.053572},{22.589287,21.053572},{17.767857,21.053572},{32.589287,21.053572},{17.839285,24.875000},{32.632881,11.294015},{27.033072,17.235153},{3.005351,11.634465},{8.510724,17.182241},{26.702175,6.219821},{26.759495,6.075459},{18.351339,-1.404718},{32.553169,-5.680774},{18.417805,-1.685609},{17.829790,-1.407403},{17.779686,-1.620289},{3.363503,-5.709226},{26.566679,6.264597},{10.337228,5.067775},{10.744657,5.028044},{12.393008,6.250000},{12.178537,6.729963},{18.058260,-1.465189},{10.192704,5.276241},{4.168985,1.332139},{14.495014,8.823580},{12.011221,6.675503},},
segments = {{0,1},{1,2},{3,4},{0,4},{5,6},{6,7},{8,9},{10,11},{8,12},{11,13},{10,12},{5,8},{3,11},{10,14},{15,16},{17,18},{19,20},{20,21},{22,23},{21,23},{24,25},{25,26},{19,27},{28,29},{24,29},{27,30},{30,31},{21,32},{24,32},{33,34},{31,35},{28,33},{33,36},{31,36},},
extra = '変'},
vertexes = {{32.697639,-4.959760},{17.832474,14.220049},{2.965152,-5.161534},{17.304298,14.319595},{3.250000,14.285714},{32.607143,14.285714},{17.978519,24.823261},},
segments = {{0,1},{1,2},{3,4},{1,3},{1,5},{3,6},},
extra = '大'},
vertexes = {{33.160355,-5.277526},{18.075924,8.346316},{18.185917,8.625000},{17.591822,8.625000},{17.678055,8.410980},{2.973883,-5.402044},{17.885807,8.743450},{17.208563,8.625000},{2.910714,8.625000},{17.317184,8.625000},{32.839283,8.625000},{17.714287,18.285713},{29.857143,18.285713},{7.682220,18.285713},{7.356685,18.745502},{17.696428,14.850563},{17.696428,24.875000},{9.652997,24.134939},{3.873808,12.585761},},
segments = {{0,1},{1,2},{3,4},{4,5},{3,6},{2,6},{7,8},{3,9},{7,9},{2,10},{11,12},{11,13},{13,14},{7,15},{11,16},{11,15},{14,17},{14,18},},
extra = '失'},
vertexes = {{13.538686,17.407402},{13.658036,17.258432},{10.172091,2.251053},{3.812365,6.292726},{3.761217,6.422297},{6.522408,17.388487},{2.517858,17.375000},{13.360002,17.375000},{3.268940,4.605328},{10.201632,2.147015},{14.242838,-1.504525},{8.158528,24.854582},{3.172251,-5.307796},{18.357143,-4.107143},{18.357143,-5.821429},{18.357143,6.750000},{31.535713,6.750000},{31.535713,-4.107142},{31.553570,-5.660714},{28.262953,19.254032},{32.090862,13.452762},{32.007328,13.289573},{32.225536,13.179348},{33.366402,11.058063},{18.355133,12.365185},{22.949528,24.669004},{15.977783,12.214600},},
segments = {{0,1},{1,2},{2,3},{3,4},{4,5},{5,6},{5,7},{0,7},{4,8},{9,10},{5,11},{2,9},{9,12},{13,14},{15,16},{13,15},{13,17},{16,17},{17,18},{19,20},{20,21},{21,22},{22,23},{21,24},{24,25},{24,26},},
extra = '始'},
vertexes = {{4.017857,20.803570},{4.017857,14.625001},{17.875000,20.803570},{31.660713,20.803570},{17.839285,24.982143},{31.696430,14.660716},{26.191729,14.650246},{26.268887,14.419517},{18.506748,8.677027},{17.914040,8.478818},{17.910715,-3.961104},{17.731693,-4.579809},{17.004435,-5.402022},{16.501038,-5.596115},{12.318459,-5.701271},{9.142857,14.642857},{17.910715,5.625000},{32.232143,5.625000},{3.589286,5.625000},},
segments = {{0,1},{2,3},{0,2},{2,4},{3,5},{6,7},{7,8},{8,9},{10,11},{11,12},{12,13},{13,14},{6,15},{16,17},{16,18},{9,16},{10,16},},
extra = '字'},
vertexes = {{17.857143,20.857143},{31.714285,20.857143},{17.750000,20.857143},{3.964286,20.857143},{3.928571,15.571427},{31.767857,15.589285},{17.803572,24.875000},{8.732143,14.482143},{27.017857,14.482143},{32.642853,-0.425914},{30.650671,-4.741786},{29.994783,-5.125000},{24.272919,-4.984524},{22.026300,-3.388380},{21.696430,-2.703124},{24.674177,-5.125000},{13.349399,7.821429},{13.349399,7.692462},{2.590308,-5.275174},{21.714287,7.821429},{32.714283,7.821429},{2.964286,7.821429},},
segments = {{0,1},{0,2},{2,3},{3,4},{1,5},{0,6},{7,8},{9,10},{10,11},{12,13},{13,14},{12,15},{16,17},{17,18},{11,15},{19,20},{16,21},{16,19},{14,19},},
extra = '完'},
vertexes = {{17.857143,20.571428},{31.571428,20.571428},{17.750000,20.571428},{4.107143,20.571428},{4.071428,15.178571},{31.625000,15.196428},{17.803572,24.875000},{15.700942,-3.630341},{12.152158,-0.901024},{8.285828,3.936568},{17.821428,-4.028180},{17.533020,-4.276392},{32.719002,-5.183334},{33.078285,-4.912378},{21.870136,-4.855094},{18.050684,-4.294564},{25.455767,-5.195879},{6.915574,0.286447},{5.368543,-2.278134},{17.785713,13.928572},{8.142857,13.928572},{17.821428,5.464286},{28.964287,5.464286},{27.928572,13.928572},{29.628412,-5.194195},{8.853237,6.904310},{9.176409,8.439063},{2.859133,-5.416724},{8.198906,4.167799},},
segments = {{0,1},{0,2},{2,3},{3,4},{1,5},{0,6},{7,8},{8,9},{10,11},{7,11},{12,13},{14,15},{10,15},{14,16},{9,17},{17,18},{19,20},{21,22},{19,23},{16,24},{12,24},{19,21},{10,21},{25,26},{18,27},{25,28},{9,28},},
extra = '定'},
vertexes = {{17.928570,21.214287},{31.785713,21.214287},{17.750000,21.214287},{3.821429,21.214287},{3.767857,16.410713},{31.857143,16.428572},{17.839285,24.875000},{18.354744,3.821428},{18.354744,3.502458},{32.663635,-5.424357},{16.988359,3.821428},{16.988359,3.534956},{3.289663,-5.435714},{17.803570,14.750000},{6.607143,14.750000},{29.357143,14.750000},{17.803570,9.446428},{7.196429,9.375000},{17.886259,9.331013},{28.982143,9.375000},{16.830650,3.821428},{16.629667,3.821428},{3.035714,3.821428},{32.857143,3.821428},{17.803570,10.785714},{17.803570,18.196430},},
segments = {{0,1},{0,2},{2,3},{3,4},{1,5},{0,6},{7,8},{8,9},{10,11},{11,12},{13,14},{13,15},{16,17},{18,19},{16,18},{10,20},{21,22},{20,21},{7,10},{7,23},{18,20},{16,24},{13,25},{13,24},},
extra = '実'},
vertexes = {{10.178571,18.821428},{3.035714,18.821428},{17.750000,18.821428},{10.196428,24.875000},{14.161618,16.152195},{11.300711,5.219717},{11.160637,5.187569},{11.235778,4.808987},{11.394757,4.797752},{15.031199,-0.936828},{4.712971,12.734224},{11.185606,5.074728},{2.721592,-4.939261},{28.625000,-3.739139},{28.476000,-4.294566},{27.614597,-5.392126},{27.225893,-5.561389},{23.121397,-5.678937},{28.625000,15.946430},{28.625000,24.910715},{18.375000,15.946429},{33.196426,15.946429},{22.732115,3.196652},{19.486160,9.849095},},
segments = {{0,1},{0,2},{0,3},{4,5},{5,6},{7,8},{8,9},{6,10},{7,11},{6,11},{7,12},{13,14},{14,15},{15,16},{16,17},{18,19},{13,18},{18,20},{18,21},{22,23},},
extra = '対'},
vertexes = {{14.293391,6.319900},{14.405527,6.066920},{2.309467,-3.412483},{15.321428,7.730233},{15.480556,7.730233},{16.565483,9.636140},{15.321428,-4.035192},{15.179617,-4.577481},{14.488310,-5.465842},{14.059948,-5.651116},{10.496937,-5.752113},{5.517858,15.821429},{15.214286,15.821429},{15.321428,15.821429},{5.517858,10.678572},{15.214286,10.678572},{15.321428,10.678572},{13.997444,6.146658},{5.554086,4.901574},{15.232142,20.982143},{8.972394,20.982143},{5.517858,20.910713},{8.840440,20.982143},{2.601427,4.506982},{10.344040,24.729763},{15.155277,7.198902},{15.321428,7.119875},{29.053570,-3.840033},{28.908228,-4.367200},{28.059168,-5.434675},{27.601688,-5.632397},{23.506086,-5.722145},{29.053570,16.000000},{18.535713,16.000000},{33.178574,16.000000},{29.053570,24.767857},{23.984482,3.079180},{20.885105,9.863136},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{7,8},{8,9},{9,10},{11,12},{12,13},{14,15},{15,16},{0,17},{17,18},{19,20},{21,22},{20,22},{18,23},{20,24},{14,18},{11,21},{11,14},{25,26},{6,26},{3,25},{13,19},{3,16},{13,16},{0,25},{27,28},{28,29},{29,30},{30,31},{32,33},{32,34},{32,35},{27,32},{36,37},},
extra = '射'},
vertexes = {{17.803572,22.375000},{30.910715,22.375000},{4.732142,22.375000},{17.785713,7.250000},{2.928571,7.250000},{17.785713,-5.750000},{32.857143,7.250000},{10.684123,11.408853},{7.666376,18.503460},{27.974586,18.546200},{24.229002,11.083462},},
segments = {{0,1},{0,2},{3,4},{3,5},{0,3},{3,6},{7,8},{9,10},},
extra = '平'},
vertexes = {{5.396596,11.532361},{2.264653,-5.419030},{18.910713,21.232143},{32.696426,21.232143},{5.410714,21.196430},{18.767857,21.232143},{5.410715,11.684848},{18.839285,24.875000},{26.267857,9.017858},{26.160715,8.910715},{14.696428,8.910715},{14.535714,15.035715},{8.285714,15.035715},{26.357143,15.035715},{32.464287,15.035715},{14.678572,15.035715},{26.178572,15.035715},{14.607143,18.500000},{26.267857,18.482143},{13.879736,4.642858},{13.879736,3.935260},{13.776752,3.154978},{29.026480,4.642858},{29.143335,4.345894},{21.194403,-2.418475},{32.711067,-5.676818},{21.272064,-2.735082},{20.390926,-2.410986},{20.320452,-2.703419},{8.073343,-5.631493},{29.170431,4.723842},{20.777533,-2.501166},{8.928572,4.642858},},
segments = {{0,1},{2,3},{4,5},{2,5},{0,6},{4,6},{2,7},{8,9},{9,10},{11,12},{13,14},{11,15},{15,16},{13,16},{10,11},{11,17},{13,18},{8,13},{19,20},{20,21},{22,23},{23,24},{25,26},{24,26},{27,28},{28,29},{22,30},{21,27},{24,31},{27,31},{19,32},{19,22},},
extra = '度'},
vertexes = {{23.624283,20.306189},{21.912107,24.808779},{17.638308,19.766287},{15.404216,24.179987},{9.266683,-5.140252},{7.735010,-5.687908},{11.035978,7.976734},{2.910330,8.035714},{7.416811,-5.728556},{4.082542,-5.619905},{3.674889,15.228478},{10.946429,23.125000},{3.017857,23.125000},{10.946429,15.232143},{2.674747,6.657815},{28.068018,17.196428},{28.068018,17.709108},{27.904221,18.378775},{31.910715,11.678572},{23.535715,11.678572},{23.428572,11.678572},{23.321428,11.678572},{15.464287,11.678572},{23.428572,6.053571},{31.839287,6.053571},{15.446428,6.053571},{31.615675,24.325867},{31.875000,17.196428},{23.428572,17.142857},{15.410715,17.196428},{23.392859,0.928571},{13.678572,0.928571},{33.285717,0.928571},{23.428572,-5.750000},},
segments = {{0,1},{2,3},{4,5},{4,6},{6,7},{5,8},{8,9},{7,10},{11,12},{10,13},{7,14},{11,13},{15,16},{16,17},{18,19},{20,21},{21,22},{19,20},{23,24},{23,25},{17,26},{15,27},{15,28},{28,29},{30,31},{30,32},{22,25},{22,29},{18,27},{18,24},{20,28},{30,33},{20,23},{23,30},},
extra = '弾'},
vertexes = {{29.686869,23.230957},{25.445297,15.877069},{9.897765,16.321299},{5.885544,23.042362},{29.678572,4.178572},{6.964286,4.178572},{29.732143,-4.196428},{5.196428,-4.196428},{29.714287,12.142857},{17.857141,12.142857},{5.857143,12.142857},{29.732143,-5.803572},{17.821428,24.857143},},
segments = {{0,1},{2,3},{4,5},{6,7},{8,9},{9,10},{6,11},{4,8},{4,6},{9,12},},
extra = '当'},
vertexes = {{2.984214,18.033297},{9.767749,24.753138},{7.875000,12.847644},{7.875000,-5.767857},{7.483307,13.009888},{7.568314,13.237438},{10.260203,16.781326},{2.537154,7.702881},{19.938370,-1.521937},{16.492479,3.400643},{27.928572,-3.887398},{27.780542,-4.440749},{27.022165,-5.382633},{26.591644,-5.563688},{22.601774,-5.665709},{27.910715,6.732143},{12.982143,6.732143},{33.089287,6.732143},{22.839287,13.053572},{12.482143,13.053572},{27.946428,13.053572},{33.303574,13.053572},{22.910713,19.982143},{31.374998,19.982143},{14.660714,19.982143},{22.875000,24.732143},},
segments = {{0,1},{2,3},{2,4},{5,6},{4,7},{4,5},{8,9},{10,11},{11,12},{12,13},{13,14},{15,16},{15,17},{18,19},{20,21},{22,23},{18,20},{22,24},{10,15},{15,20},{22,25},{18,22},},
extra = '待'},
vertexes = {{20.427086,18.520023},{12.527290,24.459711},{2.473153,2.940309},{6.222004,13.302210},{26.804562,1.390701},{23.776875,-5.117705},{23.039564,-5.553572},{15.526853,-5.364658},{12.636462,-2.979423},{12.303572,-2.245810},{16.029634,-5.553572},{12.298442,2.454421},{12.517763,2.454421},{29.043879,22.529442},{2.692668,-3.153339},{12.303572,15.839285},{33.223061,2.409446},{27.942072,12.721717},},
segments = {{0,1},{2,3},{4,5},{5,6},{7,8},{8,9},{7,10},{11,12},{12,13},{6,10},{11,14},{9,11},{11,15},{16,17},},
extra = '必'},
vertexes = {{30.660063,20.881775},{25.205080,24.330669},{32.987019,0.933009},{30.774311,-5.168250},{30.323652,-5.236685},{24.220600,1.119412},{24.155239,1.612158},{30.168589,13.260491},{12.883152,-0.578714},{12.455086,-0.640456},{9.247030,-0.546209},{14.233706,-0.066115},{15.269148,11.588971},{21.073126,18.401791},{23.921383,1.714769},{23.817419,1.442666},{24.006174,1.082996},{5.982143,11.589285},{5.892189,9.404252},{2.504795,-5.327076},{32.875000,18.410713},{5.910714,18.375000},{20.937439,24.806404},{5.910714,9.565078},{15.595103,-5.137289},},
segments = {{0,1},{2,3},{3,4},{4,5},{5,6},{6,7},{8,9},{9,10},{8,11},{11,12},{13,14},{14,15},{5,16},{15,16},{12,17},{18,19},{13,20},{13,21},{13,22},{18,23},{17,23},{17,21},{15,24},},
extra = '成'},
vertexes = {{6.936358,-5.457614},{6.457610,-5.673658},{3.418663,-5.768533},{7.732142,-4.036537},{7.594815,-4.576475},{7.746456,7.352012},{12.272548,8.763134},{7.714286,17.464287},{2.821429,17.464287},{11.964285,17.464287},{2.699161,5.840229},{7.732142,24.910715},{30.569733,11.370139},{30.711000,11.110622},{23.101269,-0.202407},{15.799056,11.357143},{15.799056,11.256935},{22.868576,-0.171295},{22.978148,-0.200927},{32.657978,-5.474271},{12.592278,-5.447081},{23.035713,19.000000},{14.178571,19.000000},{31.964285,19.000000},{23.035713,11.392857},{14.928572,11.357143},{30.438480,11.357143},{23.035713,24.892857},},
segments = {{0,1},{1,2},{3,4},{0,4},{5,6},{7,8},{7,9},{5,10},{7,11},{3,5},{5,7},{12,13},{13,14},{15,16},{16,17},{14,18},{14,19},{17,18},{17,20},{21,22},{21,23},{15,24},{15,25},{12,26},{24,26},{21,27},{21,24},},
extra = '技'},
vertexes = {{7.486267,-5.487895},{7.022810,-5.689004},{3.510018,-5.774289},{8.375000,-3.989764},{8.226328,-4.545514},{8.399864,7.405618},{13.786253,8.864269},{2.556665,5.899463},{8.392858,17.392857},{13.607143,17.392857},{2.678571,17.392857},{8.375000,24.910713},{23.936674,10.750000},{23.936674,10.634910},{33.552143,-5.067267},{17.212175,10.532244},{12.252707,-5.193519},{31.785713,10.785714},{17.513472,10.750000},{17.285713,22.821430},{31.767857,22.839287},{17.285715,11.409743},},
segments = {{0,1},{1,2},{3,4},{0,4},{5,6},{5,7},{8,9},{8,10},{3,5},{8,11},{5,8},{12,13},{13,14},{15,16},{12,17},{15,18},{12,18},{19,20},{19,21},{15,21},{17,20},},
extra = '択'},
vertexes = {{23.142857,20.928570},{32.178574,20.928570},{23.000000,20.928570},{14.250000,20.928570},{23.071428,24.892857},{28.357058,19.161453},{26.516825,14.143517},{7.750000,-4.079549},{7.625774,-4.574505},{6.968092,-5.460419},{6.579078,-5.636813},{3.723603,-5.731106},{7.767588,7.550080},{11.811966,8.831443},{2.230516,5.778696},{7.732143,17.482143},{2.517858,17.482143},{11.696428,17.482143},{7.750000,24.892857},{18.683455,12.428572},{18.683455,13.183006},{19.215271,14.137815},{12.414875,-5.513193},{24.271894,-1.734636},{24.842802,-1.795266},{16.373074,1.194065},{16.563120,1.267371},{24.246462,-1.474250},{24.529249,-1.569976},{28.863825,6.767857},{24.461329,-1.395149},{17.877384,19.116310},{21.705032,12.428572},{33.250000,12.428572},{12.642857,12.428572},{21.595432,12.428572},{19.149397,6.773488},{12.803572,6.767857},{33.053574,6.767857},{15.868221,0.235952},{31.742733,-5.552432},},
segments = {{0,1},{2,3},{0,2},{0,4},{5,6},{7,8},{8,9},{9,10},{10,11},{12,13},{12,14},{15,16},{15,17},{7,12},{15,18},{12,15},{19,20},{20,21},{22,23},{23,24},{25,26},{26,27},{24,28},{29,30},{21,31},{27,30},{28,30},{32,33},{19,34},{19,35},{32,35},{25,36},{36,37},{29,38},{29,36},{32,36},{25,39},{24,40},},
extra = '接'},
vertexes = {{30.099556,16.821428},{30.211185,16.575729},{25.451328,11.673658},{32.538982,9.078673},{25.509069,11.449115},{24.999105,11.664272},{24.959375,11.512537},{19.266773,9.625843},{30.248798,16.909779},{25.182833,11.619539},{21.654545,15.342195},{19.928572,16.821428},{33.033493,21.775061},{32.910343,20.487314},{32.731686,20.081404},{29.766323,19.476690},{28.819937,19.688780},{28.700899,19.822172},{31.207638,19.468102},{29.907997,19.464287},{32.304962,19.631210},{21.339287,22.746826},{21.216385,22.346706},{18.580534,18.630222},{21.446428,23.875000},{28.303572,23.875000},{28.410713,23.767857},{21.339287,23.767857},{28.456812,21.084930},{28.410713,21.485365},{4.142857,17.035713},{4.285715,17.035713},{9.785714,17.035713},{9.964286,17.035713},{15.821428,17.035713},{15.678571,17.035713},{10.142858,17.035713},{9.964286,20.071428},{9.785715,20.071428},{4.285714,20.071428},{4.142857,19.928572},{10.142857,20.071428},{15.678572,20.071428},{15.821428,19.928572},{15.821428,14.107143},{15.696428,13.982143},{10.125000,13.982143},{9.964286,13.982143},{9.803572,13.982143},{4.267857,13.982143},{4.142857,14.107143},{9.964286,22.892857},{10.107142,22.892857},{16.928570,22.892857},{9.821429,22.892857},{3.035715,22.892857},{9.964286,11.017857},{10.089285,11.017857},{17.196428,11.017857},{9.839287,11.017857},{2.767858,11.017857},{9.964286,24.964287},{9.964286,8.964286},{17.031050,-5.544991},{16.477554,-5.771567},{12.273053,-5.864659},{17.830849,7.226498},{27.402058,8.048393},{6.056319,6.643648},{17.821428,-4.271894},{17.646685,-4.839629},{17.821428,-0.553571},{17.660713,-0.553571},{2.482143,-0.553571},{17.982143,3.232143},{30.875000,3.232143},{17.982143,-0.553571},{33.267857,-0.553571},{17.821428,3.232143},{17.660713,3.232143},{5.125000,3.232143},},
segments = {{0,1},{1,2},{3,4},{2,4},{5,6},{6,7},{0,8},{5,9},{2,9},{5,10},{0,11},{12,13},{13,14},{15,16},{16,17},{18,19},{15,19},{18,20},{14,20},{21,22},{22,23},{24,25},{25,26},{24,27},{17,28},{28,29},{21,27},{26,29},{30,31},{31,32},{32,33},{34,35},{35,36},{33,36},{37,38},{38,39},{39,40},{37,41},{41,42},{42,43},{44,45},{45,46},{46,47},{48,49},{49,50},{47,48},{51,52},{52,53},{54,55},{51,54},{56,57},{57,58},{59,60},{56,59},{30,40},{30,50},{34,44},{34,43},{51,61},{56,62},{37,51},{47,56},{33,37},{33,47},{63,64},{64,65},{66,67},{66,68},{69,70},{63,70},{71,72},{72,73},{74,75},{71,76},{76,77},{74,78},{79,80},{78,79},{69,71},{66,78},{71,78},},
extra = '撃'},
vertexes = {{2.662835,-5.377188},{6.256722,0.747695},{14.747865,-3.251569},{12.179311,0.680591},{14.517857,10.110055},{15.282127,10.110055},{16.316544,10.413363},{25.472223,1.834839},{25.372656,2.212210},{30.525467,18.197575},{4.107143,16.946428},{14.410715,16.946428},{14.517857,16.946428},{25.234528,1.772604},{19.979910,16.806143},{25.074604,2.247236},{24.980606,1.895557},{14.517857,10.214286},{4.178571,10.214286},{14.517857,3.482142},{4.178571,3.392857},{4.107143,23.571428},{14.446428,23.625000},{33.250000,18.214287},{20.430819,18.214287},{20.051928,18.707455},{19.447063,16.859997},{16.903503,-5.282279},{22.049021,24.726770},{33.101433,-5.290550},{19.456213,17.177996},},
segments = {{0,1},{2,3},{4,5},{5,6},{7,8},{8,9},{10,11},{11,12},{7,13},{14,15},{15,16},{17,18},{19,20},{13,16},{21,22},{18,20},{10,21},{10,18},{9,23},{9,24},{24,25},{4,19},{12,22},{4,17},{12,17},{6,26},{16,27},{25,28},{7,29},{14,26},{25,30},{26,30},},
extra = '敗'},
vertexes = {{7.804331,18.625000},{17.602377,2.411806},{17.813183,2.337032},{2.803571,18.625000},{17.839287,18.625000},{27.747404,18.625000},{33.053574,18.625000},{3.127256,-5.321825},{17.821428,24.892857},{32.572903,-5.316289},},
segments = {{0,1},{1,2},{0,3},{4,5},{0,4},{5,6},{1,7},{2,5},{4,8},{2,9},},
extra = '文'},
vertexes = {{10.160714,21.125000},{3.160714,21.125000},{10.303572,21.125000},{17.160715,21.125000},{10.232143,24.875000},{14.549140,19.016125},{13.002873,14.900899},{6.858788,14.935211},{5.666839,19.079601},{10.232143,4.790287},{10.471180,4.790287},{15.911383,-0.049517},{10.390704,7.000000},{10.390704,6.895010},{10.232143,6.472263},{10.303572,12.875000},{17.696428,12.875000},{10.160714,12.875000},{2.660714,12.875000},{10.178572,7.000000},{2.785714,7.000000},{17.428570,7.000000},{10.285714,7.000000},{2.487574,-2.459284},{10.232143,-5.696429},{31.759018,24.422827},{21.408972,21.495926},{20.794062,21.516876},{20.670927,10.158106},{15.414262,-5.394379},{20.714287,10.421127},{28.803572,12.767857},{33.232143,12.767857},{20.714287,12.767857},{20.714287,21.412291},{28.767857,-5.553571},},
segments = {{0,1},{2,3},{0,2},{0,4},{5,6},{7,8},{9,10},{10,11},{12,13},{13,14},{15,16},{17,18},{15,17},{19,20},{12,21},{12,22},{19,22},{14,23},{9,24},{9,14},{15,19},{25,26},{26,27},{28,29},{28,30},{31,32},{31,33},{33,34},{27,34},{30,33},{31,35},},
extra = '新'},
vertexes = {{7.678572,9.732143},{28.303570,9.732143},{7.678572,-3.053571},{28.303570,-3.053571},{7.678572,22.285713},{28.321426,22.285713},{7.678572,-5.357143},{28.339285,-5.125000},},
segments = {{0,1},{2,3},{4,5},{2,6},{0,2},{0,4},{1,5},{3,7},{1,3},},
extra = '日'},
vertexes = {{11.785714,12.017857},{3.875000,12.017857},{3.839286,1.303571},{11.767858,1.303571},{3.875000,22.517857},{11.767858,22.517857},{3.839286,-1.446429},{21.030214,-1.326298},{17.232656,3.699118},{27.475380,-5.455213},{27.008644,-5.647562},{22.834282,-5.710001},{28.375000,-4.012891},{28.222218,-4.553688},{23.642857,20.428570},{31.714287,20.428570},{28.321430,7.250000},{14.250000,7.250000},{28.428570,7.250000},{33.035717,7.250000},{23.535713,20.428570},{15.678572,20.428570},{23.553572,13.482143},{14.017858,13.482143},{28.410713,13.482143},{33.482140,13.482143},{23.589287,24.946430},},
segments = {{0,1},{2,3},{4,5},{0,3},{0,5},{2,6},{1,4},{1,2},{7,8},{9,10},{10,11},{12,13},{9,13},{14,15},{16,17},{16,18},{18,19},{20,21},{14,20},{22,23},{24,25},{22,24},{12,16},{16,24},{14,26},{14,22},},
extra = '時'},
vertexes = {{32.968311,-5.643765},{14.002384,-1.872478},{13.866795,-1.580919},{13.386440,-1.647530},{13.349660,-1.793886},{3.254355,-5.579592},{6.625000,11.910714},{6.732143,11.910714},{17.875000,11.910714},{18.017857,11.910714},{30.142857,11.910714},{30.017857,11.910714},{18.160713,11.910714},{13.594681,-1.701331},{8.549070,3.839982},{18.123478,6.035714},{17.757063,6.035714},{6.714286,6.035714},{17.886339,6.160051},{18.005926,6.035714},{30.142857,6.142857},{30.035715,6.035714},{18.017857,17.767857},{17.910713,17.767857},{6.696428,17.767857},{18.125000,17.767857},{30.053574,17.767857},{18.017857,22.803572},{32.410713,22.875000},{3.267857,22.875000},{18.017857,9.552752},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{7,8},{8,9},{10,11},{11,12},{9,12},{2,13},{3,14},{3,13},{2,15},{16,17},{16,18},{15,19},{18,19},{20,21},{15,21},{22,23},{23,24},{22,25},{25,26},{27,28},{27,29},{6,24},{6,17},{10,20},{10,26},{18,30},{9,30},{22,27},{9,22},},
extra = '更'},
vertexes = {{9.763349,16.357143},{9.763349,16.157618},{8.961436,14.736118},{8.972482,14.622864},{9.439507,14.659184},{14.939040,10.555285},{15.821428,16.357143},{9.928572,21.642857},{4.214286,21.642857},{10.107142,21.642857},{15.107142,21.642857},{9.585254,16.357143},{3.214286,16.357143},{10.015184,20.645161},{10.017857,24.910715},{3.055850,8.503575},{27.678572,1.625000},{27.553572,1.625000},{8.160715,1.625000},{8.053572,1.625000},{8.125000,7.410715},{27.589285,7.410715},{27.678572,-4.410714},{8.125000,-4.410714},{8.053572,-5.803571},{27.678572,-5.642857},{25.231686,16.097677},{25.365757,16.099874},{32.909805,8.952102},{25.231665,16.357143},{25.231665,16.202286},{18.512676,9.862604},{32.535713,16.357143},{25.030193,16.357143},{24.851467,16.357143},{18.892857,16.357143},{25.428572,21.642857},{31.428570,21.642857},{25.285715,21.642857},{19.714285,21.642857},{25.357143,20.432940},{25.357143,24.928572},},
segments = {{0,1},{1,2},{3,4},{4,5},{0,6},{7,8},{9,10},{0,11},{11,12},{7,9},{0,13},{7,14},{7,13},{3,15},{2,3},{16,17},{17,18},{18,19},{20,21},{22,23},{23,24},{19,20},{19,23},{16,21},{22,25},{16,22},{26,27},{27,28},{29,30},{26,30},{26,31},{29,32},{29,33},{33,34},{34,35},{36,37},{36,38},{38,39},{33,40},{36,41},{36,40},},
extra = '替'},
vertexes = {{7.375000,19.464287},{7.535715,19.464287},{28.392857,19.464287},{28.553570,15.125001},{28.392857,14.964286},{7.535715,14.964286},{7.375000,15.125001},{28.553570,19.464287},{7.375000,23.803570},{7.517858,23.946428},{28.410713,23.946428},{28.553570,23.803570},{15.482143,2.053571},{15.339286,2.053571},{6.446428,2.053571},{6.321428,2.053571},{6.321428,6.607143},{6.428572,6.607143},{15.357143,6.607143},{15.482143,6.607143},{15.482143,-1.899343},{6.382444,-3.118531},{6.250000,11.107142},{3.000000,11.107142},{15.482143,11.017857},{32.607143,11.107142},{6.392857,11.107142},{6.276206,-3.117201},{2.853248,-3.557935},{15.482143,-5.732143},{21.084597,6.821428},{21.084597,6.102805},{20.797932,5.334098},{31.052738,6.834141},{31.159744,6.630897},{25.351870,-1.430076},{25.153870,-1.413800},{32.931381,-5.493541},{17.704535,-5.215178},{18.535715,6.821428},{30.949474,6.821428},},
segments = {{0,1},{1,2},{3,4},{4,5},{5,6},{2,7},{8,9},{9,10},{10,11},{3,7},{0,6},{7,11},{0,8},{12,13},{13,14},{14,15},{16,17},{17,18},{18,19},{20,21},{22,23},{24,25},{22,26},{24,26},{21,27},{27,28},{15,21},{16,22},{15,16},{20,29},{19,24},{12,19},{12,20},{30,31},{31,32},{33,34},{34,35},{32,36},{35,36},{35,37},{36,38},{30,39},{30,40},{33,40},},
extra = '最'},
vertexes = {{17.839285,17.074154},{17.695799,17.035713},{2.623144,0.624267},{33.088776,0.692469},{32.428570,17.035713},{3.357142,17.035713},{17.821428,1.321429},{10.321428,1.321429},{25.250000,1.321429},{17.839285,24.839285},{17.839285,-5.696428},},
segments = {{0,1},{1,2},{0,3},{0,4},{1,5},{6,7},{6,8},{0,9},{6,10},{0,6},},
extra = '本'},
vertexes = {{13.654986,16.424971},{13.073375,16.500278},{12.500000,17.142857},{8.267857,12.832167},{8.551091,12.832167},{12.603230,6.763481},{22.887344,24.787020},{23.454409,25.000660},{23.847321,24.857571},{8.325356,17.142857},{8.114186,15.993052},{2.177057,1.935864},{8.267857,24.946428},{8.267858,15.961009},{8.267857,-5.732143},{33.525719,16.791590},{2.892857,17.142857},{23.522354,3.714286},{23.522354,3.488166},{23.519888,3.244455},{33.253635,-5.430043},{13.117292,-5.551847},{23.357143,11.035714},{31.571428,11.035714},{23.141754,3.789462},{15.321428,3.714286},{23.250000,11.035714},{15.321428,11.035714},{31.571428,3.714286},{17.303572,16.446428},{23.267857,16.446428},{29.696428,16.446428},{23.303572,6.733408},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{7,8},{0,6},{9,10},{10,11},{9,12},{10,13},{3,13},{3,14},{8,15},{9,16},{2,9},{17,18},{18,19},{19,20},{19,21},{22,23},{24,25},{22,26},{26,27},{17,24},{17,28},{29,30},{30,31},{25,27},{24,32},{23,28},{22,32},{22,30},},
extra = '検'},
vertexes = {{31.471416,22.927105},{26.424505,18.097427},{32.854351,9.571409},{26.162611,14.027550},{8.902499,18.177362},{4.124762,22.611559},{2.681808,9.507284},{9.683011,13.590393},{16.724709,4.714286},{16.724709,4.467108},{2.918093,-4.645552},{32.792774,-4.407774},{18.642544,4.470685},{18.715534,4.714286},{17.785713,4.912185},{18.055042,4.912185},{23.517857,15.553572},{23.410715,15.553572},{12.410714,15.553572},{16.705330,21.357143},{17.825623,24.732489},{23.517857,9.803572},{17.892857,9.714286},{23.428572,21.357143},{17.678572,9.714286},{12.392858,9.714286},{17.785713,9.607143},{12.392858,21.357143},{32.857143,4.714286},{2.892857,4.714286},{17.714287,4.714286},{17.785713,-5.678572},},
segments = {{0,1},{2,3},{4,5},{6,7},{8,9},{9,10},{11,12},{12,13},{14,15},{13,15},{16,17},{17,18},{19,20},{21,22},{19,23},{24,25},{22,26},{19,27},{24,26},{13,28},{8,29},{8,30},{18,25},{18,27},{16,21},{16,23},{30,31},{14,30},{14,26},},
extra = '楽'},
vertexes = {{19.196430,12.482143},{31.446428,12.482143},{8.017858,-3.982143},{2.803571,-4.017857},{32.803570,-4.017857},{19.196430,-4.017857},{19.160715,24.732143},{8.017858,16.732143},},
segments = {{0,1},{2,3},{4,5},{2,5},{0,6},{0,5},{2,7},},
extra = '止'},
vertexes = {{8.749702,20.982143},{32.160713,20.982143},{8.224273,21.216143},{3.027523,13.406495},{9.928984,24.663731},{9.625000,15.982142},{28.696426,15.982142},{3.899541,-5.544850},{14.845281,1.845740},{15.036623,1.831636},{7.499705,6.661769},{14.948467,1.933711},{19.727127,8.343408},{21.554430,-3.952569},{33.075115,-0.862658},{31.543196,-5.837391},{27.016554,10.746164},{26.719189,10.964286},{5.642857,10.964286},},
segments = {{0,1},{0,2},{2,3},{2,4},{5,6},{7,8},{8,9},{8,10},{11,12},{8,11},{9,11},{9,13},{14,15},{15,16},{17,18},{16,17},},
extra = '気'},
vertexes = {{22.785715,11.750000},{30.535715,11.750000},{22.660713,11.750000},{22.535713,11.750000},{14.392857,11.750000},{14.267857,11.750000},{22.660713,16.321430},{22.535713,16.321430},{14.392857,16.321430},{14.267857,16.321430},{22.785713,16.321430},{30.392857,16.321430},{22.750000,20.964285},{31.321430,20.964285},{22.128317,20.964285},{22.571428,20.964285},{22.660713,7.017858},{14.357142,6.928572},{32.357143,6.928572},{14.497950,20.964285},{14.239938,21.407295},{24.161055,24.744970},{13.845218,20.788507},{14.267857,20.614925},{16.574947,24.902700},{10.396951,16.861908},{14.021068,21.300360},{3.976488,6.148456},{9.629250,12.382995},{9.960475,22.404158},{5.509508,24.534573},{7.344903,16.793350},{2.839851,18.573387},{17.696428,1.660714},{2.875000,1.660714},{17.803572,1.660714},{32.946430,1.660714},{17.750000,4.892857},{17.750000,-5.785714},},
segments = {{0,1},{2,3},{3,4},{0,2},{4,5},{6,7},{7,8},{8,9},{10,11},{6,10},{12,13},{14,15},{12,15},{16,17},{16,18},{14,19},{19,20},{14,21},{5,17},{22,23},{9,23},{5,9},{2,16},{6,12},{2,6},{20,24},{22,25},{22,26},{20,26},{27,28},{29,30},{31,32},{33,34},{35,36},{33,35},{33,37},{33,38},},
extra = '準'},
vertexes = {{25.250000,22.839287},{31.482143,22.839287},{31.625000,22.696430},{25.160713,14.017858},{19.196430,14.017858},{19.107143,18.482143},{25.160713,18.482143},{19.196430,22.839287},{31.625000,18.482143},{31.482143,18.482143},{25.339287,18.482143},{31.482143,14.017858},{25.339287,14.017858},{31.625000,14.160714},{13.375000,18.482143},{13.267857,18.482143},{19.017857,14.017858},{13.375000,14.017858},{13.267857,14.125000},{19.017857,22.839287},{13.375000,22.839287},{13.267857,22.732143},{25.250000,25.035715},{19.107143,25.035715},{6.957829,22.950203},{4.521719,24.396263},{8.848907,21.446384},{5.441805,13.452112},{2.855747,14.747087},{5.564661,13.380234},{7.491929,12.055680},{5.848521,-0.286423},{8.031577,4.890691},{3.626934,-4.862864},{26.522585,-1.628161},{24.897274,0.390876},{22.979048,3.144879},{27.389746,-2.539350},{26.575026,-1.782750},{33.044426,-5.525909},{30.491455,-4.382577},{33.272316,-5.453756},{29.823532,-0.104812},{30.107141,0.045152},{31.916718,1.109749},{22.249666,-4.260865},{25.451284,-3.678626},{12.625000,10.375000},{32.892857,10.464286},{12.405329,3.170729},{11.867116,0.108443},{11.124887,-1.889361},{19.722004,-4.724054},{17.571430,-5.068038},{15.379111,-5.494458},{9.200141,-5.367591},{9.232895,-5.499143},{12.514449,3.155348},{17.535715,3.214286},{33.321430,3.214286},{14.845605,-5.585683},{12.625000,6.293717},{12.556767,5.191005},{15.910714,6.910714},{30.625000,6.910714},},
segments = {{0,1},{1,2},{3,4},{5,6},{0,7},{8,9},{9,10},{11,12},{3,12},{6,10},{11,13},{5,14},{14,15},{4,16},{16,17},{17,18},{7,19},{19,20},{20,21},{0,22},{4,5},{7,23},{3,6},{0,6},{5,7},{15,18},{15,21},{2,8},{8,13},{24,25},{24,26},{27,28},{27,29},{29,30},{31,32},{31,33},{34,35},{35,36},{37,38},{34,38},{39,40},{37,40},{39,41},{34,42},{42,43},{43,44},{45,46},{47,48},{49,50},{50,51},{45,52},{53,54},{55,56},{52,53},{57,58},{36,59},{36,58},{54,60},{53,58},{61,62},{47,61},{49,57},{51,55},{49,62},{63,64},},
extra = '濃'},
vertexes = {{7.411653,20.528326},{7.879047,20.728094},{20.910713,3.553571},{20.910713,12.089286},{20.910713,20.660713},{14.321428,12.125000},{14.321428,3.571428},{14.321428,20.660713},{27.625000,20.660713},{31.482143,20.660713},{27.607143,3.571428},{32.375000,3.553571},{7.946429,3.553571},{3.410714,3.553571},{7.946428,12.125000},{2.875000,12.125000},{27.607143,12.125000},{32.875000,12.125000},{7.166751,20.712221},{9.902953,24.735321},{3.180751,16.132257},{3.129539,-5.611469},{6.847445,-0.113862},{14.144012,-5.377856},{13.530469,-0.644768},{22.855293,-5.355928},{21.085032,-0.504675},{32.631958,-5.619460},{28.663410,-0.009473},},
segments = {{0,1},{2,3},{3,4},{5,6},{5,7},{8,9},{1,7},{4,7},{4,8},{2,10},{10,11},{6,12},{12,13},{2,6},{12,14},{1,14},{14,15},{3,16},{16,17},{3,5},{5,14},{8,16},{10,16},{18,19},{0,18},{18,20},{21,22},{23,24},{25,26},{27,28},},
extra = '無'},
vertexes = {{9.123329,7.228675},{13.914367,8.746429},{2.585658,5.181946},{3.632981,17.196125},{2.257422,11.958223},{9.107143,17.357143},{13.214286,17.357143},{3.890275,17.357143},{9.107143,-5.785714},{9.107143,24.892857},{4.682055,22.707943},{23.566132,18.678572},{23.566132,18.532822},{14.496505,2.537079},{28.783905,18.678572},{28.783905,18.551661},{16.948252,-4.791069},{29.625000,-4.570224},{27.820917,-5.359000},{32.724949,18.678572},{27.637161,-5.390625},{24.563015,-5.295767},{18.138311,18.678572},{18.020060,18.838610},{17.709814,18.978123},{19.938000,24.733246},{14.028875,12.141595},},
segments = {{0,1},{0,2},{3,4},{5,6},{3,7},{5,7},{0,8},{5,9},{0,5},{3,10},{11,12},{12,13},{14,15},{15,16},{17,18},{17,19},{18,20},{20,21},{11,22},{22,23},{14,19},{11,14},{24,25},{24,26},{23,24},},
extra = '物'},
vertexes = {{30.464287,-3.573683},{30.308687,-4.112018},{29.364447,-5.293948},{28.974888,-5.465371},{23.892021,-5.576419},{6.607143,22.285713},{17.892857,22.321428},{30.428572,22.321428},{30.464287,5.428571},{17.964287,5.428571},{6.617567,5.428571},{6.111713,5.083093},{17.928572,13.964286},{6.642857,13.964286},{30.464287,13.964286},{6.607143,10.229725},{6.604784,10.098735},{5.843088,5.138724},{17.928572,-5.464285},{2.368195,-5.327264},},
segments = {{0,1},{1,2},{2,3},{3,4},{5,6},{6,7},{8,9},{9,10},{10,11},{12,13},{12,14},{15,16},{16,17},{0,8},{7,14},{8,14},{5,13},{13,15},{9,18},{6,12},{9,12},{17,19},{11,17},},
extra = '用'},
vertexes = {{4.196428,-3.464286},{31.642857,-3.464286},{31.642857,-5.607142},{31.642857,16.571426},{4.196428,16.553572},{4.196428,-5.732142},{17.732143,16.339287},{9.892858,16.250000},{17.750000,9.107142},{25.571428,9.107142},{25.571428,16.250000},{9.875000,9.107142},{25.589285,1.910714},{17.767859,1.910714},{9.875000,1.910714},{17.732143,22.482143},{32.589283,22.482143},{3.089286,22.482143},},
segments = {{0,1},{1,2},{1,3},{0,4},{0,5},{6,7},{8,9},{6,10},{8,11},{12,13},{13,14},{7,11},{11,14},{9,10},{9,12},{6,8},{8,13},{15,16},{6,15},{15,17},},
extra = '画'},
vertexes = {{12.375000,3.961146},{12.217053,3.472059},{5.615616,-5.428827},{12.375000,4.839286},{23.964287,4.892858},{23.964287,-5.714286},{20.218166,11.607143},{20.218166,11.346348},{32.667873,3.638835},{15.770927,11.607143},{15.770927,11.376009},{3.246566,3.444880},{17.785713,17.767857},{17.910713,17.767857},{28.767857,17.767857},{28.910715,17.767857},{17.660713,17.767857},{6.875000,17.767857},{6.750000,17.767857},{28.910715,11.732142},{28.785715,11.607143},{17.785713,11.714285},{17.678572,11.607143},{6.857142,11.607143},{6.750000,11.714285},{17.892857,11.607143},{6.839285,23.839287},{17.696430,23.839287},{17.875000,23.839287},{28.803574,23.839287},{28.910715,23.732143},},
segments = {{0,1},{1,2},{0,3},{4,5},{6,7},{7,8},{9,10},{10,11},{12,13},{13,14},{14,15},{12,16},{16,17},{17,18},{19,20},{6,20},{21,22},{9,22},{9,23},{23,24},{6,25},{21,25},{26,27},{28,29},{29,30},{27,28},{12,21},{12,27},{18,24},{18,26},{15,19},{15,30},},
extra = '界'},
vertexes = {{4.817481,12.887799},{2.677341,18.062298},{25.712885,10.321428},{25.712885,10.686218},{25.651407,10.968118},{29.621201,17.472490},{29.684093,17.242994},{21.711727,12.799092},{30.539467,-5.519125},{30.020063,-5.741713},{26.889591,-5.813010},{21.713192,12.669203},{31.214285,-4.342554},{31.069101,-4.863615},{21.606758,12.662482},{16.457478,14.471468},{21.678572,0.250000},{21.785715,0.250000},{31.107141,0.250000},{21.571428,0.250000},{12.714286,0.250000},{31.214285,0.250000},{12.589286,0.250000},{13.035714,17.464287},{21.678572,5.285714},{21.785713,5.285714},{31.107143,5.285714},{12.589286,5.285714},{12.714286,5.285714},{21.571430,5.285714},{31.214285,5.285714},{12.589286,10.232142},{21.607143,10.321428},{31.142857,10.321428},{21.750000,10.321428},{21.678572,-5.500000},{12.589286,-5.767857},{6.664300,7.235701},{7.110500,6.886410},{2.927113,-5.201569},{7.731022,11.133306},{7.221628,7.918947},{2.137461,4.686259},{32.928574,21.321430},{19.750000,21.321430},{7.750000,21.285715},{19.571430,21.321430},{7.750000,11.263029},{19.660715,24.875000},},
segments = {{0,1},{2,3},{3,4},{5,6},{6,7},{8,9},{9,10},{4,11},{12,13},{8,13},{14,15},{16,17},{17,18},{16,19},{19,20},{18,21},{20,22},{5,23},{24,25},{25,26},{27,28},{28,29},{26,30},{24,29},{7,11},{31,32},{2,33},{32,34},{2,34},{11,14},{16,35},{24,32},{30,33},{16,24},{21,30},{12,21},{22,36},{22,27},{27,31},{37,38},{38,39},{40,41},{37,41},{37,42},{43,44},{45,46},{44,46},{40,47},{45,47},{44,48},},
extra = '痛'},
vertexes = {{27.635052,12.747859},{26.892857,11.928572},{28.264725,13.430767},{8.821428,11.928572},{8.081859,12.668141},{8.121717,12.783631},{7.536589,13.453891},{22.996096,20.201508},{22.455307,20.254511},{19.687759,24.760582},{26.021770,15.628105},{22.927149,19.602770},{15.625848,23.136124},{10.541201,16.316261},{9.990312,16.256197},{31.557657,-1.016328},{29.809050,-5.105335},{29.150545,-5.500000},{10.041546,15.735845},{26.306831,15.596420},{26.270041,15.305469},{24.417362,-5.347331},{22.437128,-3.707577},{22.142859,-3.046833},{15.526657,23.339867},{13.562972,4.214286},{13.562972,3.996798},{4.147476,-5.488635},{24.815212,-5.500000},{31.903763,20.388651},{27.724602,24.452164},{5.620407,19.932323},{15.401031,23.321430},{5.392857,23.321430},{22.142857,4.214286},{31.214285,4.214286},{13.071428,4.214286},{4.428572,4.214286},{22.178572,11.928572},{13.071428,11.928572},{13.107143,5.964286},{2.516667,10.373363},{33.053394,10.463837},},
segments = {{0,1},{0,2},{3,4},{4,5},{5,6},{7,8},{8,9},{10,11},{7,11},{12,13},{13,14},{15,16},{16,17},{14,18},{6,18},{10,19},{2,20},{19,20},{21,22},{22,23},{12,24},{25,26},{26,27},{21,28},{19,29},{7,30},{14,31},{32,33},{24,32},{34,35},{36,37},{17,28},{25,36},{25,34},{1,38},{3,39},{38,39},{23,34},{34,38},{36,40},{39,40},{6,41},{2,42},},
extra = '発'},
vertexes = {{6.464286,7.982143},{29.232141,7.982143},{29.267857,-3.017857},{6.482143,-3.017857},{14.768869,18.857914},{6.464286,18.857143},{29.250000,18.857143},{6.464286,-5.750000},{17.140850,24.687874},{29.267857,-5.517857},},
segments = {{0,1},{2,3},{4,5},{4,6},{3,7},{0,5},{0,3},{4,8},{2,9},{1,6},{1,2},},
extra = '白'},
vertexes = {{7.947433,19.250000},{9.734072,24.778910},{14.392857,9.142857},{4.250000,9.142857},{4.232143,19.232143},{14.357143,19.250000},{4.232143,-2.017857},{4.232143,-4.946429},{14.392857,-2.000000},{29.485876,-4.111439},{27.550533,-4.933955},{27.369507,-4.963373},{23.163546,-4.833738},{31.947111,19.078583},{31.946428,19.232143},{20.586529,19.232143},{20.163040,19.342669},{17.229055,13.070849},{22.115726,24.942513},{26.012377,4.264265},{21.158678,11.163598},},
segments = {{0,1},{2,3},{0,4},{0,5},{3,6},{3,4},{6,7},{6,8},{2,8},{2,5},{9,10},{10,11},{11,12},{9,13},{13,14},{14,15},{15,16},{16,17},{16,18},{19,20},},
extra = '的'},
vertexes = {{11.500000,11.446428},{11.625000,11.446428},{28.267857,11.446428},{28.410713,11.446428},{28.410713,6.446429},{28.267857,6.446429},{11.625000,6.446429},{11.500000,6.446429},{17.461025,16.561586},{17.310728,16.428570},{11.607142,16.428570},{17.577560,16.428570},{28.285713,16.428570},{28.410713,16.303570},{11.500000,16.321428},{28.303572,1.375000},{11.589285,1.375000},{28.410713,1.482143},{17.999805,21.446428},{3.196429,21.446428},{18.178831,21.446428},{32.660713,21.446428},{18.381845,24.800505},{5.267858,-3.767857},{32.910717,-3.767857},{5.232143,15.339286},{5.232143,-5.803571},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{6,7},{8,9},{9,10},{11,12},{12,13},{8,11},{10,14},{15,16},{15,17},{18,19},{20,21},{18,20},{7,16},{0,14},{0,7},{4,17},{3,13},{3,4},{8,18},{18,22},{23,24},{23,25},{23,26},},
extra = '直'},
vertexes = {{32.964287,23.321428},{16.571428,23.321428},{18.053572,17.089285},{31.214287,17.107143},{31.214287,8.107143},{18.071428,8.107143},{29.638573,4.540380},{27.312641,-2.337665},{20.996374,-2.007115},{19.366577,4.482706},{9.484863,10.267857},{9.484863,10.095937},{8.265931,5.954945},{8.296552,5.742315},{9.232094,5.830311},{14.597781,-0.424642},{9.357143,20.071428},{14.482143,20.089287},{5.283072,20.089287},{9.303180,10.267857},{9.356940,12.705161},{2.553571,10.267857},{14.875000,10.267857},{2.543991,-4.962816},{4.958033,20.269266},{6.185850,24.518578},{2.596053,14.430140},{33.214283,-4.928572},{15.035714,-4.928572},},
segments = {{0,1},{2,3},{4,5},{2,5},{3,4},{6,7},{8,9},{10,11},{11,12},{13,14},{14,15},{16,17},{16,18},{19,20},{16,20},{19,21},{10,19},{10,22},{13,23},{24,25},{24,26},{18,24},{12,13},{27,28},},
extra = '短'},
vertexes = {{12.500000,10.133471},{13.258373,10.133471},{14.515523,10.245458},{22.390430,21.142857},{22.390430,21.026937},{17.933144,14.200946},{25.264374,13.732143},{27.157694,18.106039},{25.303572,1.839286},{31.589287,1.839286},{17.928572,1.839286},{25.125000,1.839286},{25.303572,7.839285},{31.589287,7.839285},{17.928572,7.839285},{25.125000,7.839285},{5.375000,-1.410714},{5.375000,-4.232143},{17.928572,-4.160714},{25.160713,-4.160714},{5.375000,11.236521},{4.721935,11.400506},{25.267859,-4.160714},{33.267857,-4.160714},{12.482143,12.017857},{33.035713,21.142857},{12.500000,-1.392857},{22.275650,21.142857},{15.571429,21.142857},{15.571428,16.857143},{7.473216,22.375000},{4.541000,11.471414},{5.339286,12.017857},{33.053574,16.875000},{2.839286,22.375000},{18.209812,13.732143},{31.982141,13.732143},{13.625000,22.375000},{17.928572,-5.750000},{17.465363,13.568537},{17.928572,13.372836},{23.583502,24.814028},{2.101945,5.406177},{17.628330,14.050241},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{8,9},{10,11},{12,13},{8,11},{14,15},{12,15},{16,17},{18,19},{16,20},{20,21},{22,23},{19,22},{0,24},{3,25},{0,26},{3,27},{27,28},{16,26},{28,29},{30,31},{21,32},{24,32},{25,33},{30,34},{6,35},{6,36},{30,37},{5,35},{18,38},{39,40},{14,40},{10,18},{10,14},{6,12},{8,19},{8,12},{3,41},{21,42},{2,39},{39,43},{5,43},{21,31},},
extra = '確'},
vertexes = {{10.196428,10.471015},{10.411607,10.471015},{16.328836,4.872490},{10.330812,14.500000},{10.330812,14.383473},{10.115831,13.621890},{10.103318,23.088726},{3.063420,21.590912},{15.449409,24.572475},{17.035715,14.500000},{10.178571,14.500000},{2.821428,14.500000},{10.196428,22.968025},{10.196428,-5.625000},{2.259536,0.950332},{27.392048,7.294587},{31.642799,-1.832902},{31.518469,-2.049141},{31.749231,-2.180959},{32.983047,-5.465093},{17.937338,-3.582990},{14.995171,-3.888375},{24.174768,23.918884},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{6,8},{3,9},{10,11},{3,10},{6,12},{10,12},{0,13},{0,5},{5,14},{15,16},{16,17},{17,18},{18,19},{17,20},{20,21},{20,22},},
extra = '私'},
vertexes = {{23.711277,5.559853},{23.278038,5.364471},{20.110292,5.266341},{24.482143,6.902351},{24.344936,6.387761},{24.482143,24.875000},{15.294764,9.675410},{18.843063,18.947199},{9.053572,11.024901},{9.343964,11.024901},{13.808482,6.083016},{9.175507,14.892857},{9.175507,14.788779},{9.040833,14.262875},{8.964807,23.066418},{2.897287,21.768789},{2.182154,1.867042},{13.964286,14.892857},{9.035714,14.892857},{2.785714,14.892857},{13.087102,24.219297},{9.053572,-5.660714},{15.229198,-5.181955},{30.300594,7.521532},{33.175522,10.168442},{29.368364,19.072205},},
segments = {{0,1},{1,2},{3,4},{0,4},{3,5},{6,7},{8,9},{9,10},{11,12},{12,13},{14,15},{13,16},{11,17},{18,19},{11,18},{14,20},{14,18},{8,21},{8,13},{22,23},{24,25},},
extra = '秒'},
vertexes = {{31.037621,21.777149},{28.229406,17.722673},{25.321989,14.361562},{24.840488,13.875653},{19.709579,11.133521},{15.831561,9.503703},{30.969414,21.915140},{15.640007,9.577041},{25.157846,14.345140},{25.174419,14.170030},{15.501893,17.317570},{15.313251,17.341663},{18.770290,19.317867},{22.106501,17.013865},{18.655849,19.464115},{22.388998,16.793539},{30.844526,21.910713},{21.612120,21.910713},{21.542168,22.053419},{20.389250,20.839102},{16.645218,18.059666},{23.538441,24.576717},{23.707624,24.809376},{9.053572,11.012477},{9.324246,11.012477},{12.011984,8.157839},{2.265347,1.854921},{2.281120,1.441776},{2.927917,21.749239},{2.801444,21.823689},{8.985031,14.477544},{5.550562,6.940250},{4.710851,5.473772},{12.691478,7.416467},{5.147483,22.154257},{13.831446,6.091836},{8.364223,22.778042},{9.131334,14.892857},{9.024536,22.943226},{12.179421,23.872471},{2.785714,14.892857},{13.964286,14.892857},{9.053572,-5.660714},{13.106133,24.181747},{32.984119,8.195042},{29.940430,3.658400},{26.789497,-0.021498},{25.848154,-0.935451},{20.107199,-3.716790},{15.060329,-5.533684},{26.483051,-0.054596},{26.515608,-0.362217},{32.906559,8.351318},{15.557155,3.010508},{15.327378,3.050953},{14.888521,-5.458720},{23.185972,2.735499},{19.463697,5.220338},{19.453775,5.425713},{23.212576,8.339285},{23.129404,8.513555},{21.668707,7.046558},{23.532742,2.472812},{17.010263,3.870186},{25.379772,11.234248},{25.700418,11.658187},},
segments = {{0,1},{1,2},{3,4},{4,5},{0,6},{5,7},{2,8},{8,9},{3,9},{10,11},{12,13},{12,14},{13,15},{16,17},{17,18},{6,16},{8,15},{18,19},{14,19},{10,20},{21,22},{18,21},{14,20},{23,24},{24,25},{26,27},{28,29},{30,31},{31,32},{25,33},{28,34},{33,35},{34,36},{30,37},{36,38},{26,32},{38,39},{37,40},{37,41},{37,38},{23,30},{23,42},{39,43},{44,45},{45,46},{47,48},{48,49},{46,50},{50,51},{47,51},{44,52},{53,54},{49,55},{56,57},{57,58},{52,59},{59,60},{60,61},{56,62},{58,61},{50,62},{53,63},{64,65},{60,64},{58,63},},
extra = '移'},
vertexes = {{3.273426,-5.031044},{10.978922,0.166381},{15.496385,15.857142},{15.496385,15.178682},{15.611615,14.348927},{23.576788,7.537922},{29.448011,3.584194},{29.411589,3.464470},{29.590273,3.410960},{31.723604,1.766153},{23.163267,12.018892},{15.179317,5.899192},{14.990112,5.893657},{14.995393,5.762470},{11.250464,3.145616},{17.915735,3.206985},{9.882992,9.173811},{9.869899,9.354416},{17.725563,3.205112},{7.846969,10.334683},{11.055127,3.085270},{3.353222,2.975773},{17.803570,15.910714},{32.107143,15.857142},{17.750000,21.607143},{3.642857,21.607143},{3.750000,15.857142},{17.857143,21.607143},{32.000000,21.607143},{3.714286,11.178571},{17.803570,24.946430},{32.178570,11.214285},{17.821428,-5.857142},{31.880184,-5.012358},{24.237530,-0.087570},},
segments = {{0,1},{2,3},{3,4},{5,6},{6,7},{7,8},{8,9},{10,11},{11,12},{12,13},{13,14},{7,15},{16,17},{4,17},{14,18},{15,18},{16,19},{14,20},{20,21},{2,22},{22,23},{24,25},{2,26},{24,27},{27,28},{12,16},{26,29},{24,30},{22,24},{23,31},{15,32},{33,34},},
extra = '索'},
vertexes = {{4.305355,4.822182},{2.122916,-2.448477},{13.628566,-0.093852},{11.786342,5.077866},{11.615705,20.764551},{7.496936,14.024824},{7.219495,14.002967},{7.249746,13.655507},{4.090117,9.024088},{10.874542,13.292120},{12.802053,9.557840},{12.711337,9.404233},{12.925156,9.279710},{13.719647,7.359859},{7.697585,24.687931},{3.984950,17.809519},{3.897123,8.913316},{3.825720,17.706924},{8.297793,9.155364},{2.669384,18.830225},{8.285714,-5.928572},{2.353737,8.829803},{18.035713,7.410714},{30.089287,7.410714},{18.035713,-3.571429},{30.107143,-3.571429},{18.035713,18.035713},{18.035713,24.857143},{18.035713,-5.749999},{30.125000,18.017857},{30.125000,24.839287},{30.125000,-5.732143},{33.267857,18.017857},{14.303572,18.017857},},
segments = {{0,1},{2,3},{4,5},{5,6},{6,7},{7,8},{9,10},{10,11},{11,12},{12,13},{14,15},{8,16},{15,17},{11,18},{17,19},{16,18},{18,20},{6,17},{16,21},{22,23},{24,25},{26,27},{22,26},{24,28},{22,24},{29,30},{25,31},{23,29},{23,25},{29,32},{26,33},{26,29},},
extra = '紺'},
vertexes = {{4.305355,4.822182},{2.122916,-2.448477},{11.615705,20.764551},{7.496936,14.024824},{7.219495,14.002967},{7.249746,13.655507},{4.090117,9.024088},{10.875310,13.291845},{12.808658,9.554141},{12.721350,9.406013},{12.900835,9.301769},{13.608872,7.610203},{7.697585,24.687931},{3.984950,17.809519},{3.897123,8.913316},{3.825720,17.706924},{8.297553,9.155112},{2.669384,18.830225},{8.285714,-5.928572},{2.353737,8.829803},{13.628566,-0.093852},{11.786342,5.077866},{30.071951,-5.697594},{17.623920,-0.718545},{27.252493,2.849231},{21.479845,6.123209},{30.131937,21.033237},{30.202410,20.900219},{24.225586,12.378335},{33.090546,6.373813},{18.683825,19.800980},{24.119715,12.402761},{18.124422,19.838127},{29.934944,21.035713},{19.516432,21.035713},{19.280708,21.427227},{15.537295,6.860873},{14.441395,15.487036},{21.416075,24.804434},},
segments = {{0,1},{2,3},{3,4},{4,5},{5,6},{7,8},{8,9},{9,10},{10,11},{12,13},{6,14},{13,15},{9,16},{15,17},{14,16},{16,18},{4,15},{14,19},{20,21},{22,23},{24,25},{26,27},{27,28},{28,29},{30,31},{30,32},{28,31},{26,33},{33,34},{34,35},{31,36},{32,37},{35,38},{32,35},},
extra = '終'},
vertexes = {{4.305355,4.822182},{2.122916,-2.448477},{13.628566,-0.093852},{11.786342,5.077866},{11.615705,20.764551},{7.496936,14.024824},{7.219495,14.002967},{7.249746,13.655507},{4.090117,9.024088},{10.874542,13.292120},{12.802053,9.557840},{12.711337,9.404233},{12.925156,9.279710},{13.719647,7.359859},{7.697585,24.687931},{3.984950,17.809519},{3.897123,8.913316},{3.825720,17.706924},{8.297793,9.155364},{2.669384,18.830225},{8.285714,-5.928572},{2.353737,8.829803},{16.630337,15.191628},{16.891607,15.322678},{17.321428,14.892857},{32.907478,-0.644065},{30.194109,-5.284200},{29.514139,-5.642857},{20.737516,-5.468762},{17.654575,-3.184408},{17.321428,-2.495579},{16.098629,15.528496},{21.237740,-5.642858},{27.693810,21.623905},{27.905384,21.560680},{24.874895,14.928571},{24.392857,14.928571},{24.392857,5.964286},{17.321428,5.964286},{31.785713,14.928571},{31.839285,5.964286},{27.579603,21.607143},{19.788456,21.607143},{19.557375,21.942453},{31.839285,4.517856},{20.854778,24.761898},{14.628206,13.233232},},
segments = {{0,1},{2,3},{4,5},{5,6},{6,7},{7,8},{9,10},{10,11},{11,12},{12,13},{14,15},{8,16},{15,17},{11,18},{17,19},{16,18},{18,20},{6,17},{16,21},{22,23},{23,24},{25,26},{26,27},{28,29},{29,30},{22,31},{28,32},{33,34},{34,35},{36,37},{37,38},{24,36},{35,39},{37,40},{35,36},{41,42},{42,43},{33,41},{27,32},{30,38},{24,38},{39,40},{40,44},{43,45},{31,46},{31,43},},
extra = '絶'},
vertexes = {{24.232143,21.303572},{32.982143,21.303572},{24.089285,21.303572},{15.446428,21.303572},{24.089287,15.839286},{16.696430,15.839286},{24.232143,15.839286},{31.660713,15.839286},{24.160713,24.946430},{15.767858,11.374999},{32.821430,11.392857},{15.767858,6.910715},{32.875000,6.946427},{4.279214,4.840961},{2.183657,-2.435428},{11.679527,20.737110},{7.292769,13.867579},{7.039853,13.854988},{7.057658,13.566985},{4.046801,9.340356},{10.871344,13.496986},{12.795910,9.871515},{12.701224,9.709287},{12.899412,9.595104},{13.787540,7.540343},{7.778187,24.708439},{4.045126,17.648361},{3.909796,17.627375},{3.883794,9.249547},{2.632019,18.833231},{8.218443,9.457323},{8.214286,-5.785714},{2.107235,9.163624},{13.196911,-0.225069},{11.666378,4.942549},{20.517857,5.871497},{20.404461,5.472962},{13.532403,-5.325710},{20.517857,6.696428},{33.407627,-1.584463},{32.147491,-5.260310},{31.553053,-5.642857},{28.770353,-5.493021},{27.414972,-4.209557},{27.160715,-3.595722},{29.132088,-5.642857},{27.160713,6.767858},},
segments = {{0,1},{0,2},{2,3},{4,5},{6,7},{4,6},{0,8},{0,4},{9,10},{9,11},{10,12},{13,14},{15,16},{16,17},{17,18},{18,19},{20,21},{21,22},{22,23},{23,24},{25,26},{26,27},{19,28},{27,29},{22,30},{17,27},{28,30},{30,31},{28,32},{33,34},{35,36},{36,37},{35,38},{39,40},{40,41},{42,43},{43,44},{42,45},{41,45},{44,46},},
extra = '続'},
vertexes = {{4.279214,4.840961},{2.183657,-2.435428},{11.679527,20.737110},{7.292769,13.867579},{7.039853,13.854988},{7.057658,13.566985},{4.046801,9.340356},{10.871344,13.496986},{12.795910,9.871515},{12.701224,9.709287},{12.899412,9.595104},{13.787540,7.540343},{7.778187,24.708439},{4.045126,17.648361},{3.909796,17.627375},{3.883794,9.249547},{2.632019,18.833231},{8.218443,9.457323},{8.214286,-5.785714},{2.107235,9.163624},{13.196911,-0.225069},{11.666378,4.942549},{14.175016,-3.214696},{20.875212,1.106635},{19.619745,4.624428},{16.770859,8.382524},{23.803572,-4.339272},{23.671824,-4.878203},{23.158451,-5.528711},{22.716375,-5.711502},{20.141869,-5.801724},{29.464285,18.035715},{17.714285,18.035715},{29.482143,23.410713},{16.982143,23.410713},{14.964286,12.535714},{23.785713,12.535714},{29.607143,12.535714},{32.928574,12.535714},{29.500000,12.535714},{23.803572,8.508050},{23.803572,11.113593},{24.517467,8.758148},{33.257301,-3.197317},{32.070827,8.575076},{28.410734,4.437261},},
segments = {{0,1},{2,3},{3,4},{4,5},{5,6},{7,8},{8,9},{9,10},{10,11},{12,13},{13,14},{6,15},{14,16},{9,17},{4,14},{15,17},{17,18},{15,19},{20,21},{22,23},{24,25},{26,27},{27,28},{28,29},{29,30},{31,32},{33,34},{35,36},{37,38},{36,39},{37,39},{26,40},{36,41},{41,42},{40,42},{31,33},{31,37},{42,43},{44,45},},
extra = '緑'},
vertexes = {{10.232143,1.696429},{4.125000,1.696429},{15.910714,1.696429},{10.232143,6.767857},{10.232143,-3.553572},{4.089286,-3.589286},{4.089286,-5.839285},{15.946428,-3.589286},{4.089286,6.767857},{15.946428,6.767857},{15.964285,-5.392858},{9.905685,15.486003},{9.871986,15.970815},{10.818872,16.356638},{10.232143,15.216427},{10.460325,15.332535},{16.877190,10.325070},{10.087846,15.500007},{12.924635,16.362585},{15.160312,21.289787},{10.316936,23.821156},{3.201149,23.045033},{10.267857,16.375000},{2.732143,16.375000},{16.587217,16.372932},{15.621458,24.641060},{2.622960,8.345653},{10.232143,9.053572},{10.232143,23.674847},{6.082155,18.220760},{4.995717,20.965748},{24.321428,-4.049097},{24.223238,-4.494907},{23.645855,-5.383520},{23.386209,-5.515131},{21.024950,-5.617111},{24.321428,8.549429},{18.810696,2.508410},{24.285713,23.214287},{19.142857,23.214287},{21.573261,11.828395},{19.459471,17.658392},{32.017857,-4.071802},{31.925514,-4.469701},{31.322069,-5.371889},{31.030148,-5.521372},{28.785854,-5.632205},{32.017857,8.440849},{26.909481,2.728191},{26.767857,23.196428},{32.017857,23.196428},{29.466230,12.028630},{27.171066,17.670492},},
segments = {{0,1},{0,2},{0,3},{0,4},{4,5},{5,6},{4,7},{1,5},{1,8},{3,9},{3,8},{2,9},{7,10},{2,7},{11,12},{12,13},{14,15},{15,16},{11,17},{14,17},{18,19},{20,21},{13,22},{22,23},{18,24},{20,25},{11,26},{13,18},{14,27},{22,28},{20,28},{29,30},{31,32},{32,33},{33,34},{34,35},{36,37},{36,38},{31,36},{38,39},{40,41},{42,43},{43,44},{44,45},{45,46},{47,48},{49,50},{47,50},{42,47},{51,52},},
extra = '翻'},
vertexes = {{27.233265,19.920324},{25.966507,19.354923},{25.250000,20.071430},{20.021873,13.244991},{19.750456,13.146222},{19.750456,12.936999},{10.974594,7.987948},{30.544838,23.384501},{10.714285,7.178571},{10.594508,7.298348},{28.232143,1.500000},{28.107143,1.500000},{10.821428,1.500000},{10.714285,1.500000},{28.125000,7.267857},{28.232143,7.160714},{15.678572,20.071430},{15.607142,13.107142},{2.892857,13.107142},{19.643064,13.107142},{15.750001,13.107142},{20.078232,13.107142},{32.857143,13.107142},{6.071428,20.071430},{10.714285,-4.571429},{28.142859,-4.571429},{10.714285,-5.750000},{15.678572,24.857141},{28.232143,-5.589286},{2.941589,4.194734},},
segments = {{0,1},{1,2},{0,3},{4,5},{5,6},{0,7},{8,9},{6,9},{10,11},{11,12},{12,13},{8,14},{14,15},{2,16},{17,18},{4,19},{19,20},{17,20},{21,22},{3,21},{16,23},{24,25},{3,4},{24,26},{13,24},{8,13},{16,27},{16,17},{10,15},{25,28},{10,25},{6,29},},
extra = '者'},
vertexes = {{33.518414,17.091980},{33.369049,15.131282},{33.220596,14.644905},{32.754578,13.987803},{29.955673,13.761532},{28.833738,14.028516},{31.510483,13.754818},{30.072128,13.750000},{28.454220,15.792466},{20.267857,19.803829},{20.211929,19.524641},{17.340609,12.747567},{28.410713,16.194174},{20.267857,23.482143},{28.392859,23.500000},{13.696428,-4.341637},{13.565681,-4.858936},{13.008366,-5.560263},{12.563332,-5.746923},{9.990113,-5.838707},{10.058908,12.841690},{8.418967,16.619230},{7.787068,20.035715},{9.393040,24.627447},{4.985241,7.855396},{2.316186,-5.406377},{5.000000,8.003373},{13.696428,9.878911},{15.423560,10.073307},{4.985020,8.896723},{5.000000,20.035715},{13.678572,20.035715},{2.456625,8.636125},{9.107143,-0.642857},{9.107143,6.535715},{20.118021,9.107143},{20.118021,8.354795},{19.816038,7.544006},{31.088024,9.123174},{31.202623,8.925100},{25.266619,-0.918895},{25.080984,-0.936423},{33.202770,-5.456993},{18.000000,9.107143},{16.840300,-5.520010},},
segments = {{0,1},{1,2},{2,3},{4,5},{3,6},{6,7},{4,7},{5,8},{9,10},{10,11},{8,12},{13,14},{12,14},{9,13},{15,16},{16,17},{17,18},{18,19},{20,21},{22,23},{24,25},{24,26},{27,28},{27,29},{22,30},{29,30},{22,31},{26,29},{27,31},{15,27},{29,32},{33,34},{35,36},{36,37},{38,39},{39,40},{37,41},{40,41},{40,42},{35,43},{35,38},{41,44},},
extra = '般'},
vertexes = {{12.156519,-5.163023},{7.088227,-1.930964},{6.696428,-1.195656},{6.696428,16.232143},{6.359769,16.568802},{6.506879,16.961607},{32.411644,0.146142},{27.887867,-5.076235},{27.191135,-5.375000},{12.852048,-5.375000},{6.066629,17.420029},{22.848627,22.601782},{23.052393,22.544855},{19.043446,16.308222},{22.722425,22.589287},{11.284221,22.589287},{11.076042,22.969021},{30.232143,7.017857},{18.160713,7.017857},{6.732143,7.017857},{18.160713,16.267857},{30.232143,16.267857},{30.285713,5.392857},{3.017012,14.580749},{12.460451,24.761135},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{7,8},{0,9},{5,10},{11,12},{12,13},{14,15},{15,16},{11,14},{17,18},{18,19},{8,9},{13,20},{3,20},{13,21},{18,20},{2,19},{3,19},{17,22},{17,21},{10,23},{16,24},{10,16},},
extra = '色'},
vertexes = {{32.732140,22.732143},{25.839287,22.732143},{23.247568,20.253887},{20.623285,24.026194},{8.132483,24.791901},{2.404030,18.347391},{6.446428,12.631642},{6.446428,-5.839286},{5.974921,12.825639},{6.053652,13.051738},{9.364596,17.788902},{1.958524,8.295964},{12.658860,10.388137},{10.292029,-0.868369},{17.375000,16.946428},{23.303572,16.946428},{11.589286,16.946428},{17.357143,24.428572},{17.357143,-5.250000},{23.276207,1.210895},{21.416597,10.324403},{29.750000,-4.103287},{29.611319,-4.625499},{28.914015,-5.490330},{28.479040,-5.671649},{25.027597,-5.741643},{29.732143,13.089286},{25.017857,13.089286},{33.232143,13.089286},},
segments = {{0,1},{2,3},{4,5},{6,7},{6,8},{9,10},{8,11},{8,9},{12,13},{14,15},{14,16},{14,17},{14,18},{19,20},{21,22},{22,23},{23,24},{24,25},{26,27},{26,28},{21,26},},
extra = '術'},
vertexes = {{14.393520,10.821428},{14.393520,10.090898},{14.740963,9.154581},{3.367536,-5.549860},{19.558065,-2.279186},{20.816963,-2.354049},{26.431623,5.446429},{20.006069,-1.771069},{8.352364,0.132311},{8.594463,0.223717},{19.430326,-1.949495},{20.110556,-2.069331},{20.823006,-2.250243},{13.535714,10.821428},{21.892857,18.071428},{13.535714,18.071428},{13.392858,18.071428},{5.464286,18.071428},{21.821428,10.821428},{13.392858,10.821428},{5.464286,10.821428},{30.428572,18.071428},{30.428572,10.821428},{21.964285,10.821428},{12.279316,5.490665},{2.553571,5.446429},{33.196430,5.446429},{3.500001,23.250000},{13.428573,23.250000},{21.928570,23.250000},{32.285713,23.250000},{31.576136,-5.666524},{7.688568,-0.745990},},
segments = {{0,1},{1,2},{3,4},{4,5},{6,7},{8,9},{9,10},{11,12},{5,12},{7,10},{0,13},{14,15},{15,16},{16,17},{0,18},{13,19},{19,20},{14,21},{22,23},{18,23},{7,11},{24,25},{6,24},{6,26},{27,28},{29,30},{28,29},{2,24},{8,24},{14,29},{15,28},{14,18},{13,15},{17,20},{5,31},{21,22},{8,32},},
extra = '要'},
vertexes = {{7.875000,16.767857},{7.597074,17.045784},{7.638262,17.160690},{7.143137,17.658237},{29.875000,-3.783229},{29.708652,-4.336185},{28.698723,-5.506028},{28.271442,-5.679492},{22.670170,-5.777377},{23.244980,22.817310},{23.431013,22.761719},{19.539196,16.828098},{12.103713,22.803572},{11.894411,23.174437},{29.875000,9.625000},{18.589287,9.625000},{18.482143,9.625000},{8.012685,9.625000},{7.903414,9.525158},{29.875000,2.142857},{18.571430,2.142857},{18.571430,16.821430},{29.821430,16.821430},{7.355273,2.142857},{7.869425,8.771342},{6.367581,2.399029},{2.458333,-5.285068},{3.616094,14.302770},{13.070842,24.760263},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{6,7},{7,8},{9,10},{10,11},{9,12},{12,13},{14,15},{15,16},{16,17},{17,18},{19,20},{11,21},{11,22},{20,23},{0,21},{15,20},{15,21},{18,24},{24,25},{23,25},{14,22},{4,19},{14,19},{0,18},{25,26},{3,27},{13,28},{3,13},},
extra = '角'},
vertexes = {{26.875000,22.875000},{8.839285,22.875000},{8.125000,-4.125000},{27.517857,-4.125000},{27.625000,-4.125000},{8.196428,3.625000},{27.517857,3.625000},{27.625000,3.517858},{8.125000,-5.732142},{27.625000,-5.589286},{8.375000,8.517857},{27.303572,8.517857},{27.321428,13.285715},{8.357143,13.285715},{33.000000,18.107143},{2.928571,18.107143},},
segments = {{0,1},{2,3},{3,4},{5,6},{6,7},{2,8},{2,5},{4,7},{4,9},{10,11},{12,13},{14,15},},
extra = '言'},
vertexes = {{13.410715,23.660713},{4.196428,23.660713},{4.035714,4.857143},{13.178572,4.892858},{13.232143,-3.696429},{4.053572,-3.732143},{4.035714,-5.464286},{3.982142,9.625000},{13.410715,9.625000},{4.000000,14.321428},{13.392858,14.321428},{2.375000,19.053572},{14.696429,19.053572},{25.196430,12.589286},{16.339287,12.589286},{33.625000,12.589286},{25.214287,24.821430},{25.214287,-5.714286},},
segments = {{0,1},{2,3},{4,5},{5,6},{2,5},{3,4},{7,8},{9,10},{11,12},{13,14},{13,15},{13,16},{13,17},},
extra = '計'},
vertexes = {{13.553572,23.660713},{4.196428,23.660713},{4.035714,4.857143},{13.178572,4.892858},{13.232143,-3.696429},{4.053572,-3.732143},{4.035714,-5.464286},{3.982142,9.625000},{13.410715,9.625000},{4.000000,14.321428},{13.392858,14.321428},{2.375000,19.053572},{14.696429,19.053572},{32.941936,0.608804},{30.142122,-4.965630},{29.458284,-5.357143},{21.908453,-5.203579},{19.018860,-3.136981},{18.678572,-2.439161},{22.354334,-5.357143},{18.678572,11.071428},{31.357143,11.107143},{31.357143,22.785713},{18.071430,22.785713},{31.392857,9.071428},},
segments = {{0,1},{2,3},{4,5},{5,6},{2,5},{3,4},{7,8},{9,10},{11,12},{13,14},{14,15},{16,17},{17,18},{16,19},{20,21},{15,19},{22,23},{21,24},{21,22},{18,20},},
extra = '記'},
vertexes = {{12.803572,23.660713},{4.196428,23.660713},{14.089286,19.053572},{2.375000,19.053572},{4.017857,4.875000},{12.821428,4.892858},{4.017857,-3.732143},{4.017857,-5.482143},{12.839285,-3.732143},{3.982142,9.625000},{12.910715,9.625000},{4.000000,14.321428},{12.892858,14.321428},{33.324665,17.567633},{32.210682,14.175603},{31.584166,13.767857},{29.284691,13.945833},{28.125673,15.105636},{27.892857,15.686424},{29.700823,13.767857},{18.821428,20.411615},{18.738371,20.065870},{14.819959,12.542045},{18.821428,23.750000},{27.875000,23.767857},{30.790342,9.496490},{30.911743,9.281203},{24.433907,-0.915871},{24.293413,-0.951286},{32.977757,-5.416953},{24.466713,-1.034871},{18.703995,7.638674},{24.192047,-0.971484},{15.205747,-5.436573},{30.659637,9.482143},{16.125000,9.482143},},
segments = {{0,1},{2,3},{4,5},{6,7},{6,8},{4,6},{5,8},{9,10},{11,12},{13,14},{14,15},{16,17},{17,18},{16,19},{20,21},{21,22},{15,19},{23,24},{18,24},{20,23},{25,26},{26,27},{27,28},{29,30},{27,30},{28,31},{28,32},{32,33},{34,35},{25,34},},
extra = '設'},
vertexes = {{12.589286,23.660713},{4.125000,23.660713},{13.910715,19.053572},{2.375000,19.053572},{12.714286,14.321428},{4.000000,14.321428},{3.982142,9.625000},{12.732143,9.625000},{4.017857,4.875000},{12.642858,4.892858},{12.660715,-3.732143},{4.017857,-3.732143},{4.017857,-5.482143},{24.762468,11.392857},{33.362804,-5.167538},{18.067232,11.074628},{14.083027,-5.247568},{18.094843,11.298015},{18.216436,11.392857},{31.571426,11.428571},{18.035715,23.250000},{31.535713,23.250000},},
segments = {{0,1},{2,3},{4,5},{6,7},{8,9},{10,11},{11,12},{8,11},{9,10},{13,14},{15,16},{17,18},{13,18},{13,19},{20,21},{17,20},{19,21},{15,17},},
extra = '訳'},
vertexes = {{12.339286,23.660713},{4.196428,23.660713},{13.589285,18.982143},{2.375000,18.982143},{12.410715,14.160714},{3.982142,14.160714},{3.982142,9.375000},{12.410715,9.375000},{4.017857,4.553571},{12.428572,4.571428},{12.464286,-4.000000},{4.035714,-4.035714},{4.017857,-5.803571},{18.071428,-4.535714},{18.071428,13.892857},{24.964287,-4.535714},{33.357140,-4.535714},{15.107142,-4.535714},{24.946430,10.232143},{32.589283,10.232143},{24.946430,22.553570},{16.446428,22.553570},{32.803570,22.553570},},
segments = {{0,1},{2,3},{4,5},{6,7},{8,9},{10,11},{11,12},{8,11},{9,10},{13,14},{15,16},{13,15},{13,17},{18,19},{20,21},{20,22},{18,20},{15,18},},
extra = '証'},
vertexes = {{12.803572,23.660713},{4.196428,23.660713},{14.089286,19.053572},{2.375000,19.053572},{4.017857,4.875000},{12.821428,4.892858},{4.017857,-3.732143},{4.017857,-5.482143},{12.839285,-3.732143},{3.982142,9.625000},{12.910715,9.625000},{4.000000,14.321428},{12.892858,14.321428},{28.410830,18.053572},{28.410830,18.824438},{28.076267,19.745445},{20.494980,18.053572},{20.494980,18.814909},{20.874546,19.775808},{18.554548,24.611994},{30.478037,24.687466},{24.535713,11.035714},{32.107143,11.035714},{24.428570,11.035714},{17.142857,11.035714},{24.446428,3.482143},{15.446429,3.482143},{33.339287,3.482143},{24.446428,18.053572},{16.553572,18.053572},{32.839287,18.053572},{24.482143,-5.732142},},
segments = {{0,1},{2,3},{4,5},{6,7},{6,8},{4,6},{5,8},{9,10},{11,12},{13,14},{14,15},{16,17},{17,18},{18,19},{15,20},{21,22},{23,24},{21,23},{25,26},{25,27},{16,28},{16,29},{13,30},{13,28},{25,31},{21,25},{21,28},},
extra = '詳'},
vertexes = {{12.232143,23.660713},{4.089285,23.660713},{13.375001,19.053572},{2.375000,19.053572},{3.946429,4.875000},{12.321428,4.892858},{3.946429,-3.732143},{12.339285,-3.732143},{3.946429,-5.482143},{3.910714,9.625000},{12.375000,9.625000},{3.928571,14.321428},{12.357142,14.321428},{14.583817,-3.452514},{17.143963,3.328370},{22.013662,17.142521},{22.160017,17.068972},{30.538754,11.220558},{29.101658,10.660649},{26.381063,14.505890},{28.737432,10.611242},{25.460121,10.720381},{15.563363,10.324353},{17.009546,19.288330},{23.477648,23.375000},{16.803572,23.375000},{32.009491,23.375000},{26.692886,5.210270},{21.533375,9.141075},{29.043839,-1.514185},{27.527138,-5.142604},{26.906778,-5.517857},{22.761021,-5.378733},{21.017805,-4.025266},{20.732143,-3.389143},{23.126945,-5.517857},{20.732143,4.517857},{33.415764,-3.136071},{30.057148,3.743424},},
segments = {{0,1},{2,3},{4,5},{6,7},{5,7},{6,8},{4,6},{9,10},{11,12},{13,14},{15,16},{17,18},{16,19},{18,20},{20,21},{16,22},{15,23},{24,25},{24,26},{17,26},{15,24},{27,28},{29,30},{30,31},{32,33},{33,34},{32,35},{31,35},{34,36},{37,38},},
extra = '認'},
vertexes = {{12.339286,23.660713},{4.196428,23.660713},{4.017857,4.553571},{12.428572,4.571428},{12.464286,-4.000000},{4.035714,-4.035714},{4.017857,-5.803571},{3.982142,9.375000},{12.410715,9.375000},{12.410715,14.160714},{3.982142,14.160714},{2.375000,18.982143},{13.589285,18.982143},{18.107143,-3.982143},{31.160715,-3.982143},{18.107143,-5.750000},{18.107143,5.071428},{31.178572,5.071429},{31.196428,-5.589287},{22.604816,23.464287},{16.428572,23.464287},{30.071430,17.571430},{21.752327,17.571430},{22.726351,23.464287},{32.285717,23.464287},{21.624960,17.571430},{16.964287,17.571430},{30.089287,9.875000},{20.240810,9.875000},{33.375000,9.875000},{15.517858,9.875000},},
segments = {{0,1},{2,3},{4,5},{5,6},{2,5},{3,4},{7,8},{9,10},{11,12},{13,14},{13,15},{13,16},{16,17},{14,18},{14,17},{19,20},{21,22},{23,24},{19,23},{25,26},{22,25},{27,28},{27,29},{28,30},{22,28},{21,27},{19,22},},
extra = '語'},
vertexes = {{23.750000,15.857143},{16.357143,15.857143},{23.928572,15.857143},{31.750000,15.857143},{23.839287,21.446428},{15.232142,21.446428},{32.767857,21.446428},{23.839287,24.946430},{15.285715,11.178572},{32.750000,11.178572},{15.250000,6.750000},{32.821426,6.785714},{11.660715,23.660713},{4.017857,23.660713},{12.696429,19.053572},{2.375000,19.053572},{3.857143,4.857143},{11.714286,4.892858},{3.875000,-3.732143},{11.732143,-3.732143},{3.857143,-5.464286},{3.839285,9.625000},{11.767858,9.625000},{3.857143,14.321428},{11.750000,14.321428},{13.769413,-5.240548},{20.437201,6.976192},{33.387081,-0.771851},{32.010468,-4.874598},{31.380280,-5.285714},{28.483868,-5.117688},{27.086271,-3.825581},{26.839287,-3.235235},{28.893623,-5.285714},{26.839287,6.910715},},
segments = {{0,1},{2,3},{0,2},{4,5},{4,6},{4,7},{0,4},{8,9},{8,10},{9,11},{12,13},{14,15},{16,17},{18,19},{17,19},{18,20},{16,18},{21,22},{23,24},{25,26},{27,28},{28,29},{30,31},{31,32},{30,33},{29,33},{32,34},},
extra = '読'},
vertexes = {{31.718174,22.289438},{29.088543,17.927618},{18.981558,22.343914},{16.653694,17.604946},{23.173784,17.506088},{23.933311,17.540907},{32.640812,11.397109},{22.015362,18.154495},{16.088820,11.343795},{24.414852,24.748226},{32.220993,7.111208},{29.274324,2.272025},{15.808938,1.977067},{18.638479,7.112637},{12.589286,23.660713},{4.125000,23.660713},{13.910715,19.053572},{2.375000,19.053572},{4.017857,4.875000},{12.642858,4.892858},{4.017857,-3.732143},{4.017857,-5.482143},{12.660715,-3.732143},{3.982142,9.625000},{12.732143,9.625000},{4.000000,14.321428},{12.714286,14.321428},{24.535715,5.880317},{24.535713,10.250000},{24.522491,4.975050},{14.706066,-5.291004},{33.228806,-5.173386},},
segments = {{0,1},{2,3},{4,5},{5,6},{7,8},{7,9},{4,7},{10,11},{12,13},{14,15},{16,17},{18,19},{20,21},{20,22},{18,20},{19,22},{23,24},{25,26},{27,28},{27,29},{29,30},{29,31},},
extra = '談'},
vertexes = {{32.033016,22.489594},{29.956335,16.098341},{22.314453,16.278669},{20.173502,22.469763},{26.282013,12.437749},{33.133404,1.880438},{26.245337,12.308703},{19.589642,1.635154},{19.571430,12.535714},{26.285713,-1.892857},{33.000000,12.535714},{26.285713,24.892857},{16.838985,21.120962},{14.378875,24.202055},{16.796337,13.319838},{14.044513,16.413208},{10.625000,23.517857},{4.232142,23.517857},{12.660714,18.910713},{2.446429,18.910713},{10.821428,14.178572},{3.928571,14.178572},{3.910714,9.517857},{10.839285,9.517857},{3.767857,4.839285},{10.839285,4.875000},{10.892857,-3.392857},{3.803571,-3.446429},{3.767857,-5.232143},{24.263885,-5.194413},{23.931486,-5.113092},{16.906679,-1.197638},{13.004969,-4.930987},{33.265190,-5.083428},{13.428572,8.035714},{16.892857,8.035714},},
segments = {{0,1},{2,3},{4,5},{6,7},{4,8},{6,9},{4,10},{4,11},{4,6},{12,13},{14,15},{16,17},{18,19},{20,21},{22,23},{24,25},{26,27},{27,28},{24,27},{25,26},{29,30},{30,31},{31,32},{29,33},{34,35},{31,35},},
extra = '謎'},
vertexes = {{2.627503,0.331634},{7.883096,7.721896},{22.357143,-3.936162},{22.190460,-4.550098},{21.500780,-5.371815},{21.022358,-5.562385},{17.273857,-5.662943},{14.178572,9.662647},{14.090812,9.283429},{6.829833,-5.435009},{14.142857,12.714287},{3.071429,12.714287},{17.857143,12.714287},{22.285713,12.714287},{22.428572,12.714287},{32.750000,12.714287},{17.821428,20.267857},{30.017857,20.267857},{6.589286,20.267857},{17.821428,24.857141},{32.968338,0.172074},{27.724426,7.774675},},
segments = {{0,1},{2,3},{3,4},{4,5},{5,6},{7,8},{8,9},{10,11},{12,13},{10,12},{13,14},{14,15},{16,17},{16,18},{7,10},{16,19},{12,16},{2,13},{20,21},},
extra = '赤'},
vertexes = {{33.231705,4.262708},{33.048164,4.561538},{32.717045,0.790928},{32.519779,0.510704},{30.622223,-0.440907},{30.337137,-0.500000},{23.552322,-0.495093},{21.244732,-0.122334},{21.112844,-0.013659},{20.572021,1.459194},{20.517857,1.783173},{31.267857,12.857142},{20.571430,12.857142},{20.107143,23.071430},{31.214287,23.071430},{31.267857,11.982143},{10.150846,-3.240984},{6.710713,0.371590},{4.764395,3.347755},{10.410714,-3.137912},{33.011650,-4.824341},{33.401623,-4.551262},{19.905935,-4.828026},{14.918819,-4.326701},{10.771648,-3.511052},{2.308417,-5.454885},{2.397462,-5.717992},{10.494353,-3.348784},{4.580593,3.282178},{4.225307,0.723744},{3.278164,-2.821413},{10.428572,6.071428},{16.678570,6.071428},{9.928572,20.642857},{3.607143,20.642857},{16.142857,20.642857},{9.946428,24.946428},{9.946428,13.821428},{10.410714,13.821428},{17.000000,13.821428},{2.750000,13.821428},{20.060991,-4.839244},{26.975254,-4.837053},{4.762514,7.121083},{4.861755,8.846395},{4.577716,4.457519},},
segments = {{0,1},{0,2},{2,3},{3,4},{4,5},{6,7},{7,8},{8,9},{9,10},{11,12},{13,14},{5,6},{11,15},{10,12},{11,14},{16,17},{17,18},{16,19},{20,21},{22,23},{23,24},{25,26},{24,27},{19,27},{28,29},{29,30},{31,32},{33,34},{33,35},{33,36},{33,37},{31,38},{19,31},{38,39},{37,40},{37,38},{22,41},{41,42},{20,42},{43,44},{43,45},{18,45},{25,30},{18,28},},
extra = '起'},
vertexes = {{21.435593,15.992653},{22.285715,16.373844},{23.023479,15.877457},{21.888182,22.928572},{15.321428,22.928572},{21.995516,22.835848},{24.008295,16.238523},{11.946239,0.492270},{32.621323,0.536917},{8.842529,19.229246},{3.706808,23.804050},{18.879200,-5.069896},{18.522781,-4.999722},{8.176429,-0.492631},{2.714285,10.785714},{8.178572,10.785714},{32.939651,-4.954918},{2.866283,-4.816044},},
segments = {{0,1},{1,2},{3,4},{3,5},{5,6},{2,6},{0,7},{6,8},{9,10},{11,12},{12,13},{14,15},{11,16},{13,17},{13,15},},
extra = '込'},
vertexes = {{29.267857,21.125000},{20.044422,21.125000},{14.375001,21.125000},{14.303572,8.267857},{30.696428,8.267857},{21.362858,24.813734},{14.303572,13.785714},{29.285713,13.785714},{30.767857,0.017857},{14.357143,-0.035714},{8.842529,19.229246},{3.706808,23.804050},{18.879200,-5.069896},{18.522781,-4.999722},{8.176429,-0.492631},{2.714285,10.785714},{8.178572,10.785714},{32.939651,-4.954918},{2.866283,-4.816044},},
segments = {{0,1},{1,2},{3,4},{1,5},{6,7},{8,9},{4,8},{3,9},{0,7},{2,6},{3,6},{10,11},{12,13},{13,14},{15,16},{12,17},{14,18},{14,16},},
extra = '追'},
vertexes = {{31.018927,23.357143},{31.100601,23.070374},{23.076313,18.446747},{30.916664,-0.614652},{30.431599,-0.832605},{27.063086,-0.917920},{27.692156,16.071430},{31.642857,0.652254},{31.504860,0.145485},{31.226904,23.436331},{22.625000,5.357143},{13.964287,5.357143},{31.535713,5.357143},{31.642857,5.357143},{13.857143,5.357143},{22.625000,10.785714},{31.535713,10.785714},{31.535713,16.071430},{31.642857,15.964286},{22.625000,15.982143},{31.642857,10.785714},{13.857143,10.785714},{13.964286,10.785714},{13.857143,15.964287},{13.964286,16.071430},{17.808002,20.548254},{13.642858,23.357143},{22.625000,-0.696428},{13.857143,-0.821428},{8.335620,19.040276},{3.560609,23.829473},{18.980753,-5.087819},{18.636026,-5.020785},{8.120045,-0.520811},{33.277939,-4.972522},{2.491575,-4.898746},{2.571428,10.785714},{8.107142,10.785714},},
segments = {{0,1},{1,2},{3,4},{4,5},{2,6},{7,8},{3,8},{0,9},{10,11},{10,12},{12,13},{11,14},{15,16},{6,17},{17,18},{6,19},{16,20},{21,22},{15,22},{23,24},{19,24},{2,25},{0,26},{15,19},{10,27},{10,15},{21,23},{14,28},{14,21},{18,20},{7,13},{13,20},{29,30},{31,32},{32,33},{31,34},{33,35},{36,37},{33,37},},
extra = '通'},
vertexes = {{17.744646,17.696428},{10.946428,17.696428},{28.410715,17.696428},{32.875000,17.696428},{28.285713,17.821430},{17.927320,17.826176},{28.160713,17.696428},{18.019474,17.696428},{19.301466,22.160713},{13.232143,22.160713},{19.460146,22.278227},{19.394108,22.030968},{19.576782,22.160713},{28.160713,22.160713},{28.285713,22.035713},{20.265671,24.856543},{14.125000,14.196429},{28.625000,14.196429},{28.803570,14.017858},{28.803570,9.732143},{28.625000,9.553572},{14.125000,9.553572},{13.982143,9.696428},{13.982143,14.053572},{24.160715,5.839286},{31.982141,5.839286},{15.625000,5.839286},{11.910714,5.839286},{24.035713,5.839286},{23.910713,5.839286},{15.839287,5.839286},{15.732143,5.732142},{24.035713,1.196429},{24.160715,1.196429},{32.946426,1.196429},{23.910713,1.196429},{15.839287,1.196429},{15.732143,1.303572},{15.625000,1.196429},{10.839286,1.196429},{24.035713,7.999999},{24.035713,-2.142857},{7.814142,19.352955},{3.544824,23.804716},{18.478571,-5.087846},{18.136707,-5.022284},{7.522376,-0.529658},{32.885063,-4.972466},{2.732277,-4.859904},{2.678571,10.785714},{7.535714,10.785714},},
segments = {{0,1},{2,3},{2,4},{0,5},{4,6},{6,7},{5,7},{8,9},{8,10},{11,12},{12,13},{13,14},{10,11},{10,15},{4,14},{5,11},{16,17},{17,18},{19,20},{20,21},{21,22},{16,23},{22,23},{18,19},{24,25},{26,27},{24,28},{28,29},{29,30},{26,31},{30,31},{32,33},{33,34},{35,36},{36,37},{37,38},{38,39},{32,35},{31,37},{28,40},{32,41},{28,32},{42,43},{44,45},{45,46},{44,47},{46,48},{49,50},{46,50},},
extra = '違'},
vertexes = {{26.216606,14.784921},{24.358185,15.919637},{24.017857,16.576443},{32.958691,16.720139},{31.668861,14.873771},{31.294310,14.696429},{26.495417,14.696429},{31.214287,23.500000},{23.250000,23.500000},{31.321430,23.392857},{24.017857,19.232143},{31.232143,19.303572},{14.392706,14.788167},{12.638065,15.883583},{12.303572,16.536335},{20.567272,16.532404},{19.360727,14.843052},{19.047682,14.696429},{14.677279,14.696429},{19.642857,23.500000},{11.535714,23.500000},{19.750000,23.392857},{12.303572,19.232143},{19.660713,19.303572},{26.285713,9.678572},{32.000000,9.678572},{17.571430,9.678572},{11.928572,9.678572},{26.160713,9.678572},{26.035713,9.678572},{17.785713,9.678572},{17.678572,9.678572},{26.267857,4.232143},{33.089287,4.232143},{17.589287,4.232143},{10.767857,4.232143},{26.053572,4.232143},{17.767857,4.232143},{26.160713,4.339286},{17.678572,12.571428},{26.160713,12.553571},{31.431162,-1.746372},{25.922680,1.809620},{8.040243,19.011061},{3.461463,23.861578},{12.671748,-1.508874},{18.080465,2.020081},{18.440100,-5.105533},{18.069450,-5.034113},{7.434455,-0.511549},{32.937614,-4.990136},{7.446428,10.767858},{2.691589,-4.857057},{2.678571,10.785714},},
segments = {{0,1},{1,2},{3,4},{4,5},{0,6},{5,6},{7,8},{7,9},{10,11},{2,10},{9,11},{12,13},{13,14},{15,16},{16,17},{12,18},{17,18},{19,20},{19,21},{22,23},{14,22},{21,23},{24,25},{26,27},{24,28},{28,29},{29,30},{30,31},{26,31},{32,33},{34,35},{36,37},{34,37},{32,38},{36,38},{31,39},{31,34},{28,40},{28,38},{41,42},{43,44},{45,46},{47,48},{48,49},{47,50},{49,51},{49,52},{51,53},},
extra = '選'},
vertexes = {{27.250000,20.321428},{22.035715,20.321428},{27.357143,20.321428},{32.642857,20.321428},{27.303572,24.946428},{30.858257,18.346897},{29.452919,13.815230},{25.100489,13.957588},{23.963322,18.303028},{27.250000,5.821428},{22.250000,5.821428},{27.357143,5.821428},{32.464287,5.821428},{21.732143,12.089286},{27.267857,12.089286},{32.910713,12.089286},{27.303572,-1.375000},{11.824862,14.998524},{8.932220,2.564208},{19.178570,15.357142},{12.218855,15.303572},{12.125000,23.160713},{19.142857,23.178572},{12.125000,17.829105},{13.196428,1.053571},{19.660715,1.053571},{13.196428,9.553572},{19.660715,9.589285},{13.196428,-0.982143},{7.300141,18.781466},{3.322269,23.796476},{17.969360,-5.123482},{17.609400,-5.055461},{6.874165,-0.562285},{32.918659,-5.007650},{2.553387,-4.874794},{6.763577,-0.584089},{2.517857,10.803572},{6.875000,10.803572},},
segments = {{0,1},{2,3},{0,2},{0,4},{5,6},{7,8},{9,10},{11,12},{9,11},{13,14},{14,15},{9,14},{9,16},{17,18},{19,20},{17,20},{21,22},{17,23},{21,23},{19,22},{24,25},{26,27},{25,27},{24,28},{24,26},{29,30},{31,32},{32,33},{31,34},{35,36},{33,36},{37,38},{33,38},},
extra = '避'},
vertexes = {{8.453397,24.850014},{9.045143,25.139629},{9.405647,24.975250},{14.543702,19.172768},{2.007783,16.353161},{14.285686,-1.844064},{15.035172,-2.384930},{14.890162,-2.706044},{15.687840,-2.915193},{21.615091,1.292179},{8.880673,-3.009799},{2.763569,-4.293132},{8.857143,16.178570},{13.214286,16.178570},{4.857143,16.178570},{8.857143,10.142857},{14.321428,10.142857},{2.821429,10.142857},{5.134248,0.573665},{3.930931,6.260562},{13.593671,6.494701},{12.186390,1.091296},{20.470854,4.971071},{17.351690,8.746456},{23.739721,-5.532516},{23.347309,-5.712010},{20.855392,-5.789093},{24.392857,-4.328097},{24.267506,-4.824039},{30.250000,18.142857},{18.571428,18.142857},{17.910713,23.410713},{30.267857,23.410713},{16.000000,12.750000},{24.357143,12.750000},{30.357141,12.750000},{33.428574,12.750000},{24.392857,9.019109},{24.392857,11.071678},{24.958370,9.211702},{33.609215,-2.819010},{32.393517,9.284677},{28.834461,5.224354},},
segments = {{0,1},{1,2},{2,3},{0,4},{5,6},{6,7},{7,8},{8,9},{5,10},{10,11},{12,13},{12,14},{10,15},{15,16},{12,15},{15,17},{18,19},{20,21},{22,23},{24,25},{25,26},{27,28},{24,28},{29,30},{31,32},{33,34},{35,36},{34,35},{27,37},{34,38},{29,35},{37,39},{38,39},{29,32},{39,40},{41,42},},
extra = '録'},
vertexes = {{21.689554,0.249325},{19.121775,3.485651},{16.349443,7.700298},{32.790169,-5.648501},{27.764540,-3.697517},{23.118553,-1.164960},{21.856703,0.000567},{21.901043,0.204656},{33.072601,-5.544990},{26.727484,2.864891},{27.089342,3.083777},{9.500000,13.071428},{28.428572,13.071428},{9.392857,13.071428},{9.392857,18.250000},{9.500000,18.250000},{28.428572,18.250000},{30.371471,5.267634},{15.446037,-3.510797},{19.883930,-2.693013},{9.482143,23.446428},{29.589287,23.446428},{11.784220,-4.181906},{9.449611,-4.598567},{9.392857,7.732143},{2.875000,7.732143},{32.875000,7.732143},{9.344259,-4.609105},{6.170726,-5.167436},{4.930245,-5.378639},},
segments = {{0,1},{1,2},{3,4},{4,5},{5,6},{6,7},{0,7},{3,8},{7,9},{9,10},{11,12},{11,13},{14,15},{15,16},{10,17},{18,19},{20,21},{18,22},{22,23},{24,25},{2,24},{2,26},{23,27},{27,28},{28,29},{14,20},{23,24},{13,14},{13,24},},
extra = '長'},
vertexes = {{15.142857,18.303572},{15.017857,18.303572},{4.482143,18.303572},{4.339286,18.303572},{4.339286,13.035714},{4.464285,13.035714},{15.035714,13.035714},{15.142857,13.142857},{4.464285,23.392857},{15.035714,23.392857},{15.142857,23.285715},{4.339286,23.267859},{4.339286,-5.803572},{20.471775,7.089285},{20.471775,6.885369},{20.232143,6.396958},{19.615934,-4.450649},{19.093561,-4.678312},{16.424620,-4.756605},{20.232143,-3.296345},{20.097979,-3.825723},{26.339287,7.089285},{20.232143,7.125000},{9.517857,7.089285},{9.165341,-2.213521},{20.232143,10.517857},{20.464287,18.303572},{20.589287,18.303572},{31.410713,18.303572},{31.571426,18.303572},{31.571426,-3.689105},{31.420439,-4.229547},{30.477221,-5.407140},{20.571430,23.392857},{31.428570,23.392857},{31.571426,23.250000},{20.464287,23.285713},{31.571426,13.017858},{31.446426,13.017858},{20.553574,13.017858},{30.131306,-5.555961},{25.594616,-5.663916},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{6,7},{8,9},{9,10},{8,11},{0,7},{0,10},{3,11},{4,12},{3,4},{13,14},{14,15},{16,17},{17,18},{19,20},{16,20},{13,21},{22,23},{13,22},{15,24},{22,25},{15,19},{26,27},{27,28},{28,29},{30,31},{31,32},{33,34},{34,35},{33,36},{37,38},{38,39},{32,40},{40,41},{26,36},{26,39},{30,37},{29,35},{29,37},},
extra = '閉'},
vertexes = {{15.142857,18.446428},{15.017857,18.446428},{4.410715,18.446428},{4.267857,18.446428},{4.267857,13.250000},{4.392858,13.250000},{15.035713,13.250000},{15.142857,13.357143},{4.392857,23.392857},{15.035714,23.392857},{15.142857,23.285715},{4.267857,23.267859},{4.267857,-5.803571},{14.287976,3.178571},{14.287976,3.062507},{9.543522,-5.093160},{9.607142,9.285714},{13.892858,9.285714},{21.535715,9.285714},{26.035715,9.285714},{21.428572,9.285714},{13.928572,3.178571},{21.482143,3.178571},{26.857141,3.178571},{8.928572,3.178571},{21.482143,-5.125000},{20.428572,18.446428},{20.553572,18.446428},{31.482143,18.446428},{31.625000,18.446428},{31.625000,-3.782519},{31.482168,-4.333727},{30.669945,-5.384871},{20.535713,23.392857},{31.500000,23.392857},{31.625000,23.267857},{20.428572,23.285715},{31.625000,13.232142},{31.517857,13.232142},{20.517857,13.232142},{30.303938,-5.544313},{26.446587,-5.659166},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{6,7},{8,9},{9,10},{8,11},{0,7},{0,10},{3,11},{4,12},{3,4},{13,14},{14,15},{16,17},{18,19},{17,20},{18,20},{17,21},{22,23},{21,24},{13,21},{13,22},{18,22},{22,25},{26,27},{27,28},{28,29},{30,31},{31,32},{33,34},{34,35},{33,36},{37,38},{38,39},{32,40},{40,41},{26,36},{26,39},{30,37},{29,35},{29,37},},
extra = '開'},
vertexes = {{15.142857,18.303572},{15.017857,18.303572},{4.482143,18.303572},{4.339286,18.303572},{4.339286,13.035714},{4.464285,13.035714},{15.035714,13.035714},{15.142857,13.142857},{4.464285,23.392857},{15.035714,23.392857},{15.142857,23.285715},{4.339286,23.267859},{4.339286,-5.803572},{12.071428,-2.553571},{23.375000,-2.553571},{23.464287,3.142857},{12.142858,3.142857},{12.071428,8.500000},{23.392857,8.571428},{12.071428,-4.285714},{20.464287,18.303572},{20.589287,18.303572},{31.410713,18.303572},{31.571426,18.303572},{31.571426,-3.732118},{31.426250,-4.268103},{30.533541,-5.399888},{20.571430,23.392857},{31.428570,23.392857},{31.571426,23.250000},{20.464287,23.285713},{31.571426,13.017858},{31.446426,13.017858},{20.553574,13.017858},{30.167332,-5.557700},{25.926783,-5.662990},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{6,7},{8,9},{9,10},{8,11},{0,7},{0,10},{3,11},{4,12},{3,4},{13,14},{15,16},{17,18},{16,17},{13,19},{13,16},{14,15},{15,18},{20,21},{21,22},{22,23},{24,25},{25,26},{27,28},{28,29},{27,30},{31,32},{32,33},{26,34},{34,35},{20,30},{20,33},{24,31},{23,29},{23,31},},
extra = '間'},
vertexes = {{15.142857,18.607143},{15.000000,18.607143},{4.428571,18.607143},{4.267857,18.607143},{4.410714,23.410713},{15.017858,23.410713},{15.142857,23.285715},{4.267857,23.267859},{4.267857,13.607142},{4.392857,13.607142},{15.035714,13.607142},{15.142857,13.714285},{4.267857,-5.803571},{13.779859,7.750000},{13.779859,8.281890},{14.019875,8.950418},{17.648848,2.946429},{17.648848,2.607267},{17.655823,2.094985},{20.610527,7.750000},{22.629246,11.350009},{17.464287,7.750000},{25.964287,7.750000},{9.642858,7.750000},{17.642857,7.750000},{17.821423,2.096970},{26.023914,-3.609874},{12.636124,11.359244},{17.413904,2.946429},{9.053571,2.946429},{26.660713,2.946429},{9.346201,-3.855958},{17.553532,4.446033},{20.428572,18.607143},{20.571428,18.607143},{31.464287,18.607143},{31.625000,18.607143},{20.553570,23.410713},{31.482143,23.410713},{31.625000,23.267857},{20.428572,23.285715},{31.625000,-3.998117},{31.493784,-4.507577},{30.788784,-5.445070},{31.625000,13.607142},{31.500000,13.607142},{20.535713,13.607142},{20.428572,13.714285},{30.403992,-5.618829},{27.360846,-5.700737},},
segments = {{0,1},{1,2},{2,3},{4,5},{5,6},{4,7},{8,9},{9,10},{10,11},{0,11},{0,6},{3,7},{8,12},{3,8},{13,14},{14,15},{16,17},{17,18},{19,20},{13,21},{19,22},{13,23},{19,24},{21,24},{18,25},{25,26},{15,27},{28,29},{16,28},{16,30},{18,31},{28,32},{21,32},{33,34},{34,35},{35,36},{37,38},{38,39},{37,40},{41,42},{42,43},{44,45},{45,46},{46,47},{43,48},{48,49},{33,40},{33,47},{36,39},{41,44},{36,44},},
extra = '関'},
vertexes = {{22.343132,24.749794},{22.845526,24.958916},{23.234835,24.802372},{12.691726,14.898702},{33.284569,15.188483},{8.093171,14.135717},{11.615678,6.518780},{11.627637,6.320044},{10.614627,3.233594},{8.089541,14.309467},{11.725516,23.262281},{11.463223,23.415991},{9.298244,2.767398},{8.923754,2.713468},{7.515999,2.724132},{3.910714,23.410713},{3.910714,-5.803572},{12.677006,-2.925314},{16.892521,3.859685},{22.148695,-5.491727},{21.729528,-5.676085},{18.706238,-5.771025},{22.928572,-4.170268},{22.788652,-4.686619},{22.875000,7.803571},{14.410715,7.803571},{22.982143,7.803571},{32.053574,7.803571},{22.982143,14.517858},{29.125000,14.517858},{16.946430,14.517858},{22.875000,14.517858},{32.621578,-2.870672},{28.273293,3.830982},},
segments = {{0,1},{1,2},{0,3},{2,4},{5,6},{6,7},{7,8},{5,9},{9,10},{10,11},{12,13},{13,14},{8,12},{11,15},{15,16},{17,18},{19,20},{20,21},{22,23},{19,23},{24,25},{26,27},{24,26},{28,29},{30,31},{28,31},{24,28},{22,24},{32,33},},
extra = '除'},
vertexes = {{32.858135,11.223942},{31.668089,8.635294},{31.151724,8.339285},{27.707363,8.466868},{26.278620,9.552450},{25.982143,10.193227},{28.054668,8.339285},{19.633181,15.035714},{19.633181,14.857455},{13.547206,7.400436},{22.821428,21.303572},{15.267857,21.303572},{30.660715,21.303572},{13.464286,15.035714},{22.821428,15.107143},{25.964287,15.035714},{32.964287,15.035714},{22.821428,24.857141},{8.181524,14.176079},{11.677205,6.667656},{11.693360,6.423565},{10.730942,3.385268},{10.620997,3.277505},{11.548903,23.453875},{11.746175,23.393347},{11.786920,23.261452},{9.366077,2.875432},{8.997077,2.816072},{7.609464,2.827036},{8.177709,14.345622},{4.017857,23.446428},{4.000000,-5.750000},{22.892857,2.535714},{31.142857,2.535714},{22.750000,-4.928572},{12.000000,-4.928572},{22.750000,2.535714},{14.821428,2.535714},{33.285717,-4.928572},{22.892857,-4.928572},{22.821428,6.892857},},
segments = {{0,1},{1,2},{3,4},{4,5},{3,6},{7,8},{8,9},{2,6},{10,11},{10,12},{7,13},{7,14},{14,15},{15,16},{5,15},{10,14},{10,17},{18,19},{19,20},{20,21},{21,22},{23,24},{24,25},{26,27},{27,28},{18,29},{25,29},{22,26},{23,30},{30,31},{32,33},{34,35},{32,36},{36,37},{38,39},{34,39},{32,40},{32,34},},
extra = '陸'},
vertexes = {{13.178572,21.464285},{16.928572,21.464285},{6.500000,21.464285},{2.678571,21.464285},{6.464286,24.964285},{6.464286,18.785715},{13.142857,18.785715},{13.142857,24.964285},{15.839286,12.877481},{16.545288,12.877481},{17.548779,13.132782},{9.700343,2.107143},{9.700343,1.878162},{8.753817,0.221425},{9.678572,10.571428},{15.767857,10.660714},{9.732143,16.446428},{15.767857,16.446428},{3.696429,16.446428},{9.625000,16.446428},{9.553571,10.660714},{3.696429,10.660714},{9.374535,0.173205},{15.701121,-4.715176},{9.660714,6.589285},{15.982141,6.589285},{3.696429,6.589285},{26.653412,18.053572},{29.097227,24.364349},{9.415160,2.107143},{2.535714,2.107143},{16.821428,2.107143},{9.567347,2.107143},{27.214287,3.535714},{32.714287,3.535714},{27.214287,10.821428},{32.714287,10.821428},{20.321430,10.821428},{20.321430,3.535714},{9.660714,4.949340},{27.196428,-3.803571},{20.303572,-3.803571},{33.339287,-3.803571},{20.303572,-5.839285},{20.303572,17.512934},{19.867613,17.634995},{27.196428,18.053572},{32.910713,18.053572},{20.307886,18.053572},{20.071962,18.382597},{2.638355,-5.531633},{22.513376,24.753580},},
segments = {{0,1},{0,2},{2,3},{2,4},{2,5},{0,6},{0,7},{8,9},{9,10},{11,12},{12,13},{14,15},{16,17},{18,19},{16,19},{20,21},{14,20},{13,22},{22,23},{18,21},{24,25},{24,26},{27,28},{29,30},{11,31},{14,16},{11,32},{29,32},{8,15},{8,17},{33,34},{35,36},{35,37},{33,38},{29,39},{40,41},{40,42},{41,43},{24,39},{14,24},{38,41},{33,40},{37,38},{37,44},{33,35},{44,45},{46,47},{35,46},{27,46},{27,48},{48,49},{13,50},{49,51},{10,45},{45,49},},
extra = '難'},
vertexes = {{17.767857,21.482143},{4.946429,21.482143},{17.910713,21.482143},{31.017857,21.482143},{17.839285,24.875000},{25.538471,19.383989},{23.266338,14.917881},{12.223372,15.046881},{10.393289,19.347034},{27.803572,1.750000},{27.678572,1.750000},{8.392858,1.750000},{8.285714,1.750000},{27.803572,-4.446429},{27.696428,-4.446429},{8.375000,-4.446429},{8.357143,7.785714},{27.714287,7.785714},{8.285714,-5.785714},{27.803572,-5.660714},{32.839287,13.017857},{2.910715,13.017857},},
segments = {{0,1},{2,3},{0,2},{0,4},{5,6},{7,8},{9,10},{10,11},{11,12},{13,14},{14,15},{16,17},{15,18},{12,16},{12,15},{9,17},{13,19},{9,13},{20,21},},
extra = '音'},
vertexes = {{24.350140,24.825356},{24.879538,25.050917},{25.299706,24.878860},{16.299206,16.329121},{33.688995,16.606054},{3.660575,3.255842},{2.055676,-3.696035},{6.745571,-2.356642},{6.215915,3.012803},{10.219595,-1.166299},{8.900504,3.486624},{13.038986,0.578831},{11.325867,4.227641},{12.354569,-5.792587},{12.068621,-5.838872},{9.825588,-5.787745},{13.642786,-5.296333},{15.227430,7.309900},{9.910715,18.089287},{14.375000,18.089287},{9.875000,12.767858},{4.267858,12.767858},{14.375000,12.767858},{4.267858,18.089287},{9.892858,7.321428},{4.250000,7.321428},{4.250000,23.392857},{9.857142,23.392857},{15.142858,23.392857},{25.040806,3.893387},{25.158207,3.893876},{33.280098,-5.171503},{25.041103,4.089286},{16.430386,-5.366344},{24.621410,4.197583},{24.505503,4.089286},{18.017857,4.089286},{24.723524,4.089286},{31.875000,4.089286},{24.982141,11.089285},{31.875000,11.089285},{24.803572,11.089285},{18.017857,11.089285},{20.214285,16.000000},{24.821428,16.000000},{24.964285,16.000000},{29.857143,16.000000},{24.892857,8.488424},},
segments = {{0,1},{1,2},{0,3},{2,4},{5,6},{7,8},{9,10},{11,12},{13,14},{14,15},{13,16},{16,17},{18,19},{20,21},{20,22},{18,23},{17,24},{24,25},{26,27},{27,28},{21,25},{23,26},{21,23},{20,24},{18,27},{18,20},{29,30},{30,31},{29,32},{29,33},{34,35},{35,36},{32,37},{34,37},{32,38},{39,40},{39,41},{41,42},{43,44},{44,45},{45,46},{36,42},{38,40},{34,47},{39,44},{39,47},},
extra = '験'},
require("/static/graphics/characters/helpers.lua")
local mesh_A = {
vertexes = {{0,-1}, {0,14}, {5,19}, {16,19}, {16,-1}, {0,10}, {16,10}},
segments = {{0,1,2,3,4}, {5,6}},
extra = 'AАΑ'
local mesh_C = {
vertexes = {{15,0}, {6,0}, {0,6}, {0,13}, {6,19}, {15,19}},
segments = {{0,1,2,3,4,5}},
extra = 'CС'
local mesh_E = {
vertexes = {{15,0}, {0,0}, {0,19}, {15,19}, {0,10}, {7,10}},
segments = {{0,1,2,3}, {4,5}},
extra = 'EЕΕ'
local mesh_G = {
vertexes = {{10,10}, {16,10}, {16,0}, {5,0}, {0,10}, {5,19}, {16,19}},
segments = {{0,1,2,3,4,5,6}},
extra = 'G'
local mesh_H = {
vertexes = {{0,-1}, {0,20}, {0,10}, {15,10}, {15,-1}, {15,20}},
segments = {{0,1}, {2,3}, {4,5}},
extra = 'HНΗ'
local mesh_I = {
vertexes = {{3,-1}, {3,20}},
segments = {{0,1}},
extra = 'IІΙ'
local mesh_L = {
vertexes = {{0,20}, {0,0}, {13,0}},
segments = {{0,1,2}},
extra = 'L'
local mesh_N = {
vertexes = {{0,-1}, {0,19}, {1,19}, {14,0}, {15,0}, {15,19}},
segments = {{0,1,2,3,4,5}},
extra = 'NΝ'
local mesh_O = {
vertexes = {{5,19}, {14,19}, {19,10}, {14,0}, {5,0}, {0,10}},
segments = {{0,1,2,3,4,5,0}},
extra = 'OОΟ'
local mesh_S = {
vertexes = {{0,0}, {10,0}, {15,5}, {15,10}, {0,10}, {0,14}, {5,19}, {15,19}},
segments = {{0,1,2,3,4,5,6,7}},
extra = 'S'
local mesh_U = {
vertexes = {{0,20}, {0,4}, {4,0}, {15,0}, {15,20}},
segments = {{0,1,2,3,4}},
extra = 'U'
local mesh_Z = {
vertexes = {{0,19}, {15,19}, {0,0}, {15,0}},
segments = {{0,1,2,3}},
extra = 'ZΖ'
local mesh_c = {
vertexes = {{12,0}, {0,0}, {0,13}, {12,13}},
segments = {{0,1,2,3}},
extra = 'cс'
local mesh_a = {
vertexes = {{0,13}, {12,13}, {12,0}, {0,0}, {0,7}, {12,7}},
segments = {{0,1,2,3,4,5}},
extra = 'aа'
local mesh_e = {
vertexes = {{13,0}, {0,0}, {0,13}, {12,13}, {12,7}, {0.5,7}},
segments = {{0,1,2,3,4,5}},
extra = 'eе'
local mesh_g = {
vertexes = {{0,-5}, {12,-5}, {12,13}, {0,13}, {0,0}, {12,0}},
segments = {{0,1,2,3,4,5}},
extra = 'g'
local mesh_i = {
vertexes = {{0,-1}, {0,14}, {0,16}, {0,18}},
segments = {{0,1}, {2,3}},
extra = 'iі'
local mesh_i_without_dot = {
vertexes = {{0,-1}, {0,14}},
segments = {{0,1}},
extra = 'ı'
local mesh_l = {
vertexes = {{0,19}, {0,0}, {4,0}},
segments = {{0,1,2}},
extra = 'l'
local mesh_n = {
vertexes = {{0,-1}, {0,13}, {0,9}, {11,13}, {12,13}, {12,-1}},
segments = {{0,1}, {2,3,4,5}},
extra = 'n'
local mesh_o = {
vertexes = {{0,13}, {12,13}, {12,0}, {0,0}},
segments = {{0,1,2,3,0}},
extra = 'oо'
local mesh_s = {
vertexes = {{12,13}, {0,13}, {0,7}, {12,7}, {12,0}, {-1,0}},
segments = {{0,1,2,3,4,5}},
extra = 's'
local mesh_t = {
vertexes = {{0,19}, {0,-1}, {0,14}, {4,14}},
segments = {{0,1}, {2,3}},
extra = 't'
local mesh_u = {
vertexes = {{0,14}, {0,0}, {12,0}, {12,14}},
segments = {{0,1,2,3}},
extra = 'u'
local mesh_z = {
vertexes = {{0,13}, {12,13}, {0,0}, {12,0}},
segments = {{0,1,2,3}},
extra = 'z'
local mesh_y = {
vertexes = {{0,14}, {0,2}, {12,2}, {12,14}, {12,-5}, {0,-5}},
segments = {{0,1,2}, {3,4,5}},
extra = 'yу'
return {
mesh_A,
add_grave_accent(mesh_A, 'À', {7,21}),
add_acute_accent(mesh_A, 'Á', {10,21}),
add_acute_accent(mesh_A, 'Ά', {-1,18}),
add_ogonek(mesh_A, 'Ą', {16,0}),
add_trema(mesh_A, 'Ä', {11,22}),
add_tilde(mesh_A, 'Ã', {5,22}),
add_circumflex(mesh_A, 'Â', {6,22}),
vertexes = {{0,0}, {0,19}, {11,19}, {16,14}, {16,0}, {16,10}, {0,10}},
segments = {{0,1,2,3,4,0}, {5,6}},
extra = 'BВΒ'
mesh_C,
add_acute_accent(mesh_C, 'Ć', {10,21}),
add_caron(mesh_C, 'Č', {9,23}),
add_cedilla(mesh_C, 'Ç', {10, -1}),
vertexes = {{0,0}, {0,19}, {9,19}, {15,13}, {15,6}, {9,0}},
segments = {{0,1,2,3,4,5,0}},
extra = 'D'
vertexes = {{0,0}, {0,19}, {9,19}, {15,13}, {15,6}, {9,0}, {0,10}, {7,10}},
segments = {{0,1,2,3,4,5,0}, {6,7}},
extra = 'Đ'
mesh_E,
add_acute_accent(mesh_E, 'É', {6,21}),
add_circumflex(mesh_E, 'Ê', {4,21}),
add_grave_accent(mesh_E, 'È', {4,21}),
add_ogonek(mesh_E, 'Ę', {14,0}),
add_acute_accent(mesh_E, 'Έ', {-7,18}),
vertexes = {{0,-1}, {0,19}, {15,19}, {1,10}, {7,10}},
segments = {{0,1,2}, {3,4}},
extra = 'F'
mesh_G,
add_caron(mesh_G, 'Ğ', {10,22}),
mesh_H,
add_acute_accent(mesh_H, 'Ή', {-7,18}),
mesh_I,
add_acute_accent(mesh_I, 'Í', {2,22}),
add_ogonek(mesh_I, 'Į', {3,0}),
add_circumflex(mesh_I, 'Î', {-1,22}),
vertexes = {{3,-1}, {3,20},  {3,22}, {3,24}},
segments = {{0,1},{2,3}},
extra = 'İ'
vertexes = {{14,20}, {14,0}, {0,0}},
segments = {{0,1,2}},
extra = 'JЈ'
vertexes = {{0,20}, {0,-1}, {0,10}, {10,10}, {15,20}, {15,19}, {15,0},{15,-1}},
segments = {{0,1}, {2,3}, {4,5,3,6,7}},
extra = 'KКΚ'
mesh_L,
add_lines(mesh_L, 'Ł', {{-3,8},{6,14}}, {{0, 1}}),
vertexes = {{0,-1}, {0,19},{1,19},{8,11}, {15,19},{16,19}, {16,-1}},
segments = {{0,1,2,3,4,5,6}},
extra = 'MМΜ'
mesh_N,
add_acute_accent(mesh_N, 'Ń', {8,22}),
mesh_O,
add_acute_accent(mesh_O, 'Ó', {8,22}),
add_acute_accent(mesh_O, 'Ό', {-2,18}),
add_trema(mesh_O, 'Ö', {9,22}),
vertexes = {{0,-1}, {0,19}, {10,19}, {16,13}, {11,7}, {0,7}},
segments = {{0,1,2,3,4,5}},
extra = 'PРΡ'
vertexes = {{5,19}, {14,19}, {19,10}, {12,0}, {5,0}, {0,10}, {11,8}, {19,0}},
segments = {{0,1,2,3,4,5,0}, {6,7}},
extra = 'Q'
vertexes = {{0,-1}, {0,19}, {10,19}, {16,13}, {11,7}, {0,7}, {16,0},{16,-1}},
segments = {{0,1,2,3,4,5}, {4,6,7}},
extra = 'R'
mesh_S,
add_acute_accent(mesh_S, 'Ś', {8,22}),
add_caron(mesh_S, 'Š', {8,22}),
add_cedilla(mesh_S, 'Ş', {8, -1}),
add_comma(mesh_S, 'Ș', {6, -1}),
vertexes = {{0,19}, {15,19}, {7,-1}, {7,19}},
segments = {{0,1}, {2,3}},
extra = 'TТΤ'
mesh_U,
add_trema(mesh_U, 'Ü', {8, 22}),
add_acute_accent(mesh_U, 'Ú', {7,22}),
add_macron(mesh_U, 'Ū', {4, 22}),
vertexes = {{0,20}, {0,19}, {8,0}, {9,0}, {18,19}, {18, 20}},
segments = {{0,1,2,3,4,5}},
extra = 'V'
vertexes = {{0,20}, {0,19}, {5,0}, {6,0}, {10,14}, {11,14}, {15,0}, {16,0}, {21,19}, {21,20}},
segments = {{0,1,2,3,4,5,6,7,8,9}},
extra = 'W'
vertexes = {{0,20}, {0,19}, {17,0}, {17,-1}, {17,20}, {17,19}, {0,0}, {0,-1}},
segments = {{0,1,2,3}, {4,5,6,7}},
extra = 'XХΧ'
vertexes = {{0,20}, {0,19}, {9,10}, {18,19}, {18,20}, {9,-1}, {9,10}, },
segments = {{0,1,2,3,4}, {5,6}},
extra = 'YΥҮ'
mesh_Z,
add_overdot(mesh_Z, 'Ż', {9,23}),
add_caron(mesh_Z, 'Ž', {9,23}),
add_acute_accent(mesh_Z, 'Ź', {6,23}),
mesh_a,
add_ogonek(mesh_a, 'ą', {12,0}),
add_grave_accent(mesh_a, 'à', {5, 16}),
add_acute_accent(mesh_a, 'á', {5, 16}),
add_circumflex(mesh_a, 'â', {1, 16}),
add_trema(mesh_a, 'ä', {7, 16}),
add_tilde(mesh_a, 'ã', {1, 16}),
add_breve(mesh_a, 'ă', {7, 18}),
vertexes = {{0,19}, {0,0}, {12,0}, {12,13}, {0,13}},
segments = {{0,1,2,3,4}},
extra = 'b'
mesh_c,
add_acute_accent(mesh_c, 'ć', {5,16}),
add_caron(mesh_c, 'č', {5,16}),
add_cedilla(mesh_c, 'ç', {7, -1}),
vertexes = {{12,19}, {12,0}, {0,0}, {0,13}, {12,13}},
segments = {{0,1,2,3,4}},
extra = 'd'
vertexes = {{12,24}, {12,0}, {0,0}, {0,13}, {12,13}, {8,20}, {16,20}},
segments = {{0,1,2,3,4}, {5,6}},
extra = 'đ'
mesh_e,
add_ogonek(mesh_e, 'ę', {12,0}),
add_acute_accent(mesh_e, 'é', {4,16}),
add_grave_accent(mesh_e, 'è', {4,16}),
add_circumflex(mesh_e, 'ê', {2, 16}),
add_trema(mesh_e, 'ë', {6, 16}),
add_overdot(mesh_e, 'ė', {6, 17}),
add_tilde(mesh_e, 'ẽ', {1, 16}),
vertexes = {{0,-1}, {0,19}, {7,19}, {0,13}, {4,13}},
segments = {{0,1,2}, {3,4}},
extra = 'f'
mesh_g,
add_caron(mesh_g, 'ğ', {6,16}),
vertexes = {{0,-1}, {0,19}, {0,13}, {11,13}, {11,-1}},
segments = {{0,1}, {2,3,4}},
extra = 'h'
mesh_i,
add_acute_accent(mesh_i, 'í', {-1,16}),
add_grave_accent(mesh_i, 'ì', {-4,16}),
add_ogonek(mesh_i, 'į', {0,0}),
mesh_i_without_dot,
add_circumflex(mesh_i_without_dot, 'î', {-4, 16}),
add_tilde(mesh_i_without_dot, 'ĩ', {-4, 16}),
add_trema(mesh_i_without_dot, 'їï', {0, 16}),
vertexes = {{0,-5}, {7,-5}, {7,14}, {7,17}, {7,19}},
segments = {{0,1,2}, {3,4}},
extra = 'jј'
vertexes = {{0,19}, {0,-1}, {0,6}, {11,0}, {11,13}},
segments = {{0,1}, {2,3}, {2,4}},
extra = 'k'
mesh_l,
add_lines(mesh_l, 'ł', {{-3,7},{4,13}}, {{0, 1}}),
vertexes = {{0,-1}, {0,13}, {0,9}, {6,13}, {8,13}, {8,-1}, {8,9}, {14,13}, {16,13}, {16,-1}},
segments = {{0,1}, {2,3,4,5}, {6,7,8,9}},
extra = 'm'
mesh_n,
add_acute_accent(mesh_n, 'ń', {6,14}),
add_tilde(mesh_n, 'ñ', {1, 16}),
mesh_o,
add_acute_accent(mesh_o, 'ó', {4,16}),
add_grave_accent(mesh_o, 'ò', {4,17}),
add_double_acute_accent(mesh_o, 'ő', {4,16}),
add_circumflex(mesh_o, 'ô', {2, 16}),
add_trema(mesh_o, 'ö', {6, 16}),
add_tilde(mesh_o, 'õ', {1, 16}),
vertexes = {{0,-6}, {0,13}, {12,13}, {12,0}, {0,0}},
segments = {{0,1,2,3,4}},
extra = 'pр'
vertexes = {{12,-6}, {12,13}, {0,13}, {0,0}, {12,0}},
segments = {{0,1,2,3,4}},
extra = 'q'
vertexes = {{0,-1}, {0,13}, {0,9}, {4,13}, {12,13}},
segments = {{0,1}, {2,3,4}},
extra = 'r'
mesh_s,
add_acute_accent(mesh_s, 'ś', {5,16}),
add_caron(mesh_s, 'š', {5,16}),
add_cedilla(mesh_s, 'ş', {7, -1}),
add_comma(mesh_s, 'ș', {7, -2}),
mesh_t,
add_comma(mesh_t, 'ț', {1, -2}),
mesh_u,
add_ogonek(mesh_u, 'ų', {12,0}),
add_acute_accent(mesh_u, 'ú', {4,16}),
add_double_acute_accent(mesh_u, 'ű', {4,16}),
add_circumflex(mesh_u, 'û', {2,16}),
add_grave_accent(mesh_u, 'ù', {4,16}),
add_trema(mesh_u, 'ü', {6, 16}),
add_macron(mesh_u, 'ū', {2, 18}),
add_tilde(mesh_u, 'ũ', {2, 18}),
vertexes = {{0,14}, {0,13}, {5,0}, {6,0}, {11,13},{11,14}},
segments = {{0,1,2,3,4,5}},
extra = 'v'
vertexes = {{0,14}, {0,12}, {3,0}, {4,0}, {7,13}, {8,13}, {11,0}, {12,0}, {15,13}, {15,14}},
segments = {{0,1,2,3,4,5,6,7,8,9}},
extra = 'w'
vertexes = {{0,13}, {12,0}, {0,0}, {12,13}},
segments = {{0,1}, {2,3}},
extra = 'xх'
mesh_y,
mesh_z,
add_overdot(mesh_z, 'ż', {7,17}),
add_caron(mesh_z, 'ž', {7,17}),
add_acute_accent(mesh_z, 'ź', {5,17}),
vertexes = {{0,-2},{0,16},{3,20},{9,20},{11,17},{11,16},{8,12},{8,11},{12,8},{12,2},{9,-1},{6,-1}},
segments = {{0,1,2,3,4,5,6,7,8,9,10,11}},
extra = 'ß'
add_overdot(mesh_A, 'Ạ', {8,-6}),
add_overdot(mesh_a, 'ạ', {6,-6}),
add_hook(mesh_a, 'ả', {7,16}),
add_multiple(mesh_a, 'ắ', {add_breve, {7,18}, add_acute_accent, {6,23}}),
add_multiple(mesh_a, 'ằ', {add_breve, {7,18}, add_grave_accent, {3,23}}),
add_multiple(mesh_a, 'ẳ', {add_breve, {7,18}, add_hook, {7,23}}),
add_multiple(mesh_a, 'ặ', {add_breve, {7,18}, add_overdot, {6,-6}}),
add_multiple(mesh_a, 'ẵ', {add_breve, {7,18}, add_tilde, {1,24}}),
add_multiple(mesh_a, 'ấ', {add_circumflex, {2, 16}, add_acute_accent, {2,22}}),
add_multiple(mesh_a, 'ầ', {add_circumflex, {2, 16}, add_grave_accent, {5,21}}),
add_multiple(mesh_a, 'ẩ', {add_circumflex, {2, 16}, add_hook, {9,21}}),
add_multiple(mesh_a, 'ậ', {add_circumflex, {2, 16}, add_overdot, {6,-6}}),
add_multiple(mesh_a, 'ẫ', {add_circumflex, {2, 16}, add_tilde, {1, 21}}),
add_overdot(mesh_e, 'ẹ', {6,-6}),
add_hook(mesh_e, 'ẻ', {7,16}),
add_multiple(mesh_e, 'ế', {add_circumflex, {2, 16}, add_acute_accent, {2,22}}),
add_multiple(mesh_e, 'ề', {add_circumflex, {2, 16}, add_grave_accent, {5,22}}),
add_multiple(mesh_e, 'ể', {add_circumflex, {2, 16}, add_hook, {9,21}}),
add_multiple(mesh_e, 'ệ', {add_circumflex, {2, 16}, add_overdot, {6,-6}}),
add_overdot(mesh_i, 'ị', {0,-6}),
add_hook(mesh_i_without_dot, 'ỉ', {0,16}),
add_acute_accent(mesh_y, 'ý', {5,15}),
add_overdot(mesh_o, 'ọ', {6,-6}),
add_hook(mesh_o, 'ỏ', {7, 16}),
add_horn(mesh_o, 'ơ', {12, 10}),
add_multiple(mesh_o, 'ớ', {add_horn, {12, 10}, add_acute_accent, {6,16}}),
add_multiple(mesh_o, 'ờ', {add_horn, {12, 10}, add_grave_accent, {3,16}}),
add_multiple(mesh_o, 'ở', {add_horn, {12, 10}, add_hook, {7, 16}}),
add_multiple(mesh_o, 'ỡ', {add_horn, {12, 10}, add_tilde, {1, 16}}),
add_multiple(mesh_o, 'ợ', {add_horn, {12, 10}, add_overdot, {6,-6}}),
add_multiple(mesh_o, 'ố', {add_circumflex, {2, 16}, add_acute_accent, {3,22}}),
add_multiple(mesh_o, 'ồ', {add_circumflex, {2, 16}, add_grave_accent, {6,21}}),
add_multiple(mesh_o, 'ổ', {add_circumflex, {2, 16}, add_hook, {9,21}}),
add_multiple(mesh_o, 'ộ', {add_circumflex, {2, 16}, add_overdot, {6, -6}}),
add_multiple(mesh_o, 'ỗ', {add_circumflex, {2, 16}, add_tilde, {1, 21}}),
add_overdot(mesh_u, 'ụ', {6,-6}),
add_hook(mesh_u, 'ủ', {7, 16}),
add_horn(mesh_u, 'ư', {12, 10}),
add_multiple(mesh_u, 'ử', {add_horn, {12, 10}, add_hook, {7,16}}),
add_multiple(mesh_u, 'ứ', {add_horn, {12, 10}, add_acute_accent, {5,16}}),
add_multiple(mesh_u, 'ừ', {add_horn, {12, 10}, add_grave_accent, {3,16}}),
add_multiple(mesh_u, 'ữ', {add_horn, {12, 10}, add_tilde, {2, 18}}),
add_multiple(mesh_u, 'ự', {add_horn, {12, 10}, add_overdot, {6, -6}}),
}require("/static/graphics/ui/medal_generator.lua")
medal = NewMedal(8,8)
medal.extra = '🏅'
for i=1,#medal.vertexes do
medal.vertexes[i][1] = (1.2 * medal.vertexes[i][1]) + 14
medal.vertexes[i][2] = (1.2 * medal.vertexes[i][2]) + 10
end
military_medal = NewMilitaryMedal(13,12,1)
military_medal.extra = '🎖'
speedrun_medal = NewSpeedrunMedal()
speedrun_medal.extra = '⚡'
return {
medal,
military_medal,
speedrun_medal
}return {
vertexes = {{0,19}, {15,19}, {15,0}, {0,0}},
segments = {{0,1,2,3,0}},
extra = '0'
vertexes = {{11,-1}, {11,19}, {10,19}, {7, 17}, {15,0}},
segments = {{0,1,2,3}},
extra = '1'
vertexes = {{0,19}, {15,19}, {15,11}, {0,11}, {0,0}, {15,0}},
segments = {{0,1,2,3,4,5}},
extra = '2'
vertexes = {{0,19}, {15,19}, {15,0}, {0,0}, {0,11}, {15,11}},
segments = {{0,1,2,3}, {4,5}},
extra = '3'
vertexes = {{0,20}, {0,11}, {15,11}, {15,20}, {15,-1}},
segments = {{0,1,2}, {3,4}},
extra = '4'
vertexes = {{0,19}, {15,19}, {15,11}, {0,11}, {0,0}, {15,0}},
segments = {{4,5,2,3,0,1}},
extra = '5'
vertexes = {{0,19}, {15,19}, {15,11}, {0,11}, {0,0}, {15,0}},
segments = {{3,4,5,2,3,0,1}},
extra = '6'
vertexes = {{0,19}, {15,19}, {15,-1}},
segments = {{0,1,2}},
extra = '7'
vertexes = {{0,19}, {15,19}, {15,11}, {0,11}, {0,0}, {15,0}},
segments = {{2,3,0,1,2,5,4,3}},
extra = '8'
vertexes = {{0,19}, {15,19}, {15,11}, {0,11}, {0,0}, {15,0}},
segments = {{0,1,2,3,0}, {2,5,4}},
extra = '9'
}return {
vertexes = {{0,19}, {19,19}, {19,0}, {0,0}},
segments = {{0,1,2,3,0}},
extra = '□'
vertexes = {{0,0}, {10,0}},
segments = {{1,1}},
extra = ' '
vertexes = {{1,8}, {-1,8}},
segments = {{0,1}},
extra = '·'
vertexes = {{0,19}, {3,0}, {1,0}, {5,19}},
segments = {{1,2}},
extra = '.'
vertexes = {{9,0}, {5,4}, {1,0}, {5,-4}, {15,0}},
segments = {{0,1},{1,2},{2,3},{3,0}},
extra = '。'
vertexes = {{0,23}, {3,3}, {3, -1}, {0,-4}, {5,23}},
segments = {{1,2,3}},
extra = ','
vertexes = {{0,19}, {0,5}, {0,2}, {0,0}},
segments = {{0,1}, {2,3}},
extra = '!！'
vertexes = {{0,0}, {0,14}, {0,17}, {0,19}},
segments = {{0,1}, {2,3}},
extra = '¡'
vertexes = {{0,15}, {3,0}, {1,0}, {3,7}, {1,7}, {5,15}},
segments = {{1,2}, {3,4}},
extra = ':：'
vertexes = {{0,4}, {3,16}, {3,20}, {6,16}, {6,20}},
segments = {{1,2}, {3,4}},
extra = '\"'
vertexes = {{0,0}, {3,16}, {4,20}, {7,16}, {8,20}},
segments = {{1,2}, {3,4}},
extra = '“”'
vertexes = {{0,0}, {3,-4}, {4,0}, {7,-4}, {8,0}},
segments = {{1,2}, {3,4}},
extra = '„'
vertexes = {{0,-1}, {6,20}, {7,21}},
segments = {{0,1}},
extra = '/'
vertexes = {{0,19}, {7,0}, {2,17}, {5,19}},
segments = {{1,2}},
extra = '\\'
vertexes = {{0,8}, {2,9}, {10,9}},
segments = {{1,2}},
extra = '-‒–—'
vertexes = {{0,17}, {1,9}, {11,9}, {6,14}, {6,4}},
segments = {{1,2}, {3,4}},
extra = '+'
vertexes = {{4,19}, {0,13}, {0,6}, {4,0}},
segments = {{0,1,2,3}},
extra = '('
vertexes = {{0,19}, {4,13}, {4,6}, {0,0}},
segments = {{0,1,2,3}},
extra = ')'
vertexes = {{14,-3}, {0,-3}, {0,15}, {17,15}, {17,3}, {5,3}, {5,9}, {12,9}, {12,11}, {12,3}},
segments = {{0,1,2,3,4,5,6,7}, {8,9}},
extra = '@'
vertexes = {{0,19}, {7,19}, {11,15}, {11,13}, {7,9}, {3,9}, {3,5}, {3,2}, {3,0}},
segments = {{0,1,2,3,4,5,6}, {7,8}},
extra = '?？'
vertexes = {{11,0}, {4,0}, {0,4}, {0,6}, {4,10}, {8,10}, {8,14}, {8,17}, {8,19}},
segments = {{0,1,2,3,4,5,6}, {7,8}},
extra = '¿'
vertexes = {{0,4}, {4,18}, {4,14}, {8,4}},
segments = {{1,2}},
extra = '’\'‘'
vertexes = {{16,22}, {5,22}, {0,17}, {16,8}, {11,3}, {0,3}, {8,25}, {8,0}},
segments = {{0,1,2,3,4,5}, {6,7}},
extra = '$'
vertexes = {{0,23}, {3,5}, {0,0}, {3,15}, {1,15}, {5,23}},
segments = {{1,2}, {3,4}},
extra = ';;'
vertexes = {{0,0}, {13,0}},
segments = {{0,1}},
extra = '_'
vertexes = {{5,19}, {0,19}, {0,0}, {5,0}},
segments = {{0,1,2,3}},
extra = '['
vertexes = {{0,19}, {5,19}, {5,0}, {0,0}},
segments = {{0,1,2,3}},
extra = ']'
vertexes = {{4,19}, {2,17}, {2,12}, {0,10}, {2,8}, {2,2}, {4,0}},
segments = {{0,1,2,3,4,5,6}},
extra = '{'
vertexes = {{0,19}, {2,17}, {2,12}, {4,10}, {2,8}, {2,2}, {0,0}},
segments = {{0,1,2,3,4,5,6}},
extra = '}'
vertexes = {{6,19}, {2,0}, {11,19}, {7,0}, {1,13}, {13,13}, {0,6}, {12,6}},
segments = {{0,1}, {2,3}, {4,5}, {6,7}},
extra = '⌗ꖛⵌ'
vertexes = {{0,0}, {4,6}, {8,0}},
segments = {{0,1,2}},
extra = '^'
vertexes = {{0,12}, {10,6}, {5,15}, {5,3}, {10,12}, {0,6}},
segments = {{0,1}, {2,3}, {4,5}},
extra = '*'
vertexes = {{0,7}, {13,7}, {0,0}, {13,0}},
segments = {{0,1}, {2,3}},
extra = '='
vertexes = {{0,7}, {13,7}, {0,0}, {13,0}, {2,-5}, {11,12}},
segments = {{0,1}, {2,3}, {4,5}},
extra = '≠'
vertexes = {{0,0}, {3,5}, {5,5}, {10,0}, {12,0}, {15,5}},
segments = {{0,1,2,3,4,5}},
extra = '~'
vertexes = {{14,17}, {0,10}, {14,3}},
segments = {{0,1,2}},
extra = '<'
vertexes = {{0,17}, {14,10}, {0,3}},
segments = {{0,1,2}},
extra = '>'
vertexes = {{0,19}, {2,0}, {2,19}},
segments = {{1,2}},
extra = '|'
vertexes = {{0,20}, {2,0}, {14,22}, {0,20}, {0,16}, {4,16}, {4,20}, {16,0}, {16,4}, {12,4}, {12,0}, {5,20}},
segments = {{1,2}, {3,4,5,6,3}, {7,8,9,10,7}},
extra = '%'
vertexes = {{17,0},{3,15},{3,18},{17,9},{9,15},{1,5},{3,0},{9,0},{9,18},{6,21},{3,9}},
segments = {{0,1,2,9,8,4,10,5,6,7,3}},
extra = '&'
vertexes = {{0,13}, {12,13}, {12,0}, {0,0}, {-2, -3}, {14,16}},
segments = {{0,1,2,3,0}, {4,5}},
extra = '∅ø'
vertexes = {{0,17}, {14,10}, {0,3}},
segments = {{0,1,2,0}},
extra = '▹'
vertexes = {{14,17}, {0,10}, {14,3}},
segments = {{0,1,2,0}},
extra = '◃'
vertexes = {{17,2}, {10,16}, {3,2}},
segments = {{0,1,2,0}},
extra = '▵'
vertexes = {{17,17}, {10,3}, {3,17}},
segments = {{0,1,2,0}},
extra = '▿'
vertexes = {{0,8},{16,20},{30,4},{16,-4},{16,4},{16,12},{30,12}},
segments = {{4,3,0,1,5,6,2,4,}},
extra = '⇦'
vertexes = {{30,8},{14,20},{0,4},{14,-4},{14,4},{14,12},{0,12}},
segments = {{4,3,0,1,5,6,2,4,}},
extra = '⇨'
vertexes = {{12,26},{24,10},{8,-4},{0,10},{8,10},{16,10},{16,-4}},
segments = {{4,3,0,1,5,6,2,4,}},
extra = '⇧'
vertexes = {{12,-4},{24,12},{8,26},{0,12},{8,12},{16,12},{16,26}},
segments = {{4,3,0,1,5,6,2,4,}},
extra = '⇩'
vertexes = {{0,14}, {-8,7}, {0,0}, {-7,14}, {-15,7}, {-7,0}},
segments = {{0,1,2}, {3,4,5}},
extra = '«'
vertexes = {{0,14}, {8,7}, {0,0}, {7,14}, {15,7}, {7,0}},
segments = {{0,1,2}, {3,4,5}},
extra = '»'
vertexes = {{0,0},{16,0},{16,16},{0,16},{1,4},{15,4},{1,8},{15,8},{1,12},{15,12}},
segments = {{0,1,2,3,0},{4,5},{6,7},{8,9}},
extra = '▤'
vertexes = {{27,-2},{27,20},{16,12},{16,20},{1,9},{16,-2},{16,6}},
segments = {{1,2,3,4,5,6,0,1}},
extra = '⏪'
vertexes = {{0,-1},{16,10},{0,21},{18,22},{18,-2},{22,-2},{22,22},{26,22},{26,-2},{30,-2},{30,22}},
segments = {{2,1,0,2},{6,3,4,5,6},{7,8,9,10,7}},
extra = '⏯'
vertexes = {{11,13},{11,21},{26,10},{11,-1},{11,7},{0,-1},{0,21}},
segments = {{0,6,5,4,3,2,1,0}},
extra = '⏩'
vertexes = {{13,15},{1,10},{23,3},{29,10},{17,15},{10,12},{10,8},{13,5},{17,5},{20,8},{20,12},{7,3},{15,1},{8,17},{15,19},{22,17}},
segments = {{5,6,7,8,9,10,4,0,5},{3,2,12,11,1,13,14,15,3}},
extra = '👁'
vertexes = {{20,2},{10,-3},{0,2},{0,15},{10,20},{20,15},{10,10},{3,11},{3,9},{7,4},{7,2},{12,3},{14,2},{14,7},{16,6},{16,11},{18,10},{9,16},{11,15}},
segments = {{0,1,2,3,4,5,0},{5,6,3},{6,1},{7,8},{9,10},{11,12},{13,14},{15,16},{17,18}},
extra = '🎲'
vertexes = {{12,6},{11,8},{2,-4},{17,8},{16,6},{16,0},{12,0},{18,15},{18,21},{16,23},{12,23},{10,21},{10,14},{23,16},{23,24},{19,28},{9,28},{5,24},{5,15},{2,15},{26,15},{26,-4},{11,11},{17,11}},
segments = {{2,21,20,19,2},{18,17,16,15,14,13},{12,11,10,9,8,7},{22,23,3,4,5,6,0,1,22}},
extra = '🔒'
vertexes = {{0,-2}, {19,-2}, {19,23}, {0,23}, {18,11}, {1,11}, {16, 30}, {4, -9}},
segments = {{0,1,2,3}, {4,5}, {6,7}},
extra = '∄'
vertexes = {{3,0}, {12,15}, {20,0}, {12,3.5}, {12,6.5}},
segments = {{0,1,2,0},{3,4}},
extra = '◬'
vertexes = {{0,9}, {8,1}, {25,18}},
segments = {{0,1,2}},
extra = '✓'
vertexes = {{0,12}, {6,12}, {6,6},{0,6}},
segments = {{0,1,2,3,0}},
extra = '•⸰'
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local c = 0xffffffff
local a = 30
local b = 10
meshes = {
vertexes = {{-a,0},{-b,0}, {a,0},{b,0},{0,-a},{0,-b}, {0,a},{0,b}},
segments = {{0,1}, {2,3}, {4,5}, {6,7}},
colors = {c, c, c, c, c, c, c, c}
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 20, 4, 0xffffffff, 0)
meshes = {
vertexes = {{0,0},{20,0}},
segments = {{0,1}},
colors = {0xfffff, 0xffffff}
vertexes = {{0,0},{0,20}},
segments = {{0,1}},
colors = {0xfffff, 0xffffff}
vertexes = {{0,0},{-20,0}},
segments = {{0,1}},
colors = {0xfffff, 0xffffff}
vertexes = {{0,0},{0,-20}},
segments = {{0,1}},
colors = {0xfffff, 0xffffff}
mh = require("/static/graphics/helpers/mesh_helpers.lua")
local o = {}
function o.add_partial_circle(mesh, n, radius, color, angle_start, angle_end)
local compute_vertex = function(i)
local angle = (i - 1) * (angle_end - angle_start) / (n-1)
local sin_angle, cos_angle = math.sincos(angle_start + angle)
return {cos_angle * radius, sin_angle * radius}, color
end
mh.add_computed_segments_to_mesh(mesh, n, compute_vertex, false)
end
function o.add_rounded_trapeze(mesh, inner_radius, outer_radius, inner_count, outer_count, angle_center, inner_angle_delta, outer_angle_delta, color)
local compute_vertex = function(i)
local angle
local radius
if i <= inner_count then
angle = angle_center + (i - 1) * (inner_angle_delta) / (inner_count-1) - inner_angle_delta / 2
radius = inner_radius
else
angle = angle_center - (i - inner_count - 1) * (outer_angle_delta) / (outer_count-1) + outer_angle_delta / 2
radius = outer_radius
end
local sin_angle, cos_angle = math.sincos(angle)
return {cos_angle * radius, sin_angle * radius}, color
end
mh.add_computed_segments_to_mesh(mesh, inner_count + outer_count, compute_vertex, true)
end
return olocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 60, 25, 0xffffffaa, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 40, 30, 0xffffffff, 0)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 60, 6, 0xffffffaa, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 40, 6, 0xffffffff, 0)
local vertexes, segments, colors = {}, {}, {}
local a = 48
local s = 24
local o = {0, 12, 24, 36}
local c = {	0xffffffaa, 0xffffff50, 0xffffffaa, 0xffffff50 }
local index = 0
for f = 1, #o do
for i = 1, 6 do
local v = {(s + a / 2) * math.cos(math.pi * (i / 3 - 1 / 3)), (s + a / 2) * math.sin(math.pi * (i / 3 - 1 / 3))}
for k = 1, 4 do
local dx = (a - o[f]) * math.cos(math.pi * (i / 3 + k / 2 - 1 / 3))
local dy = (a - o[f]) * math.sin(math.pi * (i / 3 + k / 2 - 1 / 3))
if k % 2 == 1 then
dx = dx / 2
dy = dy / 2
else
dx = dx * math.sin(math.pi / 3)
dy = dy * math.sin(math.pi / 3)
end
table.insert(vertexes, {v[1] + dx, v[2] + dy})
end
table.insert(segments, {index, index + 1, index + 2, index + 3, index})
index = index + 4
for h = 1, 4 do
table.insert(colors, c[f])
end
end
end
a = 16
b = 20
meshes = {
vertexes = vertexes,
segments = segments,
colors = colors
vertexes = {{-a, -a}, {-a, a}, {a, a}, {a, -a}, {-b, -b}, {-b, b}, {b, b}, {b, -b}},
segments = {{0, 1, 2, 3, 0}, {4, 5, 6, 7, 4}}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local h = require("/static/graphics/controllers/mesh_helpers.lua")
local m = mh.new_mesh()
local m2 = mh.new_mesh()
local count = 16
for i=1,count do
local angle_start = i * math.tau / count
h.add_rounded_trapeze(m, 45, 60, 6, 8, angle_start, 0.25, 0.27, 0xffffffff)
end
count = 12
for i=1,count do
local angle_start = i * math.tau / count
h.add_rounded_trapeze(m2, 20, 35, 3, 4, angle_start, 0.25, 0.33, 0xffffffff)
end
meshes = {
m, m2
local a=0xffffff64
local b=0xffffffff
meshes = {
vertexes={{-93,-73},{-93,73},{-87,65},{-65,65},{-65,87},{-100,74},{-90,60},{-60,60},{-74,100},{-60,90},{-73,93},{-73,-93},{-65,-87},{-65,-65},{-87,-65},{-74,-100},{-60,-90},{-60,-60},{-100,-74},{-90,-60},{73,-93},{93,-73},{87,-65},{65,-65},{65,-87},{100,-74},{90,-60},{60,-60},{74,-100},{60,-90},{93,73},{73,93},{65,87},{65,65},{87,65},{74,100},{60,90},{60,60},{100,74},{90,60},{37,100},{37,90},{47,90},{47,100},{-93,-73},{-93,73},{-87,65},{-65,65},{-65,87},{-100,74},{-90,60},{-60,60},{-74,100},{-60,90},{-73,93},{-73,-93},{-65,-87},{-65,-65},{-87,-65},{-74,-100},{-60,-90},{-60,-60},{-100,-74},{-90,-60},{73,-93},{93,-73},{87,-65},{65,-65},{65,-87},{100,-74},{90,-60},{60,-60},{74,-100},{60,-90},{93,73},{73,93},{65,87},{65,65},{87,65},{74,100},{60,90},{60,60},{100,74},{90,60},{9,100},{9,90},{19,90},{19,100},{-93,-73},{-93,73},{-87,65},{-65,65},{-65,87},{-100,74},{-90,60},{-60,60},{-74,100},{-60,90},{-73,93},{-73,-93},{-65,-87},{-65,-65},{-87,-65},{-74,-100},{-60,-90},{-60,-60},{-100,-74},{-90,-60},{73,-93},{93,-73},{87,-65},{65,-65},{65,-87},{100,-74},{90,-60},{60,-60},{74,-100},{60,-90},{93,73},{73,93},{65,87},{65,65},{87,65},{74,100},{60,90},{60,60},{100,74},{90,60},{-19,100},{-19,90},{-9,90},{-9,100},{-93,-73},{-93,73},{-87,65},{-65,65},{-65,87},{-100,74},{-90,60},{-60,60},{-74,100},{-60,90},{-73,93},{-73,-93},{-65,-87},{-65,-65},{-87,-65},{-74,-100},{-60,-90},{-60,-60},{-100,-74},{-90,-60},{73,-93},{93,-73},{87,-65},{65,-65},{65,-87},{100,-74},{90,-60},{60,-60},{74,-100},{60,-90},{93,73},{73,93},{65,87},{65,65},{87,65},{74,100},{60,90},{60,60},{100,74},{90,60},{-47,100},{-47,90},{-37,90},{-37,100},{-100,37},{-90,37},{-90,47},{-100,47},{-100,9},{-90,9},{-90,19},{-100,19},{-100,-19},{-90,-19},{-90,-9},{-100,-9},{-100,-47},{-90,-47},{-90,-37},{-100,-37},{-35,-100},{-35,-90},{-45,-90},{-45,-100},{-8,-100},{-8,-90},{-18,-90},{-18,-100},{18,-100},{18,-90},{8,-90},{8,-100},{47,-100},{47,-90},{37,-90},{37,-100},{100,-37},{90,-37},{90,-47},{100,-47},{100,-9},{90,-9},{90,-19},{100,-19},{100,19},{90,19},{90,9},{100,9},{100,47},{90,47},{90,37},{100,37}},
segments={{7,6,5,8,9,7},{1,2,3,4,10,1},{19,17,16,15,18,19},{14,0,11,12,13,14},{29,27,26,25,28,29},{24,20,21,22,23,24},{39,37,36,35,38,39},{34,30,31,32,33,34},{40,41,42,43,40},{51,50,49,52,53,51},{45,46,47,48,54,45},{63,61,60,59,62,63},{58,44,55,56,57,58},{73,71,70,69,72,73},{68,64,65,66,67,68},{83,81,80,79,82,83},{78,74,75,76,77,78},{84,85,86,87,84},{95,94,93,96,97,95},{89,90,91,92,98,89},{107,105,104,103,106,107},{102,88,99,100,101,102},{117,115,114,113,116,117},{112,108,109,110,111,112},{127,125,124,123,126,127},{122,118,119,120,121,122},{128,129,130,131,128},{139,138,137,140,141,139},{133,134,135,136,142,133},{151,149,148,147,150,151},{146,132,143,144,145,146},{161,159,158,157,160,161},{156,152,153,154,155,156},{171,169,168,167,170,171},{166,162,163,164,165,166},{172,173,174,175,172},{179,176,177,178,179},{183,180,181,182,183},{187,184,185,186,187},{191,188,189,190,191},{195,192,193,194,195},{199,196,197,198,199},{203,200,201,202,203},{207,204,205,206,207},{211,208,209,210,211},{215,212,213,214,215},{219,216,217,218,219},{223,220,221,222,223}},
colors={a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a}
vertexes={{-30,-13},{-28,18},{-44,18},{-13,0},{-28,-18},{-44,-18},{-39,13},{-30,13},{-39,-13},{-19,0},{13,-30},{-18,-28},{-18,-44},{0,-13},{18,-28},{18,-44},{-13,-39},{-13,-30},{13,-39},{0,-19},{30,13},{28,-18},{44,-18},{13,0},{28,18},{44,18},{39,-13},{30,-13},{39,13},{19,0},{-13,30},{18,28},{18,44},{0,13},{-18,28},{-18,44},{13,39},{13,30},{-13,39},{0,19}},
segments={{3,4,5,2,1,3},{9,0,8,6,7,9},{15,12,11,13,14,15},{19,10,18,16,17,19},{25,22,21,23,24,25},{29,20,28,26,27,29},{35,32,31,33,34,35},{39,30,38,36,37,39}},
colors={a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a,a,b,b,b,b,b,a,a,a,a}
vertexes={{18,88},{0,79},{0,73},{-13,90},{18,104},{-13,99},{13,90},{13,99},{-18,104},{-18,88},{79,0},{99,13},{90,-13},{99,-13},{18,-104},{18,-88},{0,-73},{104,18},{88,18},{0,-79},{13,-99},{-13,-90},{-13,-99},{73,0},{104,-18},{88,-18},{90,13},{-18,-104},{-90,-13},{-88,18},{-104,18},{-73,0},{-88,-18},{-104,-18},{-99,13},{-90,13},{-99,-13},{-79,0},{13,-90},{-18,-88}},
segments={{31,32,33,30,29,31},{37,28,36,34,35,37},{14,27,39,16,15,14},{19,38,20,22,21,19},{17,24,25,23,18,17},{10,26,11,13,12,10},{8,4,0,2,9,8},{1,3,5,7,6,1}},
colors={b,a,b,a,b,a,a,a,b,b,a,a,a,a,b,b,b,b,b,a,a,a,a,b,b,b,a,b,a,b,b,b,b,b,a,a,a,a,a,b}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 60, 8, 0xffffffaa, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 60*(4/6), 16, 0xffffff66, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 40, 8, 0xffffffff, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 40*(4/6), 16, 0xffffff99, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 40*(2/6), 12, 0xffffff88, 0)
meshes={
vertexes={{70,70},{82,0},{92,0},{60,80},{40,70},{44,62},{60,70},{80,80},{-70,70},{-82,0},{-92,0},{-60,80},{-40,70},{-44,62},{-60,70},{-80,80},{70,-70},{60,-80},{40,-70},{44,-62},{60,-70},{80,-80},{-70,-70},{-60,-80},{-40,-70},{-44,-62},{-60,-70},{-80,-80}},segments={{2,7,3,4,5,6,0,1,16,20,19,18,17,21,2},{10,15,11,12,13,14,8,9,22,26,25,24,23,27,10}}
vertexes={{40,20},{30,0},{20,0},{46,30},{57,20},{51,14},{44,20},{35,30},{-40,20},{-30,0},{-20,0},{-46,30},{-57,20},{-51,14},{-44,20},{-35,30},{40,-20},{46,-30},{57,-20},{51,-14},{44,-20},{35,-30},{-40,-20},{-46,-30},{-57,-20},{-51,-14},{-44,-20},{-35,-30}},segments={{2,7,3,4,5,6,0,1,16,20,19,18,17,21,2},{10,15,11,12,13,14,8,9,22,26,25,24,23,27,10}}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 55, 40, 0xffffff90, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 35, 30, 0xffffffff, 0)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function add_partial_circle(mesh, n1, n2, radius1, radius2, color, angle_start, angle_width)
angle_end = angle_start + angle_width
angle_start = angle_start - angle_width
local compute_vertex = function(i)
if i <= n1 then
local angle = (i - 1) * (angle_end - angle_start) / (n1-1)
local sin_angle, cos_angle = math.sincos(angle_start + angle)
return {cos_angle * radius1, sin_angle * radius1}, color
else
local j = n2 - (i - n1) + 1
local angle = (j - 1) * (angle_end - angle_start) / (n2-1)
local sin_angle, cos_angle = math.sincos(angle_start + angle)
return {cos_angle * radius2, sin_angle * radius2}, color
end
end
mh.add_computed_segments_to_mesh(mesh, n1 + n2, compute_vertex, true)
end
function add_doted_arc(mesh, n, r, angle_start, angle_width)
n = n - 1
local vertexes = {}
local colors = {}
local da = angle_width / n
for i=0,n do
local angle = angle_start + i * angle_width / n
local sin_angle, cos_angle = math.sincos(angle)
local sin_angle2, cos_angle2 = math.sincos(angle + da / 2 )
table.insert(vertexes, {sin_angle * r, cos_angle * r})
table.insert(vertexes, {sin_angle2 * r, cos_angle2 * r})
table.insert(colors, 0xffffffff)
table.insert(colors, 0xffffffff)
end
mh.add_segments_to_mesh(mesh, vertexes, colors)
end
local outer = mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(outer, {0, 0, 0}, 70, 40, 0xffffffff, 0)
mh.add_horizontal_regular_polygon_to_mesh(outer, {0, 0, 0}, 71, 40, 0xffffffff, 0)
local d_angle = 0.375
local r1 = 23
local r2 = 56
add_partial_circle(outer, 6, 9, r1, r2, 0xffffffff, 0, d_angle)
add_partial_circle(outer, 6, 9, r1, r2, 0xffffffff, 2 * math.tau / 6, d_angle)
add_partial_circle(outer, 6, 9, r1, r2, 0xffffffff, 4 * math.tau / 6, d_angle)
local inner = mh.new_mesh()
d_angle = {0.09, 0.075, 0.05, 0.02}
r1 = 6
r2 = 35
for i=1,#d_angle do
local da = d_angle[i]
add_partial_circle(inner, 6, 9, r1, r2, 0xffffffff, math.tau / 6, da)
add_partial_circle(inner, 6, 9, r1, r2, 0xffffffff, 3 * math.tau / 6, da)
add_partial_circle(inner, 6, 9, r1, r2, 0xffffffff, 5 * math.tau / 6, da)
end
add_doted_arc(inner, 10, 56, 0, math.tau / 7)
add_doted_arc(inner, 10, 56, 2 * math.tau / 6, math.tau / 7)
add_doted_arc(inner, 10, 56, 4 * math.tau / 6, math.tau / 7)
meshes = {
outer,
inner,
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function add_doted_arc(mesh, n, r, angle_start, angle_width)
n = n - 1
local vertexes = {}
local colors = {}
local da = angle_width / n
for i=1,n do
local angle = angle_start + i * angle_width / n
local sin_angle, cos_angle = math.sincos(angle)
local sin_angle2, cos_angle2 = math.sincos(angle + da / 2 )
table.insert(vertexes, {sin_angle * r, cos_angle * r})
table.insert(vertexes, {sin_angle2 * r, cos_angle2 * r})
table.insert(colors, 0xffffffff)
table.insert(colors, 0xffffffff)
end
mh.add_segments_to_mesh(mesh, vertexes, colors)
end
local outer = mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(outer, {0, 0, 0}, 70, 40, 0xffffffff, 0)
mh.add_horizontal_regular_polygon_to_mesh(outer, {0, 0, 0}, 71, 40, 0xffffffff, 0)
local inner = mh.new_mesh()
add_doted_arc(outer, 17, 56, 4 * math.tau/ 6, math.tau / 3 - 0.4)
add_doted_arc(outer, 17, 56, 6 * math.tau/ 6, math.tau / 3 - 0.4)
add_doted_arc(outer, 17, 56, 8 * math.tau/ 6, math.tau / 3 - 0.4)
local vertexes = {}
local colors = {}
local r1 = 50
local r2 = 10
for i = 1,3 do
local angle = i * math.tau / 3
local sin,cos =  math.sincos(angle)
table.insert(vertexes, {sin * r2, cos * r2, -10})
table.insert(vertexes, {sin * r1, cos * r1, 0})
table.insert(vertexes, {sin * r1, cos * r1, 0})
table.insert(vertexes, {sin * r2, cos * r2, 10})
table.insert(colors, 0xffffff30)
table.insert(colors, 0xffffff30)
table.insert(colors, 0xffffffff)
table.insert(colors, 0xffffffff)
end
inner.vertexes = vertexes
inner.segments = {{0,1},{2,3},{4,5},{6,7},{8,9},{10,11},{0,4,8,0},{2,6,10,2},{3,7,11,3}}
inner.colors = colors
meshes = {
outer,
inner,
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh()
local vertexes = {}
local colors = {}
for i=0,19 do
local angle = 3.1415 * 2 * i / 20
local sin_angle, cos_angle = math.sincos(angle)
table.insert(vertexes, {sin_angle * 40, cos_angle * 40})
table.insert(vertexes, {sin_angle * 30, cos_angle * 30})
table.insert(colors, 0xffffffff)
table.insert(colors, 0xffffffff)
end
mh.add_segments_to_mesh(meshes[2], vertexes, colors)
local vertexes = {}
local colors = {}
for i=0,19 do
local angle = 3.1415 * 2 * i / 20
local sin_angle, cos_angle = math.sincos(angle)
local sin_angle2, cos_angle2 = math.sincos(angle+0.1)
table.insert(vertexes, {sin_angle * 70, cos_angle * 70, 0})
table.insert(vertexes, {sin_angle2 * 70, cos_angle2 * 70, 0})
table.insert(colors, 0xffffffff)
table.insert(colors, 0xffffffff)
end
mh.add_segments_to_mesh(meshes[1], vertexes, colors)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 20, 15, 0xffffffaa, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 60, 30, 0xffffffff, 0)local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local a = 140
local b = 40
meshes = {
mh.new_mesh(),
vertexes = {{a,0},{b,0},{-a,0},{-b,0},{0,a},{0,b},{0,-a},{0,-b},{0,0}},
segments = {{0,1,8},{2,3,8},{4,5,8},{6,7,8}},
colors = {0,0xffffffff,0,0xffffffff,0,0xffffffff,0,0xffffffff,0}
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 60, 25, 0xffffffaa, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 40, 30, 0xffffffff, 0)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0, 0, 0}, 60, 4, 0xffffffaa, 0)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 40, 4, 0xffffffff, 0)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local m = mh.new_mesh()
local m2 = mh.new_mesh()
local c= {0x80808000, 0xffffffff,  0xffffffff, 0xffffff00}
local n = 7
for i=0,n-1 do
local delta = (i + 0.5) / n
local angle = math.acos(delta)
local x, y = math.sincos(angle)
x = x * 70
x2 =x* 1.6
y = y * 70
if i % 2 == 0 then
y = -y
end
local v = {{-x2, y}, {-x, y}, {x, y}, {x2, y}}
mh.add_line_to_mesh(m, v, c, false)
v = {{-x2, -y}, {-x, -y}, {x, -y}, {x2, -y}}
mh.add_line_to_mesh(m2, v, c, false)
end
meshes = {
m, m2
}mh = require("/static/graphics/helpers/mesh_helpers.lua")
h = require("/static/graphics/controllers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh(), mh.new_mesh(), mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(meshes[3], {0, 0, 0}, 20, 30, 0xffffff80, 0)
h.add_partial_circle(meshes[3], 16, 30, 0xffffffff, 0, 3.14)
local vertexes = {}
local colors = {}
for i=0,19 do
local angle = 3.1415 * 2 * i / 20
local sin_angle, cos_angle = math.sincos(angle)
table.insert(vertexes, {sin_angle * 45, cos_angle * 45})
table.insert(vertexes, {sin_angle * 40, cos_angle * 40})
table.insert(colors, 0xffffffff)
table.insert(colors, 0xffffffff)
end
mh.add_segments_to_mesh(meshes[4], vertexes, colors)
h.add_partial_circle(meshes[1], 16, -70, 0xffffffff, 0 + 3.14/2, 3.14 + 3.14/2)
h.add_partial_circle(meshes[2], 16, -80, 0xffffff70, 0, 3.14)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local h = require("/static/graphics/controllers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh(), mh.new_mesh(), mh.new_mesh(),
h.add_partial_circle(meshes[1], 20, -70, 0xffffff70, 3.14/2, -3.14/2)
h.add_partial_circle(meshes[2], 20, 60, 0xffffff70, -3.14/2, 3.14/2)
for i=5,14 do
local angle = 3.1415 * 2 * i / 20
h.add_partial_circle(meshes[1], 4, -70, 0xffffffff, angle, angle + 3.14 / 15)
h.add_partial_circle(meshes[2], 4, 60, 0xffffffff, angle, angle + 3.14 / 15)
end
local da = 0.6
local db = 0.7
for i=1,4 do
local angle = 3.1415 * 2 * i / 4
h.add_partial_circle(meshes[3], 10, 30, 0xffffff80, angle - da, angle + da)
h.add_partial_circle(meshes[4], 10, 40, 0xffffffff, angle - db, angle + db)
end
mh.add_horizontal_regular_polygon_to_mesh(meshes[4], {0, 0, 0}, 15, 20, 0xffffffff, 0)
local r1 = 90
local r2 = 75
local w1 = 20
local c1 = 0xffffffff
local r3 = 40
local r4 = 15
meshes = {
vertexes = {{r1-w1,-r1},{r1,-r1},{r1,r1},{r1-w1,r1},
{-r1+w1,-r1},{-r1,-r1},{-r1,r1},{-r1+w1,r1},
{r2-w1,-r2},{r2,-r2},{r2,-r2+w1},
{r2-w1,r2},{r2,r2},{r2,r2-w1},
{-r2+w1,-r2},{-r2,-r2},{-r2,-r2+w1},
{-r2+w1,r2},{-r2,r2},{-r2,r2-w1},
segments = {{0,1,2,3}, {4,5,6,7}, {8,9,10},{11,12,13},{14,15,16},{17,18,19}},
colors = {c1,c1,c1,c1, c1,c1,c1,c1, c1,c1,c1, c1,c1,c1, c1,c1,c1, c1,c1,c1}
vertexes = {{r3,r3},{r3,-r3},{-r3,-r3},{-r3,r3}, {r4,0},{-r4,0},{0,r4},{0,-r4},},
segments = {{0,1,2,3,0},{4,5},{6,7}},
colors = {c1,c1,c1,c1, c1,c1,c1,c1}
local a = 8
local b = 8
local y_offset = 4
local offset = 4
local k = 2
local j = {
{-a / 2, b + y_offset},
{a / 2, b + y_offset},
{-a / 2, 0 + y_offset},
{a / 2, 0 + y_offset},
{-a / 2, -b + y_offset},
{a / 2, -b + y_offset},
{0, y_offset},
local symbols = {
vertexes = {j[1], j[5], j[3], j[2], j[4]},
segments = {{0, 1, 4}, {2, 3}}
vertexes = {j[2], j[6], j[1], j[5], {j[3][1], j[3][2] + offset}, {j[3][1], j[3][2] - offset}},
segments = {{0, 1}, {2, 4}, {3, 5}}
vertexes = {j[2], j[3], j[4], j[5]},
segments = {{0, 1, 2, 3}}
vertexes = {j[2], j[4], j[5], j[6]},
segments = {{0, 1, 2, 3}}
vertexes = {j[2], j[5], j[6], j[7]},
segments = {{0, 1}, {2, 3}}
vertexes = {j[1], j[4], j[5]},
segments = {{0, 1, 2, 0}}
vertexes = {j[1], j[3], j[4], j[6], j[2], j[5], {j[4][1], j[4][2] + offset}, {j[3][1], j[3][2] - offset}},
segments = {{0, 1, 2, 3}, {4, 6}, {5, 7}}
vertexes = {j[3], j[1], j[6], j[5]},
segments = {{0, 1, 2, 3}}
vertexes = {j[1], j[2], j[3], j[4], j[5], j[6]},
segments = {{0, 1}, {2, 3}, {4, 5}}
vertexes = {j[3], j[4], j[6]},
segments = {{0, 1, 2, 0}}
vertexes = {j[1], j[4], j[6], j[3], j[5]},
segments = {{0, 1, 2}, {3, 4}}
vertexes = {j[1], j[5], j[3], j[4], j[2]},
segments = {{0, 1}, {2, 3, 4}}
local iR = 40
local oR = 60
local lR = oR - a * 2
local oiR1 = lR - a * 1.5
local oiR2 = lR + a * 1.5 + 8
local angle_offset = math.pi * 2 / (#symbols - 1)
local index = 0
local counter = 1
local precision = 30
local iVertexes, iSegments, oVertexes, oSegments = {}, {}, {}, {}
for _, symbol in ipairs(symbols) do
local ang = counter * angle_offset
local dx, dy = math.cos(ang) * lR, math.sin(ang) * lR
for _, vertex in ipairs(symbol.vertexes) do
local l = math.sqrt(vertex[1] ^ 2 + vertex[2] ^ 2)
local f = ang + math.atan(vertex[2], vertex[1]) - math.pi / 2
table.insert(oVertexes, {dx + math.cos(f) * l, dy + math.sin(f) * l})
end
for _, segment in ipairs(symbol.segments) do
local s = {}
for _, i in ipairs(segment) do
table.insert(s, index + i)
end
table.insert(oSegments, s)
end
index = index + #symbol.vertexes
counter = counter + 1
if counter == #symbols then
break
end
end
local circle_offset = math.pi * 2 / precision
function add_circle(vArr, sArr, r)
local segment = {}
local fIndex = index
for i = 1, precision do
table.insert(vArr, {r * math.cos(circle_offset * i), r * math.sin(circle_offset * i)})
table.insert(segment, index)
index = index + 1
end
table.insert(segment, fIndex)
table.insert(sArr, segment)
end
add_circle(oVertexes, oSegments, oiR1)
add_circle(oVertexes, oSegments, oiR2)
index = 0
add_circle(iVertexes, iSegments, oiR1 - a / 2)
meshes = {
vertexes = oVertexes,
segments = oSegments
vertexes = iVertexes,
segments = iSegments
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh()
for x = -2000,2000,10 do
local color = 0xffffff10
if x % 100 == 0 then
color = 0xffffff30
end
if x == 0 then
color = 0xffffff60
end
mh.add_line_to_mesh(meshes[1], {{x, -2000}, {x, 2000}}, {color, color}, false)
mh.add_line_to_mesh(meshes[1], {{-2000, x}, {2000, x}}, {color, color}, false)
end
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh()
for x = 0,2560,16 do
local color = 0xffffff10
if x % 256 == 0 then
color = 0xffffff30
end
mh.add_line_to_mesh(meshes[1], {{x, 0}, {x, 2560}}, {color, color}, false)
mh.add_line_to_mesh(meshes[1], {{0, x}, {2560, x}}, {color, color}, false)
end
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function CreateAsteroidMesh()
local mesh = mh.new_mesh()
local vertexes = {}
local colors = {}
for i=0,19 do
local angle = (math.pi / 10) * i
local radius = math.random(16, 26)
local vertex = {radius * math.cos(angle), radius * math.sin(angle)}
table.insert(vertexes, vertex)
table.insert(colors, 0xffffffff)
end
mh.add_line_to_mesh(mesh, vertexes, colors, true)
return mesh
end
meshes = {}
for i=0, 6 do
table.insert(meshes, CreateAsteroidMesh())
end
function NewBafMesh()
local x0 = -12
local x1 = -6
local x2 = 20
local y0 = -16
return {
vertexes = {{x0,y0}, {x2,0}, {x0,-y0}, {x1,0},     {x0,0,y0}, {x2,0,0}, {x0,0,-y0}, {x1,0,0}},
segments = {{0,1,2,3,0}, {4,5,6,7,4}},
colors = 0xffffffff
end
local function Slope(x1, y1, x2, y2)
local dx = x2 - x1
local dy = y2 - y1
if dx == 0 then
return 0
end
return dy/dx
end
function NewBafTailedMesh()
local x0 = -12
local x1 = -6
local x2 = 20
local y0 = -16
local blue = 0x0799deff
local white = 0xffffffff
local slope = Slope(x0, y0, x1, 0)
local slope_offset = 0.7
return {
vertexes = {{x0,y0}, {x2,0}, {x0,-y0}, {x0+slope_offset,-y0 - slope * slope_offset},{x1,0}, {x0 + slope_offset,y0 + slope * slope_offset},
{x0,0,y0}, {x2,0,0}, {x0,0,-y0}, {x0 + 1,0,-y0 - slope * slope_offset},{x1,0,0},{x0 + 1,0,y0 + slope * slope_offset}},
segments = {{0,1,2,3,4,5,0}, {6,7,8,9,10,11,6}},
colors = {blue, blue, blue, white, white, white,
blue, blue, blue, white, white, white}
end
meshes = {
NewBafMesh(),
NewBafMesh(),
NewBafMesh(),
NewBafMesh(),
NewBafMesh(),
NewBafTailedMesh(),
NewBafTailedMesh(),
NewBafTailedMesh(),
NewBafTailedMesh(),
NewBafTailedMesh()
}c = require("/static/graphics/helpers/color_helpers.lua")
function CreateMesh(color)
local z = 30
local mesh = {}
mesh.segments = {}
mesh.vertexes = {{0,0,z}}
mesh.colors = {color}
local transparent_color = c.make_color_with_alpha(color, 0)
for i = 0, 5 do
local a = i * 0.03
local x,y = math.sincos(a)
x = x * 80
y = y * 80
local index = #mesh.vertexes
table.insert(mesh.segments, {index, 0, index + 1})
table.insert(mesh.vertexes, {x, y, z})
table.insert(mesh.vertexes, {-x, -y, z})
table.insert(mesh.colors, {transparent_color})
table.insert(mesh.colors, {transparent_color})
end
return mesh
end
meshes = {
CreateMesh(0xff0000ff),
CreateMesh(0x1010ffff)
meshes = {}
local function DrawPolygon(mesh,center,radius,precision,color, z, offset)
local segment = {}
local start_index = #mesh.vertexes
local Z = (z or 0) + (center[3] or 0)
for i = 0, precision - 1 do
local angle = 2 * math.pi / precision * i + (offset or math.pi/2)
local x = math.cos(angle) * radius
local y = math.sin(angle) * radius
table.insert(segment, #mesh.vertexes)
table.insert(mesh.vertexes, {center[1] + x, center[2] + y, Z})
table.insert(mesh.colors, color)
end
table.insert(segment, start_index)
table.insert(mesh.segments, segment)
end
local function BombyMesh()
local Mesh = {
segments = {},
vertexes = {},
colors = {}
local core_radius = 20
local core_precision = 7
local circles_radius = 5
local circles_distance = core_radius + circles_radius * 2
local circle_precision = 7
local circle_amount = core_precision
local circle_offset = math.pi/36
local shell_color = 0x8133ffff
local shell_radius = circles_distance + circles_radius * 4
local shell_precision = 7
DrawPolygon(Mesh, {0,0,0}, core_radius, core_precision, shell_color)
do
local color_choices = {
0x45bfbfff,
0x30b3ffff,
0x43aeccff,
0x50fa80ff,
0xd28affff,
0xa2de6dff
for i = 1, circle_amount do
local offset = math.pi / circle_amount
local angle = 2 * math.pi / circle_amount * i + math.pi/2
local center = {circles_distance * math.cos(angle + circle_offset), circles_distance * math.sin(angle + circle_offset)}
local center2 = {circles_distance * math.cos(angle - circle_offset), circles_distance * math.sin(angle - circle_offset)}
local choice = 5
DrawPolygon(Mesh, center, circles_radius, circle_precision, color_choices[choice], 10, angle)
DrawPolygon(Mesh, center2, circles_radius, circle_precision, color_choices[choice], 10, angle)
end
end
DrawPolygon(Mesh, {0,0}, shell_radius, shell_precision, shell_color)
local robe_z = -5
for i = 1, 2 do
DrawPolygon(Mesh, {0,0}, shell_radius + 4 * i, shell_precision, shell_color, robe_z * i)
end
local cannon_z = 40
local cannon_precision = 7
local cannon_radius = 7
for i = 1, 3 do
DrawPolygon(Mesh, {0,0}, cannon_radius, cannon_precision, shell_color, cannon_z * i)
end
return Mesh
end
local function BombMesh()
local Mesh = {
segments = {},
vertexes = {},
colors = {}
local precision = 8
local radius1 = 10
local radius2 = 17
local color1 = 0xde52ffff
local color2 = 0x750091ff
DrawPolygon(Mesh, {0,0}, radius1, precision, color1)
DrawPolygon(Mesh, {0,0}, radius2, precision, color2)
return Mesh
end
local function ExplosionMesh()
local Mesh = {
segments = {},
vertexes = {},
colors = {}
local radius = 100
local radius_1 = 90
local radius_2 = 30
local precision = 15
local color = 0xff0000ff
local color_decrement = 245
DrawPolygon(Mesh, {0,0}, radius, precision, color)
local line_count = 8
local tau = 2 * math.pi
for i = 0, line_count - 1 do
local angle = tau / line_count * i
local x1 = radius_1 * math.cos(angle)
local x2 = radius_2 * math.cos(angle)
local y1 = radius_1 * math.sin(angle)
local y2 = radius_2 * math.sin(angle)
table.insert(Mesh.vertexes, {x1, y1, 15})
table.insert(Mesh.vertexes, {x2, y2, 0})
table.insert(Mesh.segments, {#Mesh.vertexes - 1, #Mesh.vertexes - 2})
table.insert(Mesh.colors, color - 50)
table.insert(Mesh.colors, color - color_decrement)
end
return Mesh
end
meshes[1] = BombyMesh()
meshes[2] = BombMesh()
meshes[3] = ExplosionMesh()local x = 0.525731112119133606 * 15;
local z = 0.850650808352039932 * 15;
local n = 0;
meshes = {
vertexes = {{-x,n,z}, {x,n,z}, {-x,n,-z}, {x,n,-z},
{n,z,x}, {n,z,-x}, {n,-z,x}, {n,-z,-x},
{z,x,n}, {-z,x, n}, {z,-x,n}, {-z,-x, n}},
segments = {{0,1},{0,4},{0,6},{0,9},{0,11},
}local radius = 20
local height = 10
function mesh_with_color()
return {
vertexes = {{radius, 0, height},
{radius, 0, -height},
{-radius, 0, height},
{-radius, 0, -height},
{0, radius, height},
{0, radius, -height},
{0, -radius, height},
{0, -radius, -height},
{0, height, radius},
{0, -height, radius},
{0, height, -radius},
{0, -height, -radius},
segments = {{0,1,2,3,0},{4,5,6,7,4}, {8,9,10,11,8}},
end
meshes = {
mesh_with_color(),
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local helper = require("/static/graphics/helpers/mesh_helpers.lua")
local r = 20
local h = 10
local w = 6
local c = 0xffffffff
local c2 = 0xffffff80
local c3 = 0xffffff20
local tri_vertexes = {
{r, w, 0},
{r, -w, 0},
{r + h, 0, 0},
{r, 0, 0},
local tri_segments = {{0,2,1},{3,2}}
local innermesh_0 = helper.new_mesh()
for i = 1,8 do
local new_vertexes = geometry.rotate_vertexes_around_z(tri_vertexes, i * math.tau / 8)
helper.add_vertexes_to_mesh(innermesh_0, new_vertexes, tri_segments, c)
end
helper.add_horizontal_regular_polygon_to_mesh(innermesh_0, {0,0,0}, r + 1, 20, c, 0)
local innermesh_1 = helper.new_mesh()
local radius = 15
color = c2
local compute_vertex = function(i)
local angle = i * 2 * math.tau / 5
local sin_angle, cos_angle = math.sincos(angle)
return {cos_angle * radius, sin_angle * radius, 5}, color
end
helper.add_computed_segments_to_mesh(innermesh_1, 5, compute_vertex, true)
local explosion_mesh_0 = helper.new_mesh()
radius = 100
helper.add_horizontal_regular_polygon_to_mesh(explosion_mesh_0, {0,0,0}, radius + 10, 50, c, 0)
helper.add_horizontal_regular_polygon_to_mesh(explosion_mesh_0, {0,0,0}, radius + 20, 50, c, 0)
helper.add_horizontal_regular_polygon_to_mesh(explosion_mesh_0, {0,0,0}, 20, 5, c3, 0)
helper.add_horizontal_regular_polygon_to_mesh(explosion_mesh_0, {0,0,0}, radius, 5, c2, 0)
local explosion_mesh_1 = helper.new_mesh()
helper.add_horizontal_regular_polygon_to_mesh(explosion_mesh_1, {0,0,0}, radius - 30, 3, c2, 0)
helper.add_horizontal_regular_polygon_to_mesh(explosion_mesh_1, {0,0,0}, radius - 30, 3, c2, math.tau / 6)
local explosion_mesh_2 = helper.new_mesh()
for i = 1, 12 do
local a = i * math.tau / 12
local x,y = math.sincos(a)
helper.add_horizontal_regular_polygon_to_mesh(explosion_mesh_2, {x * radius, y * radius, 3}, 6, 10, c2, a)
end
meshes = {
innermesh_0,
innermesh_1,
explosion_mesh_0,
explosion_mesh_1,
explosion_mesh_2,
local w = 20
local v = 3
meshes = {
vertexes = {
{-w, -w, -w}, {w, -w, -w}, {w, w, -w}, {-w, w, -w}, {-w, -w, w}, {w, -w, w}, {w, w, w},
{-w, w, w},
segments = {{0, 1, 2, 3, 0}, {4, 5, 6, 7, 4}, {0, 4}, {1, 5}, {2, 6}, {3, 7}},
colors = 0xffffffff
vertexes = {
{v, -v}, {-v, -v}, {v, 0}, {-v ,0}, {v, v}, {-v ,v}
segments = {{0, 1}, {2, 3}, {4, 5}},
colors = 0xffffffff
local x = 0.525731112119133606 * 20;
local z = 0.850650808352039932 * 20;
local n = 0;
meshes = {
vertexes = {{-x,n,z}, {x,n,z}, {-x,n,-z}, {x,n,-z},
{n,z,x}, {n,z,-x}, {n,-z,x}, {n,-z,-x},
{z,x,n}, {-z,x, n}, {z,-x,n}, {-z,-x, n}},
segments = {{0,1},{0,4},{0,6},{0,9},{0,11},
}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function CreateMesh(color1, color2)
local big_radius = 25
local small_radius = 15
local corners1 = 8
local corners2 = 5
local mesh = mh.new_mesh()
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0, 0, 1}, big_radius, corners1, color1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1, 0, 0}, big_radius, corners1, color1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0, 0, 1}, small_radius, corners2, color2, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1, 0, 0}, small_radius, corners2, color2, 0)
return mesh
end
meshes = {
CreateMesh(0xdd6505ff, 0xdd1010ff),
CreateMesh(0x00ffffff, 0x0000ffff),
require("/static/graphics/enemies/kamikaze_template.lua")
local helper = require("/static/graphics/helpers/mesh_helpers.lua")
local y = 4
local y2 = 13
helper.add_line_to_mesh(meshes[1], {{-10 + 5, y, 4}, {-18 + 5, y2, 12},  {-8 + 5, y2, 12}, {0 + 5, y, 4}}, {0x00ffffff, 0x00ffffff, 0x00ffffff, 0x00ffffff}, false)
helper.add_line_to_mesh(meshes[1], {{-10 + 5, -y, 4}, {-18 + 5, -y2, 12},  {-8 + 5, -y2, 12}, {0 + 5, -y, 4}}, {0x00ffffff, 0x00ffffff, 0x00ffffff, 0x00ffffff}, false)
local m_no_laser = meshes[1]
local burn1 = meshes[2]
local burn2 = meshes[3]
local m_red_laser = helper.clone_mesh(m_no_laser)
local m_green_laser = helper.clone_mesh(m_no_laser)
helper.add_segments_to_mesh(m_red_laser, {{23+ 5, 0}, {500+ 5, 0}}, {0xff0000a0, 0xff000000})
helper.add_segments_to_mesh(m_green_laser, {{23+ 5, 0}, {500+ 5, 0}}, {0x00ff00ff, 0x00ff0000})
meshes = {m_red_laser, m_green_laser, m_no_laser, burn1, burn2}
local a=0xffffffff
local b=0x00ffffff
local c=0xffff0028
local d=0xffff00ff
meshes = {
vertexes={{-11,-7},{-14,-7},{28,-2},{17,-8},{4,-8},{-3,-24},{-14,-24},{-5,19},{-9,19},{12,-5,3},{-6,24},{19,-2,3},{11,-8},{-1,-19},{-14,-19},{-6,-24},{-5,-19},{-11,-24},{-9,-19},{-11,7},{-14,7},{28,2},{17,8},{4,8},{-3,24},{-14,24},{28,0},{-11,24},{12,5,3},{20,0,3},{19,2,3},{11,8},{-1,19},{-14,19}},
segments={{31,28,30,29,11,9,12},{14,13},{16,15},{18,17},{26,2,3,4,5,6,0,1,20,19,25,24,23,22,21,26},{33,32},{10,7},{27,8}},
colors={a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,a,a,a,a,a,b,b,a,b,b,b,b,b,b,b}
vertexes={{-15,3},{-20,7},{-26,8},{-33,6},{-24,3},{-31,1},{-26,-1},{-30,-3},{-23,-5},{-31,-7},{-25,-8},{-18,-8},{-15,-5}},
segments={{0,1,2,3,4,5,6,7,8,9,10,11,12}},
colors={c,c,d,d,d,d,d,d,d,d,d,c,c}
vertexes={{-15,4},{-22,8},{-28,7},{-22,3},{-29,2},{-23,-2},{-29,-3},{-23,-5},{-28,-8},{-18,-8},{-14,-5}},
segments={{0,1,2,3,4,5,6,7,8,9,10}},
colors={c,d,d,d,d,d,d,d,d,c,c}
local helper = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {helper.new_mesh(), helper.new_mesh(), helper.new_mesh(), helper.new_mesh()}
function addLine(mesh, y, color)
local vertexes = {}
local colors = {}
for x = -3000,3000,200 do
table.insert(vertexes, {x, y})
table.insert(colors, color)
end
helper.add_line_to_mesh(mesh, vertexes, colors, false)
end
function addDottedLine(mesh, y, color)
local colors = {color, color}
for x = -3000,3000,200 do
vertexes = {{x, y}, {x + 100, y}}
helper.add_line_to_mesh(mesh, vertexes, colors, false)
end
end
addLine(meshes[1], 0, 0xffffffff)
addDottedLine(meshes[3], 0, 0xffffffff)
for y = -2,2,0.5 do
addLine(meshes[2], y, 0xffffffff)
addDottedLine(meshes[4], y, 0xffffffff)
endfunction CreateMothershipMesh(numberOfCorners, numberOfFrames, currentFrame)
local mesh = {}
mesh.vertexes = {}
mesh.segments = {{}, {}}
mesh.colors = {}
local innerRadius = 25
local outerRadius = 50
local innerInnerRadius = 10
local innerIndex = 0
local outerIndex = numberOfCorners
local innerInnerIndex = numberOfCorners * 2
local angleOffset = (currentFrame * 2 * math.pi) / numberOfFrames
local innerAlpha = 90 + 90 * math.cos(angleOffset * 2)
local angleDelta = 2 * math.pi / numberOfCorners
for i=1, numberOfCorners do
local innerAngle = angleOffset + ((i - 1) * angleDelta)
local outerAngle = -angleOffset + ((i - 1) * angleDelta)
local innerInnerAngle = -2 * angleOffset + ((i - 1) * angleDelta)
mesh.vertexes[innerIndex + i] = {math.cos(innerAngle) * innerRadius, math.sin(innerAngle) * innerRadius, 40}
mesh.vertexes[outerIndex + i] = {math.cos(outerAngle) * outerRadius, math.sin(outerAngle) * outerRadius}
mesh.vertexes[innerInnerIndex + i] = {math.cos(innerInnerAngle) * innerInnerRadius, math.sin(innerInnerAngle) * innerInnerRadius, 20}
mesh.colors[innerIndex + i] = 0xffffff00 + innerAlpha
mesh.colors[outerIndex + i] = 0xffffffff
mesh.colors[innerInnerIndex + i] = 0xffffff80 - (innerAlpha / 2)
end
table.insert(mesh.vertexes, {0,0,0})
table.insert(mesh.colors, 0xffffff00)
for i=1, numberOfCorners do
table.insert(mesh.segments[1], i - 1)
table.insert(mesh.segments[2], outerIndex + i - 1)
table.insert(mesh.segments, {i - 1, outerIndex + i - 1})
table.insert(mesh.segments, {innerInnerIndex + numberOfCorners, innerInnerIndex + i - 1})
end
table.insert(mesh.segments[1], 0)
table.insert(mesh.segments[2], outerIndex)
return mesh
end
function AppendMothershipMeshes(meshTable, numberOfCorners, numberOfFrames)
for f=0, numberOfFrames-1 do
table.insert(meshTable, CreateMothershipMesh(numberOfCorners, numberOfFrames, f))
end
end
meshes = {
AppendMothershipMeshes(meshes, 3, 80)
AppendMothershipMeshes(meshes, 4, 100)
AppendMothershipMeshes(meshes, 5, 120)
AppendMothershipMeshes(meshes, 6, 140)
AppendMothershipMeshes(meshes, 7, 160)
local w = 12
local w2 = math.sqrt(w * w / 3)
local w3 = 18
local w4 = math.sqrt(w3 * w3 / 3)
local c1 = 0xffffffff
local c2 = 0xffffff40
local c3 = 0xffffff80
meshes = {
vertexes = {{-w,0}, {w,0}, {0,-w}, {0,w}, {0,0,-w}, {0,0,w}, {w2, w2, w2}, {-w2, -w2, -w2}, {w2, -w2, w2}, {-w2, w2, -w2}  , {-w2, -w2, w2}, {w2, w2, -w2}},
segments = {{0,1}, {2,3}, {4,5}, {6,7}, {8,9}, {10, 11}},
colors = {c1, c1, c1, c1, c1, c1, c2, c2 , c2, c2, c2, c2}
vertexes = {{-w3,0}, {w3,0}, {0,-w3}, {0,w3}, {0,0,-w3}, {0,0,w3}, {w4, w4, w4}, {-w4, -w4, -w4}, {w4, -w4, w4}, {-w4, w4, -w4}  , {-w4, -w4, w4}, {w4, w4, -w4}},
segments = {{0,1}, {2,3}, {4,5}, {6,7}, {8,9}, {10, 11}},
colors = {c1, c1, c1, c1, c1, c1, c3, c3 , c3, c3, c3, c3}
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local a = 20
local b = 15
local c = 10
local vertexes = {{-a,0,0},{a,0,0}, {b,c,0},{b,-c,0}, {-b,c,0},{-b,-c,0}, {b,0,c},{b,0,-c}, {-b,0,c},{-b,0,-c}}
local y = 0xffffffff
local z = 0xffffff60
local colors = {y,y,z,z,z,z,z,z,z,z}
function getVertexes(mat)
return geometry.apply_matrix_transformation_to_vertexes(mat, vertexes)
end
function m()
local mesh = mh.new_mesh()
mh.add_segments_to_mesh(mesh, vertexes, colors)
local mat = geometry.get_rotation_matrix(3.1415/2, 0, 0, 1)
mh.add_segments_to_mesh(mesh, getVertexes(mat), colors)
local mat = geometry.get_rotation_matrix(3.1415/2, 0, 1, 0)
mh.add_segments_to_mesh(mesh, getVertexes(mat), colors)
return mesh
end
meshes = {
m(),
m(),
m(),
m(),
require("/static/graphics/enemies/mothership_large_helper.lua")
meshes = {
AppendMothershipMeshes(meshes, 3, 80)require("/static/graphics/enemies/mothership_large_helper.lua")
meshes = {
AppendMothershipMeshes(meshes, 4, 100)require("/static/graphics/enemies/mothership_large_helper.lua")
meshes = {
AppendMothershipMeshes(meshes, 5, 120)require("/static/graphics/enemies/mothership_large_helper.lua")
meshes = {
AppendMothershipMeshes(meshes, 6, 140)require("/static/graphics/enemies/mothership_large_helper.lua")
meshes = {
AppendMothershipMeshes(meshes, 7, 160)function CreateMothershipMesh(numberOfCorners, numberOfFrames, currentFrame)
local mesh = {}
mesh.vertexes = {}
mesh.segments = {{}, {}}
mesh.colors = {}
local innerRadius = 25 * 1.6
local outerRadius = 50 * 1.6
local innerInnerRadius = 10 * 1.6
local spikeOuterRadius = 60 * 1.6
local spikeInnerRadius = 52 * 1.6
local innerIndex = 0
local outerIndex = numberOfCorners
local innerInnerIndex = numberOfCorners * 2
local spikesIndex1 = numberOfCorners * 3
local spikesIndex2 = numberOfCorners * 4
local spikesIndex3 = numberOfCorners * 5
local angleOffset = (currentFrame * 2 * math.pi) / numberOfFrames
local spikeAngleOffset = 2*(2 * math.pi) / numberOfFrames
local innerAlpha = 90 + 90 * math.cos(angleOffset * 2)
local angleDelta = 2 * math.pi / numberOfCorners
local spikeWidth = math.cos(angleOffset * 2) * 0.2
if spikeWidth >= 0 then
if spikeWidth < 0.02 then
spikeWidth = 0.02
end
else
if spikeWidth > -0.02 then
spikeWidth = -0.02
end
end
local z = 80
for i=1, numberOfCorners do
local innerAngle = angleOffset + ((i - 1) * angleDelta)
local outerAngle = -angleOffset + ((i - 1) * angleDelta)
local innerInnerAngle = -2 * angleOffset + ((i - 1) * angleDelta)
local spikeAngle = outerAngle + angleDelta * 0.5
mesh.vertexes[innerIndex + i] = {math.cos(innerAngle) * innerRadius, math.sin(innerAngle) * innerRadius, z}
mesh.vertexes[outerIndex + i] = {math.cos(outerAngle) * outerRadius, math.sin(outerAngle) * outerRadius}
mesh.vertexes[innerInnerIndex + i] = {math.cos(innerInnerAngle) * innerInnerRadius, math.sin(innerInnerAngle) * innerInnerRadius}
mesh.vertexes[spikesIndex1
+ i] = {math.cos(spikeAngle) * spikeOuterRadius, math.sin(spikeAngle) * spikeOuterRadius}
spikeAngle = spikeAngle - spikeWidth
mesh.vertexes[spikesIndex2
+ i] = {math.cos(spikeAngle) * spikeInnerRadius, math.sin(spikeAngle) * spikeInnerRadius}
spikeAngle = spikeAngle + spikeWidth * 2
mesh.vertexes[spikesIndex3
+ i] = {math.cos(spikeAngle) * spikeInnerRadius, math.sin(spikeAngle) * spikeInnerRadius}
mesh.colors[innerIndex + i] = 0xffffff00 + innerAlpha
mesh.colors[outerIndex + i] = 0xffffffff
mesh.colors[spikesIndex1 + i] = 0xffffffff
mesh.colors[spikesIndex2 + i] = 0xffffffff
mesh.colors[spikesIndex3 + i] = 0xffffffff
mesh.colors[innerInnerIndex + i] = 0xffffffff
end
table.insert(mesh.vertexes, {0,0,-100})
table.insert(mesh.colors, 0x0)
for i=1, numberOfCorners do
table.insert(mesh.segments[1], i - 1)
table.insert(mesh.segments[2], outerIndex + i - 1)
table.insert(mesh.segments, {i - 1, outerIndex + i - 1})
table.insert(mesh.segments, {innerInnerIndex + 4 * numberOfCorners, innerInnerIndex + i - 1})
table.insert(mesh.segments, {spikesIndex1 + i - 1, spikesIndex2 + i - 1, spikesIndex3 + i - 1, spikesIndex1 + i - 1})
end
table.insert(mesh.segments[1], outerIndex)
table.insert(mesh.segments[2], outerIndex)
return mesh
end
function AppendMothershipMeshes(meshTable, numberOfCorners, numberOfFrames)
for f=0, numberOfFrames-1 do
table.insert(meshTable, CreateMothershipMesh(numberOfCorners, numberOfFrames, f))
end
end
function OctahedronMesh()
local r = 15
local h = 19
return {
vertexes = {{r,r}, {r,-r}, {-r,-r}, {-r, r}, {0,0,h}, {0,0,-h}},
segments = {{0,1,2,3,0}, {0,4,2,5,0} , {1,4,3,5,1}}
end
meshes = {
OctahedronMesh(),
OctahedronMesh(),
OctahedronMesh(),
OctahedronMesh(),
}local w = 20
meshes = {
vertexes = {
{-w, -w, -w}, {w, -w, -w}, {w, w, -w}, {-w, w, -w}, {-w, -w, w}, {w, -w, w}, {w, w, w},
{-w, w, w},
segments = {{0, 1, 2, 3, 0}, {4, 5, 6, 7, 4}, {0, 4}, {1, 5}, {2, 6}, {3, 7}},
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local mainColor = 0xff0000ff
local secondaryColor = 0x800000ff
local highlightColor = 0xffaaaaff
local radius = 28
local sin45, cos45 = math.sincos(3.1415 / 4)
local sin60, cos60 = math.sincos(3.1415 / 3)
function MakeMesh(c0, c1, c2, r)
local mesh = mh.new_mesh()
mh.add_regular_polygon_to_mesh(mesh, {0, 0, cos45 * r}, {0, 0, 1}, sin45 * r, 6, c0, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0, 0, 1}, r, 6, c1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, -cos45 * r}, {0, 0, 1}, sin45 * r, 6, c2, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1, 0, 0}, r, 6, mainColor, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {cos60, sin60, 0}, r, 6, mainColor, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {-cos60, sin60, 0}, r, 6, mainColor, 0)
return mesh
end
meshes = {
MakeMesh(secondaryColor, secondaryColor, secondaryColor, radius),
MakeMesh(highlightColor, secondaryColor, secondaryColor, radius),
MakeMesh(secondaryColor, highlightColor, secondaryColor, radius),
MakeMesh(secondaryColor, secondaryColor, highlightColor, radius),
function square(center,radius)
local x = center[1]
local y = center[2]
local z = center[3]
local vertices = {}
table.insert(vertices,{x - radius/2, y + radius/2, z})
table.insert(vertices,{x + radius/2, y + radius/2, z})
table.insert(vertices,{x + radius/2, y - radius/2, z})
table.insert(vertices,{x - radius/2, y - radius/2, z})
return {
vertexes = vertices,
segments = {{0,1,2,3,0}}
end
local radius = 25
meshes = {
square({0,0,0},radius)
}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local a = 15
local b = 20
local c = 0xffffffff
function CreateMesh()
local mesh = mh.new_mesh()
mh.add_line_to_mesh(mesh, {{b,a,-a}, {b,a,a}, {b,-a,a}, {b,-a,-a}}, {c, c, c, c}, true)
mh.add_line_to_mesh(mesh, {{-b,a,-a}, {-b,a,a}, {-b,-a,a}, {-b,-a,-a}}, {c, c, c, c},true)
mh.add_line_to_mesh(mesh, {{a,-b,-a}, {a,-b,a}, {-a,-b,a}, {-a,-b,-a}}, {c, c, c, c},true)
mh.add_line_to_mesh(mesh, {{a,b,-a}, {a,b,a}, {-a,b,a}, {-a,b,-a}}, {c, c, c, c},true)
mh.add_line_to_mesh(mesh, {{a,-a,-b}, {a,a,-b}, {-a,a,-b}, {-a,-a,-b}}, {c, c, c, c},true)
mh.add_line_to_mesh(mesh, {{a,-a,b}, {a,a,b}, {-a,a,b}, {-a,-a,b}}, {c, c, c, c},true)
return mesh
end
meshes = {
CreateMesh(),
helper = require("/static/graphics/helpers/mesh_helpers.lua")
function circle()
local m = helper.new_mesh()
local number_of_points = 20
helper.add_horizontal_regular_polygon_to_mesh(m, {0, 0, 0}, 12, number_of_points, 0xffffffff, 0)
return m
end
local dx = 13
local dy = dx*1.154
local f = 0.5
meshes = {
vertexes = {{-dx,-dy}, {dx, 0}, {-dx,dy}, {-dx,0,-dy}, {dx, 0,0}, {-dx,0,dy}},
segments = {{0,1,2,0}, {3,4,5,3}},
colors = 0xffffffff
vertexes = {{-dx,-dy}, {dx, -dy},{dx, dy}, {-dx,dy}, },
segments = {{0,1,2,3,0}, },
colors = 0xffffffff
circle(),
vertexes = {{0,0}, {15, 15},{15 *2,0},{15, -15},  },
segments = {{0,1,2,3,0}, },
colors = 0xffffffff
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function AddParticle(mesh, angle)
local x0,y0 = math.sincos(angle)
local x1,y1 = math.sincos(angle + 0.5)
local x2,y2 = math.sincos(angle - 0.5)
vertexes = {{0, 0}, {x1 * 20, y1 * 20}, {x0 * 26, y0 * 26}, {x2 * 20, y2 * 20}}
local c = 0xffffffff
colors = {c, c, c, c}
mh.add_line_to_mesh(mesh, vertexes, colors, true)
vertexes = {{0,0 }, {x0 * 15, y0 * 15, 5}}
colors = {c, c}
mh.add_line_to_mesh(mesh, vertexes, colors, false)
end
meshes = {
mh.new_mesh(),
mh.new_mesh()
for i=0, 4 do
AddParticle(meshes[1], i * 2 * 3.1415 / 5)
end
AddParticle(meshes[2], 0)radius = 10
function mesh_with_color(color)
return {
vertexes = {{radius, radius, radius},
{radius, -radius, -radius},
{-radius, radius, -radius},
{-radius, -radius, radius}},
segments = {{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}},
colors = color
end
meshes = {
mesh_with_color(0xff4000ff),
mesh_with_color(0xff8000ff),
mesh_with_color(0xffa000ff),
meshes = {
vertexes={{18,15},{10,30},{25,-13},{38,0},{-18,15},{-10,30},{-25,-13},{-38,0}},
segments={{7,4,5,1,0,3,2,6,7},{4,0},{7,3}},
meshes = {
vertexes={{-6,0},{0,-6},{6,0},{0,6}},
segments={{0,1,2,3,0}},
colors=0xff0000ff
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function CreateMesh(color1, color2)
local big_radius = 25
local small_radius = 15
local smallest_radius = 5
local corners1 = 6
local corners2 = 6
local corners3 = 6
local mesh = mh.new_mesh()
mh.add_regular_polygon_to_mesh(mesh, {0,0,0},{0,0,1}, big_radius, corners1, color1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0,0,0},{0,0,1}, small_radius, corners2, color2, 0)
local z = 6
local r = 1
mh.add_segments_to_mesh(mesh, {{-r,0,-z}, {r,0,-z}}, {color1, color1})
mh.add_segments_to_mesh(mesh, {{-r,0,z}, {r,0,z}}, {color1, color1})
mh.add_segments_to_mesh(mesh, {{-r,0,0}, {r,0,0}}, {color1, color1})
return mesh
end
meshes = {
CreateMesh(0xaa10ffff, 0x2020ffff),
CreateMesh(0xaa10ffff, 0xffff00ff),
local a=0xaa10ffff
local b=0x2020ffff
meshes = {
vertexes={{13,0},{-7,-8},{-4,0},{-2,3},{-7,8},{6,0},{-2,-3},{-1,0}},
segments={{4,0,1,2,4},{7,3,5,6,7}},
colors={a,a,a,b,a,b,b,b}
local helper = {}
function helper.make_color(r, g, b, a)
local color = r * 256 + g
color = color * 256 + b
color = color * 256 + a
return color
end
function helper.make_color_with_alpha(color, new_alpha)
local alpha = color % 256
color = color - alpha + new_alpha
return color
end
function helper.make_color_with_hsv(h, s, v, alpha)
if s == 0 then
return helper.make_color(255 * v, 255 * v, 255 * v, alpha)
end
h = h % 360
h = h / 60
local sector = math.floor(h)
local sector_offset = h - sector
local p = v * (1 - s)
local q = v * (1 - s * sector_offset)
local t = v * (1 - s * (1 - sector_offset))
v = math.floor(v * 255)
t = math.floor(t * 255)
p = math.floor(p * 255)
q = math.floor(q * 255)
if sector == 0 then
return helper.make_color(v, t, p, alpha)
elseif sector == 1 then
return helper.make_color(q, v, p, alpha)
elseif sector == 2 then
return helper.make_color(p, v, t, alpha)
elseif sector == 3 then
return helper.make_color(p, q, v, alpha)
elseif sector == 4 then
return helper.make_color(t, p, v, alpha)
elseif sector == 5 then
return helper.make_color(v, p, q, alpha)
end
return 0
end
function helper.color_to_string(color)
local s = string.format("%x", color)
while string.len(s) < 8 do
s = "0" .. s
end
return "#" .. s
end
function helper.interpolate(color1, color2, percentage)
local r1 = (color1 >> 24) & 0xff
local g1 = (color1 >> 16) & 0xff
local b1 = (color1 >> 8) & 0xff
local a1 = (color1) & 0xff
local r2 = (color2 >> 24) & 0xff
local g2 = (color2 >> 16) & 0xff
local b2 = (color2 >> 8) & 0xff
local a2 = (color2) & 0xff
local r3 = r1 + (r2 - r1) * percentage
local g3 = g1 + (g2 - g1) * percentage
local b3 = b1 + (b2 - b1) * percentage
local a3 = a1 + (a2 - a1) * percentage
return helper.make_color(math.floor(r3), math.floor(g3), math.floor(b3), math.floor(a3))
end
return helper
local setmetatable = setmetatable
local tostring     = tostring
local assert       = assert
local unpack       = table.unpack
local remove       = table.remove
local sqrt         = math.sqrt
local max          = math.max
local class = function(...)
local klass = {}
klass.__index = klass
klass.__call = function(_,...) return klass:new(...) end
function klass:new(...)
local instance = setmetatable({}, klass)
klass.__init(instance, ...)
return instance
end
return setmetatable(klass,{__call = klass.__call})
end
local function quatCross(a, b, c)
local p = (a + b + c) * (a + b - c) * (a - b + c) * (-a + b + c)
return sqrt(p)
end
local function crossProduct(p1, p2, p3)
local x1, x2 = p2.x - p1.x, p3.x - p2.x
local y1, y2 = p2.y - p1.y, p3.y - p2.y
return x1 * y2 - y1 * x2
end
local function isFlatAngle(p1, p2, p3)
return (crossProduct(p1, p2, p3) == 0)
end
local Edge = class()
Edge.__eq = function(a, b) return (a.p1 == b.p1 and a.p2 == b.p2) end
Edge.__tostring = function(e)
return (('Edge :\n  %s\n  %s'):format(tostring(e.p1), tostring(e.p2)))
end
function Edge:__init(p1, p2)
self.p1, self.p2 = p1, p2
end
function Edge:same(otherEdge)
return ((self.p1 == otherEdge.p1) and (self.p2 == otherEdge.p2))
or ((self.p1 == otherEdge.p2) and (self.p2 == otherEdge.p1))
end
function Edge:length()
return self.p1:dist(self.p2)
end
function Edge:getMidPoint()
local x = self.p1.x + (self.p2.x - self.p1.x) / 2
local y = self.p1.y + (self.p2.y - self.p1.y) / 2
return x, y
end
local Point = class()
Point.__eq = function(a,b)  return (a.x == b.x and a.y == b.y) end
Point.__tostring = function(p)
return ('Point (%s) x: %.2f y: %.2f'):format(p.id, p.x, p.y)
end
function Point:__init(x, y)
self.x, self.y, self.id = x or 0, y or 0, '?'
end
function Point:dist2(p)
local dx, dy = (self.x - p.x), (self.y - p.y)
return dx * dx + dy * dy
end
function Point:dist(p)
return sqrt(self:dist2(p))
end
function Point:isInCircle(cx, cy, r)
local dx = (cx - self.x)
local dy = (cy - self.y)
return ((dx * dx + dy * dy) <= (r * r))
end
local Triangle = class()
Triangle.__tostring = function(t)
return (('Triangle: \n  %s\n  %s\n  %s')
:format(tostring(t.p1), tostring(t.p2), tostring(t.p3)))
end
function Triangle:__init(p1, p2, p3)
assert(not isFlatAngle(p1, p2, p3), ("angle (p1, p2, p3) is flat:\n  %s\n  %s\n  %s")
:format(tostring(p1), tostring(p2), tostring(p3)))
self.p1, self.p2, self.p3 = p1, p2, p3
self.e1, self.e2, self.e3 = Edge(p1, p2), Edge(p2, p3), Edge(p3, p1)
end
function Triangle:isCW()
return (crossProduct(self.p1, self.p2, self.p3) < 0)
end
function Triangle:isCCW()
return (crossProduct(self.p1, self.p2, self.p3) > 0)
end
function Triangle:getSidesLength()
return self.e1:length(), self.e2:length(), self.e3:length()
end
function Triangle:getCenter()
local x = (self.p1.x + self.p2.x + self.p3.x) / 3
local y = (self.p1.y + self.p2.y + self.p3.y) / 3
return x, y
end
function Triangle:getCircumCircle()
local x, y = self:getCircumCenter()
local r = self:getCircumRadius()
return x, y, r
end
function Triangle:getCircumCenter()
local p1, p2, p3 = self.p1, self.p2, self.p3
local D =  ( p1.x * (p2.y - p3.y) +
p2.x * (p3.y - p1.y) +
p3.x * (p1.y - p2.y)) * 2
local x = (( p1.x * p1.x + p1.y * p1.y) * (p2.y - p3.y) +
( p2.x * p2.x + p2.y * p2.y) * (p3.y - p1.y) +
( p3.x * p3.x + p3.y * p3.y) * (p1.y - p2.y))
local y = (( p1.x * p1.x + p1.y * p1.y) * (p3.x - p2.x) +
( p2.x * p2.x + p2.y * p2.y) * (p1.x - p3.x) +
( p3.x * p3.x + p3.y * p3.y) * (p2.x - p1.x))
return (x / D), (y / D)
end
function Triangle:getCircumRadius()
local a, b, c = self:getSidesLength()
return ((a * b * c) / quatCross(a, b, c))
end
function Triangle:getArea()
local a, b, c = self:getSidesLength()
return (quatCross(a, b, c) / 4)
end
function Triangle:inCircumCircle(p)
return p:isInCircle(self:getCircumCircle())
end
local Delaunay = {
Point            = Point,
Edge             = Edge,
Triangle         = Triangle,
convexMultiplier = 1e3,
_VERSION = "0.1"
function Delaunay.triangulate(...)
local vertices = {...}
local nvertices = #vertices
assert(nvertices > 2, "Cannot triangulate, needs more than 3 vertices")
if nvertices == 3 then
return {Triangle(unpack(vertices))}
end
local trmax = nvertices * 4
local minX, minY = vertices[1].x, vertices[1].y
local maxX, maxY = minX, minY
for i = 1, #vertices do
local vertex = vertices[i]
vertex.id = i
if vertex.x < minX then minX = vertex.x end
if vertex.y < minY then minY = vertex.y end
if vertex.x > maxX then maxX = vertex.x end
if vertex.y > maxY then maxY = vertex.y end
end
local convex_mult = Delaunay.convexMultiplier
local dx, dy = (maxX - minX) * convex_mult, (maxY - minY) * convex_mult
local deltaMax = max(dx, dy)
local midx, midy = (minX + maxX) * 0.5, (minY + maxY) * 0.5
local p1 = Point(midx - 2 * deltaMax, midy - deltaMax)
local p2 = Point(midx, midy + 2 * deltaMax)
local p3 = Point(midx + 2 * deltaMax, midy - deltaMax)
p1.id, p2.id, p3.id = nvertices + 1, nvertices + 2, nvertices + 3
vertices[p1.id] = p1
vertices[p2.id] = p2
vertices[p3.id] = p3
local triangles = {}
triangles[#triangles + 1] = Triangle(vertices[nvertices + 1],
vertices[nvertices + 2],
vertices[nvertices + 3]
for i = 1, nvertices do
local edges = {}
local ntriangles = #triangles
for j = #triangles, 1, -1 do
local curTriangle = triangles[j]
if curTriangle:inCircumCircle(vertices[i]) then
edges[#edges + 1] = curTriangle.e1
edges[#edges + 1] = curTriangle.e2
edges[#edges + 1] = curTriangle.e3
remove(triangles, j)
end
end
for j = #edges - 1, 1, -1 do
for k = #edges, j + 1, -1 do
if edges[j] and edges[k] and edges[j]:same(edges[k]) then
remove(edges, j)
remove(edges, k-1)
end
end
end
for j = 1, #edges do
local n = #triangles
assert(n <= trmax, "Generated more than needed triangles")
triangles[n + 1] = Triangle(edges[j].p1, edges[j].p2, vertices[i])
end
end
for i = #triangles, 1, -1 do
local triangle = triangles[i]
if (triangle.p1.id > nvertices or
triangle.p2.id > nvertices or
triangle.p3.id > nvertices) then
remove(triangles, i)
end
end
for _ = 1,3 do remove(vertices) end
return triangles
end
return Delaunaylocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
local helper = {}
function helper.add_filled_circle_to_mesh(mesh, center, inner_radius, outer_radius, number_of_points, inner_color, outer_color)
local compute = function(i)
local color = inner_color
if i % 2 == 0 then
color = outer_color
end
local radius = inner_radius
if i % 2 == 0 then
radius = outer_radius
end
i = math.floor(i / 2.0)
local angle = (i - 1) * 2 * math.pi / number_of_points
return {center[1] + math.cos(angle) * radius, center[2] + math.sin(angle) * radius, center[3]}, color
end
mh.add_computed_segments_to_mesh(mesh, 2 + number_of_points * 2, compute, true)
end
return helperlocal helper = {}
function helper.random_point_on_sphere()
while true do
local x = math.random() * 2 - 1
local y = math.random() * 2 - 1
local z = math.random() * 2 - 1
local d_square = x*x + y*y + z*z
if d_square < 1 and d_square > 0.001 then
local inv_norm = 1 / math.sqrt(d_square)
return x * inv_norm, y * inv_norm, z * inv_norm
end
end
end
return helperlocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local helper = {}
function helper.get_icosahedron_vertexes(radius)
local x = 0.525731112119133606 * radius;
local z = 0.850650808352039932 * radius;
local n = 0;
local vertexes = {{-x,n,z}, {x,n,z}, {-x,n,-z}, {x,n,-z},
{n,z,x}, {n,z,-x}, {n,-z,x}, {n,-z,-x},
{z,x,n}, {-z,x, n}, {z,-x,n}, {-z,-x, n}}
return vertexes
end
function helper.get_icosahedron_triangles()
local triangles = {
return triangles
end
function helper.make_pointy_end_of_icosahedron_up(vertexes)
local angle = 1.01722197
local sin, cos = math.sin(angle), math.cos(angle)
local matrix = {{1, 0, 0}, {0, cos, -sin}, {0, sin, cos}}
return geometry.apply_matrix_transformation_to_vertexes(matrix, vertexes)
end
function helper.get_icosahedron_key_for_pair(a, b)
if a > b then
return a + (8192 * b)
else
return b + (8192 * a)
end
end
function helper.get_icosahedron_adjusted_middle(radius, i1, i2, vertexes, cache)
local key = helper.get_icosahedron_key_for_pair(i1, i2)
local v = cache[key]
if v ~= nil then
return v
end
i1 = i1 + 1
i2 = i2 + 1
local dx = vertexes[i1][1] + vertexes[i2][1]
local dy = vertexes[i1][2] + vertexes[i2][2]
local dz = vertexes[i1][3] + vertexes[i2][3]
local length = math.sqrt((dx * dx) + (dy * dy) + (dz * dz))
local factor = radius / length
dx = dx * factor
dy = dy * factor
dz = dz * factor
local index = #vertexes
table.insert(vertexes, {dx, dy, dz})
cache[key] = index
return index
end
function helper.icosahedron_subdivide(vertexes, triangles, radius)
local middles_cache = {}
local new_triangles = {}
for i=1, #triangles do
local p1 = triangles[i][1]
local p2 = triangles[i][2]
local p3 = triangles[i][3]
local p12 = helper.get_icosahedron_adjusted_middle(radius, p1, p2, vertexes, middles_cache)
local p23 = helper.get_icosahedron_adjusted_middle(radius, p2, p3, vertexes, middles_cache)
local p31 = helper.get_icosahedron_adjusted_middle(radius, p3, p1, vertexes, middles_cache)
table.insert(new_triangles, {p1, p12, p31})
table.insert(new_triangles, {p3, p23, p31})
table.insert(new_triangles, {p31, p12, p23})
table.insert(new_triangles, {p12, p23, p2})
end
return new_triangles
end
function helper.make_every_triangle_loop(triangles)
for i=1, #triangles do
table.insert(triangles[i], triangles[i][1])
end
end
function helper.transform_triangles_into_segments(triangles)
local segments = {}
local keys_of_segments_already_added = {}
for i=1, #triangles do
local i1 = triangles[i][1]
local i2 = triangles[i][2]
local i3 = triangles[i][3]
local key12 = helper.get_icosahedron_key_for_pair(i1, i2)
local key23 = helper.get_icosahedron_key_for_pair(i2, i3)
local key31 = helper.get_icosahedron_key_for_pair(i3, i1)
if keys_of_segments_already_added[key12] == nil then
keys_of_segments_already_added[key12] = true
table.insert(segments, {i1, i2})
end
if keys_of_segments_already_added[key23] == nil then
keys_of_segments_already_added[key23] = true
table.insert(segments, {i3, i2})
end
if keys_of_segments_already_added[key31] == nil then
keys_of_segments_already_added[key31] = true
table.insert(segments, {i1, i3})
end
end
return segments
end
function helper.get_star_icosahedron()
local radius = 400
local vertexes = helper.get_icosahedron_vertexes(radius)
local reference_triangles = helper.get_icosahedron_triangles()
local triangles = helper.icosahedron_subdivide(vertexes, reference_triangles, radius/2)
triangles = helper.icosahedron_subdivide(vertexes, triangles, radius/3)
triangles = helper.icosahedron_subdivide(vertexes, triangles, radius/4)
local mesh = mh.new_mesh()
mesh.vertexes = vertexes
mesh.segments = helper.transform_triangles_into_segments(triangles)
return mesh
end
return helperlocal helper = {}
function helper.new_mesh()
local mesh = {}
mesh.vertexes = {}
mesh.segments = {}
mesh.colors = {}
return mesh
end
function helper.add_line_to_mesh(mesh, vertexes, colors, close_loop)
local vertex_count = #mesh.vertexes
local color_count = #mesh.colors
local segment_count = #mesh.segments
local number_of_new_segments = #vertexes - 1
local segments = {}
if colors == nil then
for i = 1, #vertexes do
table.insert(mesh.vertexes, vertexes[i])
table.insert(mesh.colors, 0xffffffff)
end
else
if type(colors) == "table" then
for i = 1, #vertexes do
table.insert(mesh.vertexes, vertexes[i])
table.insert(mesh.colors, colors[i])
end
else
for i = 1, #vertexes do
table.insert(mesh.vertexes, vertexes[i])
table.insert(mesh.colors, colors)
end
end
end
table.insert(segments, vertex_count)
for i = 1, number_of_new_segments do
table.insert(segments, vertex_count + i)
end
if close_loop then
table.insert(segments, vertex_count)
end
table.insert(mesh.segments, segments)
end
function helper.add_segments_to_mesh(mesh, vertexes, colors)
local vertex_count = #mesh.vertexes
local new_vertex_count = #vertexes
if new_vertex_count % 2 ~= 0 then
pewpew.print("Error: array's size should be even.")
return
end
if type(colors) == "table" then
for i = 1, new_vertex_count do
table.insert(mesh.vertexes, vertexes[i])
table.insert(mesh.colors, colors[i])
end
else
local color = colors or 0xffffffff
for i = 1, new_vertex_count do
table.insert(mesh.vertexes, vertexes[i])
table.insert(mesh.colors, color)
end
end
for i = 0, new_vertex_count - 1, 2 do
table.insert(mesh.segments, {vertex_count + i, vertex_count + i + 1})
end
end
function helper.add_vertexes_to_mesh(mesh, vertexes, segments, color)
local initial_vertex_count = #mesh.vertexes
local new_vertex_count = #vertexes
if new_vertex_count < 1 then
return
end
for i = 1, new_vertex_count do
table.insert(mesh.vertexes, vertexes[i])
table.insert(mesh.colors, color)
end
for i = 1, #segments do
local temp_segment = segments[i]
local new_segment = {}
for j = 1, #(temp_segment) do
table.insert(new_segment, temp_segment[j] + initial_vertex_count)
end
table.insert(mesh.segments, new_segment)
end
end
function helper.add_computed_segments_to_mesh(mesh, number_of_points, compute_vertex_and_color, looping)
local vertex_count = #mesh.vertexes
local color_count = #mesh.colors
local segment_count = #mesh.segments
local vertex_index = vertex_count + 1
for i = 1, number_of_points do
local vertex, color = compute_vertex_and_color(i)
mesh.vertexes[vertex_index] = vertex
mesh.colors[vertex_index] = color
vertex_index = vertex_index + 1
end
local segments = {}
for i = 1, number_of_points do
table.insert(segments, vertex_count + i - 1)
end
if looping then
table.insert(segments, vertex_count)
end
table.insert(mesh.segments, segments)
end
function helper.add_horizontal_regular_polygon_to_mesh(mesh, center, radius, number_of_points, color, angle_offset)
helper.add_regular_polygon_to_mesh(mesh, center, {0,0,1}, radius, number_of_points, color, angle_offset)
end
function helper.add_vertical_regular_polygon_to_mesh(mesh, center, radius, number_of_points, color, vertical_rotation)
local sin,cos = math.sincos(vertical_rotation)
helper.add_regular_polygon_to_mesh(mesh, center, {cos,sin,0}, radius, number_of_points, color, 0)
end
function helper.get_normal(v)
if v[1] == 0 then
return {1,0,0}
elseif v[2] == 0 then
return {0,1,0}
elseif v[3] == 0 then
return {0,0,1}
else
return {-v[2], v[1], v[3]}
end
end
function helper.cross_product(a, b)
local v1 = a[2] * b[3] - a[3] * b[2];
local v2 = -(a[1] * b[3] - a[3] * b[1])
local v3 = a[1] * b[2] - a[2] * b[1]
return {v1, v2, v3}
end
function helper.mul(v, scalar)
return {v[1] * scalar, v[2] * scalar, v[3] * scalar}
end
function helper.add(v1, v2)
return {v1[1] + v2[1], v1[2] + v2[2], v1[3] + v2[3]}
end
function helper.add_regular_polygon_to_mesh(mesh, center, normal, radius, number_of_points, color, angle_offset)
local dir1 = helper.get_normal(normal)
local dir2 = helper.cross_product(dir1, normal)
dir1 = helper.mul(dir1, radius)
dir2 = helper.mul(dir2, radius)
local compute = function(i)
local angle = (i - 1) * 2 * math.pi / number_of_points
local sin_angle, cos_angle = math.sincos(angle + angle_offset)
local d1 = helper.mul(dir1, cos_angle)
local d2 = helper.mul(dir2, sin_angle)
local offset = helper.add(d1, d2)
return helper.add(center, offset), color
end
helper.add_computed_segments_to_mesh(mesh, number_of_points, compute, true)
end
function helper.add_horizontal_rectangle(mesh, center, width, height, color)
local x = center[1]
local y = center[2]
local z = center[3]
if z == nil then
z = 0
end
local half_w = width / 2
local half_h = height / 2
helper.add_line_to_mesh(mesh, {{x - half_w, y - half_h, z}, {x + half_w, y - half_h, z}, {x + half_w, y + half_h, z}, {x - half_w, y + half_h, z}}, {color, color, color, color}, true)
end
function helper.add_cube_to_mesh(mesh, center, side_length, color)
local half = side_length / 2
local x = center[1]
local y = center[2]
local z = center[3]
local a = {x - half, y - half, z - half}
local b = {x - half, y + half, z - half}
local c = {x + half, y + half, z - half}
local d = {x + half, y - half, z - half}
local e = {x - half, y - half, z + half}
local f = {x - half, y + half, z + half}
local g = {x + half, y + half, z + half}
local h = {x + half, y - half, z + half}
helper.add_line_to_mesh(mesh, {a, b, c, d}, {color, color, color, color}, true)
helper.add_line_to_mesh(mesh, {e, f, g, h}, {color, color, color, color}, true)
helper.add_line_to_mesh(mesh, {a, e}, {color, color})
helper.add_line_to_mesh(mesh, {b, f}, {color, color})
helper.add_line_to_mesh(mesh, {c, g}, {color, color})
helper.add_line_to_mesh(mesh, {d, h}, {color, color})
end
function helper.add_vertical_cylinder_to_mesh(mesh, bottom_center, height, radius, number_of_points, color)
local bottom_center = {bottom_center[1], bottom_center[2] , bottom_center[3]}
local top_center = {bottom_center[1], bottom_center[2] , bottom_center[3] + height}
local index_of_first_vertex = #mesh.vertexes
helper.add_horizontal_regular_polygon_to_mesh(mesh, bottom_center, radius, number_of_points, color, 0)
helper.add_horizontal_regular_polygon_to_mesh(mesh, top_center, radius, number_of_points, color, 0)
for i=1,number_of_points do
table.insert(mesh.segments, {index_of_first_vertex, index_of_first_vertex + number_of_points})
index_of_first_vertex = index_of_first_vertex + 1
end
end
function helper.mirror_mesh(mesh)
local vertex_count = #mesh.vertexes
for i=1,vertex_count do
table.insert(mesh.vertexes, {mesh.vertexes[i][1], -mesh.vertexes[i][2], mesh.vertexes[i][3]})
table.insert(mesh.colors, mesh.colors[i])
end
local segments_count = #mesh.segments
for i=1, segments_count do
local new_segment = {}
for j=1, #mesh.segments[i] do
table.insert(new_segment, mesh.segments[i][j] + vertex_count)
end
table.insert(mesh.segments, new_segment)
end
return mesh
end
function helper.append_mesh(m1, m2)
local original_number_of_vertexes = #m1.vertexes
for i=1,#m2.vertexes do
table.insert(m1.vertexes, m2.vertexes[i])
end
if type(m1.colors) == "table" then
for i=1,#m2.colors do
table.insert(m1.colors, m2.colors[i])
end
end
for i=1,#m2.segments do
for j=1,#m2.segments[i] do
m2.segments[i][j] = m2.segments[i][j] + original_number_of_vertexes
end
table.insert(m1.segments, m2.segments[i])
end
end
function helper.clone_mesh(orig)
local orig_type = type(orig)
local copy
if orig_type == 'table' then
copy = {}
for orig_key, orig_value in next, orig, nil do
copy[orig_key] = helper.clone_mesh(orig_value)
end
else
copy = orig
end
return copy
end
return helper
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local mesh_helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local mace_helpers = require("/static/graphics/weapon/mace_helpers.lua")
function CreateShieldInnerMesh()
local mesh = {}
local a = 3
local b = 10
local c = 0xffff00ff
mesh.vertexes = {
{b, -a, 0}, {b, a, 0}, {a, a, 0}, {a, b, 0}, {-a, b, 0}, {-a, a, 0}, {-b, a, 0}, {-b, -a, 0}, {-a, -a, 0}, {-a, -b, 0},
{a, -b, 0}, {a, -a, 0},
mesh.segments = {{0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 0}}
mesh.colors = c
return mesh
end
function CreateReinstantiationInnerMesh()
local m = CreateShieldInnerMesh()
m.colors = 0xffffffff
local m2 = CreateShieldInnerMesh()
local m3 = CreateShieldInnerMesh()
m2.vertexes = geometry.apply_matrix_transformation_to_vertexes({{0,0,0}, {0,1.2,0}, {1.2,0,0}}, m2.vertexes)
m3.vertexes = geometry.apply_matrix_transformation_to_vertexes({{1.2,0,0}, {0,0,0}, {0,1.2,0}}, m3.vertexes)
mesh_helpers.append_mesh(m, m2)
mesh_helpers.append_mesh(m, m3)
return m
end
function CreateDiskInnerMesh()
local mesh = mesh_helpers.new_mesh()
mesh_helpers.add_regular_polygon_to_mesh(mesh, {0,0,0}, {0,0,1}, 12, 6, 0x11aaffff, 0)
mesh_helpers.add_regular_polygon_to_mesh(mesh, {0,0,0}, {0,1,0}, 12, 6, 0x11aaffff, 0)
return mesh
end
function CreateHemisphereMesh()
local mesh = mesh_helpers.new_mesh()
local number_of_points = 10
local radius = 10
local compute_vertex = function(i)
local angle = (i - 1) * math.pi / number_of_points
return {math.cos(angle) * radius, math.sin(angle) * radius}, 0xffff00ff
end
mesh_helpers.add_computed_segments_to_mesh(mesh, number_of_points + 1, compute_vertex, false)
return mesh
end
function CreateShotgunMesh()
local mesh = mesh_helpers.new_mesh()
local color = 0xffff00ff
local vertexes = {}
local r1 = 10
local r2 = 12
for angle = -3,3 do
local sin,cos = math.sincos(angle * 0.3)
table.insert(vertexes, {sin * r1, cos * r1})
table.insert(vertexes, {sin * r2, cos * r2})
end
mesh_helpers.add_segments_to_mesh(mesh, vertexes, color)
return mesh
end
function CreateMaceMesh()
local mesh = mesh_helpers.new_mesh()
local number_of_teeth = 8
local vertex_count, compute = mace_helpers.getCircularBladeComputeFunction(8, number_of_teeth, 3, 0.3)
mesh_helpers.add_computed_segments_to_mesh(mesh, vertex_count, compute, true)
mesh.colors = nil
return mesh
end
meshes = {
CreateShieldInnerMesh(),
vertexes = {{-8, 0}, {8, 0}, {0, -8}, {0 ,8}, {0,0,-8}, {0,0,8}},
segments = {{0, 1}, {2,3}, {4,5}},
colors = 0x11ffeeff
CreateDiskInnerMesh(),
vertexes = {{8, 0}, {0, 6}, {-8, 0}, {0, -6}, {0, 0, 6}},
segments = {{0, 1, 2, 3, 0}, {0, 4, 2}},
colors = 0xff4040ff
CreateHemisphereMesh(),
vertexes = {{-10, -6}, {10, -6}, {-10, 6}, {10, 6}, {-10, 0}, {10, 0}},
segments = {{0, 1}, {2, 3}, {4, 5}},
colors = 0x9030ffff
vertexes = {{-1, -3}, {1, 0}, {-1, 3}},
segments = {{0, 1, 2}},
CreateReinstantiationInnerMesh(),
vertexes = {{-9,9},{6,16},{1,7},{7,7},{3,-1},{8,-1},{-3,-17},{0,-5},{-5,-5},{-1,2},{-7,2},{-2,16}},
segments = {{11,10,9,8,7,6,5,4,3,2,1,11}},
vertexes = {{-10/2,0},{-5/2,6/2,3/2},{15/2,0},{-5/2,-6/2,3/2},{-1/2,13/2},{14/2,8/2},{-1/2,18/2,4/2},{-13/2,8/2},{-1/2,-13/2},{14/2,-8/2},{-1/2,-18/2,4/2},{-13/2,-8/2}},
segments = {{0,1,2,3,0},{4,5,6,7,4},{8,9,10,11,8}},
vertexes = {{-7,-1,10},{15,-1,10},{15,1,10},{-7,1,10}, {-7,-5,10},{-7,5,10}},
segments = {{0,1,2,3,0},{4,5}},
vertexes = {{-15,-1,10},{15,-1,10},{15,1,10},{-15,1,10}, {0,-5,10},{0,5,10}},
segments = {{0,1,2,3,0},{4,5}},
vertexes = {{-7,-1,10},{12,-7-1,10},{12,7-1,10},  {-7,1,10},{12,-7+1,10},{12,7+1,10},   {-7,-5,10},{-7,5,10}},
segments = {{1,0,2},{4,3,5},{6,7}},
CreateShotgunMesh(),
CreateMaceMesh(),
meshes = {
vertexes={{16,-15},{16,15},{-9,15},{-20,0},{-9,-15},{8,-7},{-6,7},{8,7},{-6,-7}},
segments={{1,2,3,4,0,1},{5,6},{7,8}},
colors=0xff4040ff
meshes = {
vertexes={{5,-14},{-5,-14},{-5,-1},{-14,-1},{0,17},{14,-1},{5,-1}},
segments={{1,2,3,4,5,6,0,1}},
colors=0x40aaffff
local h = require("/static/graphics/helpers/mesh_helpers.lua")
local color = 0x20ff20ff
local color2 = 0x00ff0090
local side = 9
local height = 0.86602540378 * side
local radius = height / 1.73205080757
function add_triangle(mesh, center, angle)
local sides = 3
h.add_horizontal_regular_polygon_to_mesh(mesh, center, radius, sides, color, angle)
h.add_line_to_mesh(mesh, {{center[1]-0.8, center[2], 0}, {center[1]+0.8, center[2], 0}}, {color2, color2}, false)
end
m1 = h.new_mesh()
add_triangle(m1, {0,0,0}, 0)
m2 = {
vertexes = {{0, -side/2},{side * 0.8,0},{0, side/2},{-side* 0.8,0}},
segments = {{0, 1, 2, 3, 0}},
colors = {color, color, color, color}
h.add_line_to_mesh(m2, {{1, 0}, {3, 0}}, {color2, color2}, false)
h.add_line_to_mesh(m2, {{-1, 0}, {-3, 0}}, {color2, color2}, false)
function add_triangles(mesh, count)
local angle_delta = 6.28318530718 / count
local r = side / (2 * math.sin(angle_delta / 2))
for i=0,count-1 do
local angle = angle_delta * i
local sin,cos = math.sincos(angle)
add_triangle(mesh, {cos * r, sin * r, 0}, -angle)
end
end
local w = 8
local w2 = 3
local m3 = {
vertexes = {{w,0}, {w2,w2}, {0,w}, {-w2,w2}, {-w,0},{-w2,-w2},{0,-w},{w2,-w2},{1,0},{3,0},{-1,0},{-3,0},{0,1},{0,3},{0,-1},{0,-3}},
segments = {{0,1,2,3,4,5,6,7,0},{8,9},{10,11},{12,13},{14,15}},
colors = {color,color,color,color,color,color,color,color,  color2,color2,color2,color2,color2,color2,color2,color2,}
m4 = h.new_mesh()
add_triangles(m4, 4)
m5 = h.new_mesh()
add_triangles(m5, 5)
m6 = h.new_mesh()
add_triangles(m6, 6)
meshes = {
m1,
m2,
m3,
m4,
m5,
m6,
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local ch = require("/static/graphics/helpers/color_helpers.lua")
function GetPercentage(low, high, value)
return (value - low) / (high - low)
end
function LinearInterpolation(low, high, percentage)
return low + ((high - low) * percentage)
end
function GetData(x)
local z = -2000 / x
local alpha = 255
if x > 50 then
alpha = LinearInterpolation(255, 0, GetPercentage(50, 100, x))
end
if x < 20 then
alpha = LinearInterpolation(0, 255, GetPercentage(5, 20, x))
if alpha < 0 then
alpha = 0
end
end
color = ch.make_color_with_alpha(0xffffff00, alpha)
return -z, color
end
function TachyonBridge(percentage)
local mesh = mh.new_mesh()
local n = 4
for radius=1 + 20*percentage,100,20 do
local z, color = GetData(radius)
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0, 0, z}, radius * 0.5, n, color, 0)
end
local line = {}
local colors = {}
for j=1,n,1 do
table.insert(line, {})
end
for radius=5,100,5 do
local z, color = GetData(radius)
for j=1,n,1 do
local a = 6.28 * j / n
table.insert(line[j], {radius * math.cos(a)* 0.5, radius * math.sin(a)* 0.5, z})
end
table.insert(colors, color)
end
for j=1,n,1 do
end
return mesh
end
meshes = {}
for i=0, 20 do
table.insert(meshes, TachyonBridge(1 - i / 20))
end
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
local colors = {0xffffffff, 0xffffffff}
for i = 1,31 do
local m = mh.new_mesh()
for j = 1,100 do
local x,y = math.sincos(j * math.tau / 100)
local z = math.random(3, 100)
mh.add_line_to_mesh(m, {{x, y, 0}, {x, y, z}}, colors, false)
end
table.insert(meshes, m)
end
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
local colors = {0xffffffff, 0xffffffff}
for n = 1,31 do
local m = mh.new_mesh()
for i = 1,3 do
local a1 = i * math.tau / 6
local a2 = (i + 1) * math.tau / 6
local x1,y1 = math.sincos(a1)
local x2,y2 = math.sincos(a2)
local dx = (x2 - x1) / 20
local dy = (y2 - y1) / 20
for j = 1,20 do
local x = x1 + j * dx
local y = y1 + j * dy
local z = math.random(3, 100)
mh.add_line_to_mesh(m, {{x, y, 0}, {x, y, z}}, colors, false)
z = math.random(3, 100)
mh.add_line_to_mesh(m, {{-x, -y, 0}, {-x, -y, z}}, colors, false)
end
end
table.insert(meshes, m)
end
local a=0xffff00ff
local b=0xffaa00ff
local c=0xffffffff
local d=0xff0000ff
local e=0x00ff00ff
local f=0x00ff80ff
meshes = {
vertexes={{-10,0},{-5,6,3},{15,0},{-5,-6,3},{-1,13},{14,8},{-1,18,4},{-13,8},{-1,-13},{14,-8},{-1,-18,4},{-13,-8}},
segments={{0,1,2,3,0},{4,5,6,7,4},{8,9,10,11,8}},
colors={a,a,a,a,b,b,b,b,b,b,b,b}
vertexes={{-10,0},{-5,7,3},{14,0},{-5,-7,3},{-1,13},{14,8},{-1,18,4},{-13,8},{-1,-13},{14,-8},{-1,-18,4},{-13,-8},{-5,0},{-3,2},{2,0},{-3,-2}},
segments={{0,1,2,3,0},{4,5,6,7,4},{8,9,10,11,8},{12,13,14,15,12}},
colors={c,c,c,c,d,d,d,d,d,d,d,d,d,d,d,d}
vertexes={{-4,0},{-6,4,3},{-11,0},{-6,-4,3},{-13,8},{-1,18,4},{14,8},{-1,13},{-1,-13},{14,-8},{-1,-18,4},{-13,-8},{1,0},{-2,6,3},{15,0},{-2,-6,3}},
segments={{0,1,2,3,0},{8,9,10,11,8},{12,13,14,15,12},{7,6,5,4,7}},
colors={e,e,e,e,f,f,f,f,f,f,f,f,e,e,e,e}
vertexes={{-10,0},{-5,6,3},{15,0},{-5,-6,3},{-1,13},{14,8},{-1,18,4},{-13,8},{-1,-13},{14,-8},{-1,-18,4},{-13,-8}},
segments={{0,1,2,3,0},{4,5,6,7,4},{8,9,10,11,8}},
local a=0x00ccffff
local b=0x22aaddff
meshes = {
vertexes={{-10,0},{-5,6,3},{15,0},{-5,-6,3},{-1,13},{14,8},{-1,18,4},{-13,8},{-1,-13},{14,-8},{-1,-18,4},{-13,-8}},
segments={{0,1,2,3,0},{4,5,6,7,4},{8,9,10,11,8}},
colors={a,a,a,a,b,b,b,b,b,b,b,b}
meshes = {
vertexes={{-4,6},{-2,0},{-4,-5},{11,0},{-4,7},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9},{-4,9}},
segments={{0,1,2,3,0}},
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function createFloatingTrianglesMesh()
local m = mh.new_mesh()
local r = 45
local c = 0xffffffff
local colors = {0xffffff40,0xffffff20,0xffffff40}
local v = {{r, 0,0}, {r-10,0,0}, {r-1,8,0}}
for a = 1,10 do
local angle = math.tau / 10 * a
local v2 = geometry.rotate_vertexes_around_z(v, angle)
mh.add_line_to_mesh(m, v2, colors, true)
end
return m
end
function createArrowsMesh()
local m = mh.new_mesh()
local r = 45
local r2 = 10
local r3 = 30
local c = 0xffffffff
local c = {0xffffff40,0xffffff00,0xffffff40}
local v = {{r, -r2,0}, {r+r3,0,0}, {r,r2,0}}
local c2 = {0xffffff00,0xffffff40,0xffffff00}
local v2 = {{r+r3, -r2,0}, {r,0,0}, {r+r3,r2,0}}
for a = 1,10 do
local angle = math.tau / 10 * a
if a % 2 == 1 then
local v3 = geometry.rotate_vertexes_around_z(v, angle)
mh.add_line_to_mesh(m, v3, c, false)
else
local v3 = geometry.rotate_vertexes_around_z(v2, angle)
mh.add_line_to_mesh(m, v3, c2, false)
end
end
return m
end
function createHalfArrowMesh(t)
local m = mh.new_mesh()
local r = 35
local r2 = 10
local r3 = 20
local c = 0xffffffff
local c = {0xffffff40,0xffffff00,0xffffff40}
local v = {{r, -r2,0}, {r+r3,0,0}, {r,r2,0}}
local c2 = {0xffffff00,0xffffff40,0xffffff00}
local v2 = {{r+r3, -r2,0}, {r,0,0}, {r+r3,r2,0}}
for a = 1,5 do
local angle = math.tau / 5 * a
if t % 2 == 1 then
local v3 = geometry.rotate_vertexes_around_z(v, angle)
mh.add_line_to_mesh(m, v3, c, false)
else
local v3 = geometry.rotate_vertexes_around_z(v2, angle)
mh.add_line_to_mesh(m, v3, c2, false)
end
end
return m
end
meshes = { createHalfArrowMesh(0), createHalfArrowMesh(1), createArrowsMesh(), createFloatingTrianglesMesh() }
local sqrt3 = math.sqrt(3)
local a = 0x0080ffff
local b = 0xffffffff
meshes = {
vertexes = {
{8, 0}, {0, 4, -4 / sqrt3}, {-4, 0}, {0, -4, -4 / sqrt3},
{16, 0}, {0, 8, 8 / sqrt3}, {-8, 0}, {0, -8, 8 / sqrt3},
{12, 6}, {0, 16, 8 / sqrt3}, {-8, 4}, {0, 12, -4 / sqrt3},
{12, -6}, {0, -16, 8 / sqrt3}, {-8, -4}, {0, -12, -4 / sqrt3},
{-6, 10, -4 / sqrt3}, {-10, 12}, {-14, 8, 4 / sqrt3}, {-10, 4},
{-6, -10, -4 / sqrt3}, {-10, -12}, {-14, -8, 4 / sqrt3}, {-10, -4},
{-12, 0, 2 / sqrt3}, {-16, 4, 6 / sqrt3}, {-16, -4, 6 / sqrt3}
colors = {
a, a, a, a,
b, b, b, b,
a, a, a, a,
a, a, a, a,
b, b, b, b,
b, b, b, b,
a, a, a
segments = {
local a=0xff0000ff
local b=0xffffffff
local c=0xffff00ff
local d=0xff8000ff
local e=0x11ff11ff
local f=0x00ffffff
local g=0x0088ffff
meshes = {
vertexes={{-0.92,6.9,4.6},{-0.92,-6.9,4.6},{-7.82,0,4.6},{5.98,0,4.6},{-5.52,4.6,4.6},{15.87,-4.14},{3.68,-4.6,4.6},{-5.52,-4.6,4.6},{3.68,4.6,4.6},{-10.58,0},{-7.59,-17.71},{10.81,2.76,2.3},{6.9,5.52,2.3},{15.87,4.14},{-14.26,-4.83},{-7.59,17.71},{13.11,0},{-12.88,-7.59},{-14.49,-8.97},{6.9,-5.52,2.3},{-3.68,19.78},{-6.21,16.56},{-5.52,-10.81,2.3},{-9.2,6.21,2.3},{-5.52,10.81,2.3},{-9.2,-6.21,2.3},{-2.3,-11.96,2.3},{-2.3,11.96,2.3},{3.68,7.36,2.3},{3.68,-7.36,2.3},{-14.26,4.83},{-12.88,7.59},{-14.49,8.97},{10.81,-2.76,2.3},{-6.21,-16.56},{-3.68,-19.78}},
segments={{18,10,34,35,5,16,13,20,21,15,32,31,30,9,14,17,18},{8,7},{6,4},{3,2},{1,0},{24,23},{28,27},{25,22},{29,26},{19,33},{11,12}},
colors={a,a,a,a,a,b,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b}
vertexes={{15.87,-4.14},{-6.21,-1.15,4.6},{-4.83,-3.68,4.6},{10.81,2.76,4.6},{6.9,5.52,4.6},{-14.26,-4.83},{2.07,4.37,4.6},{-4.83,4.37,4.6},{-12.88,-7.59},{-14.49,-8.97},{-10.58,0},{-7.59,-17.71},{-6.21,1.61,4.6},{-1.38,5.75,4.6},{15.87,4.14},{-1.38,-5.06,4.6},{-7.59,17.71},{13.11,0},{3.45,1.61,4.6},{3.45,-1.15,4.6},{2.07,-3.68,4.6},{-3.68,19.78},{-6.21,16.56},{-5.52,-10.81,4.6},{-9.2,6.21,4.6},{-5.52,10.81,4.6},{-9.2,-6.21,4.6},{-2.3,-11.96,4.6},{-2.3,11.96,4.6},{3.68,7.36,4.6},{3.68,-7.36,4.6},{-14.26,4.83},{-12.88,7.59},{-14.49,8.97},{10.81,-2.76,4.6},{-6.21,-16.56},{-3.68,-19.78},{6.9,-5.52,4.6}},
segments={{13,7,12,1,2,15,20,19,18,6,13},{9,11,35,36,0,17,14,21,22,16,33,32,31,10,5,8,9},{25,24},{29,28},{26,23},{30,27},{37,34},{3,4}},
colors={a,c,c,a,a,c,d,c,c,c,c,c,c,c,a,c,c,a,d,d,d,d,d,d,c,d,c,d,d,a,a,c,c,c,a,d,d,a}
vertexes={{15.87,-4.14},{-1.38,0,4.6},{-4.83,-3.22,4.6},{10.81,2.76,4.6},{6.9,5.52,4.6},{-14.26,-4.83},{2.07,4.37,4.6},{-4.83,3.91,4.6},{-12.88,-7.59},{-14.49,-8.97},{-10.58,0},{-7.59,-17.71},{6.9,-5.52,4.6},{-1.38,5.75,4.6},{15.87,4.14},{-1.38,-5.06,4.6},{-7.59,17.71},{13.11,0},{3.45,1.61,4.6},{3.45,-1.15,4.6},{2.07,-3.68,4.6},{-3.68,19.78},{-6.21,16.56},{-5.52,-10.81,4.6},{-9.2,6.21,4.6},{-5.52,10.81,4.6},{-9.2,-6.21,4.6},{-2.3,-11.96,4.6},{-2.3,11.96,4.6},{3.68,7.36,4.6},{3.68,-7.36,4.6},{-14.26,4.83},{-12.88,7.59},{-14.49,8.97},{10.81,-2.76,4.6},{-6.21,-16.56},{-3.68,-19.78}},
segments={{13,7,1,2,15,20,19,18,6,13},{9,11,35,36,0,17,14,21,22,16,33,32,31,10,5,8,9},{25,24},{29,28},{26,23},{30,27},{12,34},{3,4}},
colors={e,f,e,e,e,g,e,e,g,g,g,f,e,e,e,e,f,e,e,e,e,f,f,f,g,f,g,g,g,e,e,g,g,g,e,f,f}
meshes = {
{vertexes = {{-0.04,3.68,-11.58},{0.25,3.68,-7.99},{0.18,3.56,-2.44},{0.01,-0.0,-1.26},{-0.18,-3.28,-2.47},{0.09,-3.36,-8.02},{0.11,-3.21,-11.64},{-0.0,0.0,8.79},{0.02,0.07,10.09},{0.14,5.19,-0.67},{0.04,4.74,4.36},{0.13,2.81,8.56},{-0.05,-2.93,8.49},{-0.15,-4.47,4.12},{0.0,-4.86,-0.4},{0.17,2.46,12.23},{-0.19,0.22,14.46},{-0.29,-2.19,12.0},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-0.04,-3.68,-11.58},{0.25,-3.68,-7.99},{0.18,-3.56,-2.44},{0.01,0.0,-1.26},{-0.18,3.28,-2.47},{0.09,3.36,-8.02},{0.11,3.21,-11.64},{-0.0,-0.0,8.79},{0.02,-0.07,10.09},{0.14,-5.19,-0.67},{0.04,-4.74,4.36},{0.13,-2.81,8.56},{-0.05,2.93,8.49},{-0.15,4.47,4.12},{0.0,4.86,-0.4},{0.17,-2.46,12.23},{-0.19,-0.22,14.46},{-0.29,2.19,12.0},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-0.27,3.73,-11.57},{0.18,3.7,-7.99},{0.16,3.56,-2.44},{0.01,-0.0,-1.26},{-0.16,-3.29,-2.47},{0.23,-3.38,-8.01},{0.21,-3.23,-11.64},{0.04,0.0,8.79},{0.07,0.07,10.09},{0.47,5.2,-0.66},{0.13,4.74,4.36},{0.18,2.81,8.56},{-0.01,-2.93,8.49},{-0.22,-4.48,4.13},{-0.1,-4.86,-0.4},{0.23,2.46,12.23},{-0.12,0.22,14.46},{-0.24,-2.19,12.0},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-0.27,-3.73,-11.57},{0.18,-3.7,-7.99},{0.16,-3.56,-2.44},{0.01,0.0,-1.26},{-0.16,3.29,-2.47},{0.23,3.38,-8.01},{0.21,3.23,-11.64},{0.04,-0.0,8.79},{0.07,-0.07,10.09},{0.47,-5.2,-0.66},{0.13,-4.74,4.36},{0.18,-2.81,8.56},{-0.01,2.93,8.49},{-0.22,4.48,4.13},{-0.1,4.86,-0.4},{0.23,-2.46,12.23},{-0.12,-0.22,14.46},{-0.24,2.19,12.0},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-0.91,3.84,-11.48},{-0.0,3.72,-7.99},{0.13,3.56,-2.44},{0.01,-0.0,-1.26},{-0.12,-3.29,-2.47},{0.6,-3.43,-7.98},{0.49,-3.27,-11.6},{0.17,0.0,8.79},{0.2,0.07,10.09},{1.36,5.19,-0.57},{0.37,4.74,4.36},{0.32,2.81,8.56},{0.09,-2.93,8.49},{-0.41,-4.49,4.15},{-0.39,-4.87,-0.38},{0.39,2.46,12.23},{0.07,0.22,14.46},{-0.07,-2.19,12.01},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-0.91,-3.84,-11.48},{-0.0,-3.72,-7.99},{0.13,-3.56,-2.44},{0.01,0.0,-1.26},{-0.12,3.29,-2.47},{0.6,3.43,-7.98},{0.49,3.27,-11.6},{0.17,-0.0,8.79},{0.2,-0.07,10.09},{1.36,-5.19,-0.57},{0.37,-4.74,4.36},{0.32,-2.81,8.56},{0.09,2.93,8.49},{-0.41,4.49,4.15},{-0.39,4.87,-0.38},{0.39,-2.46,12.23},{0.07,-0.22,14.46},{-0.07,2.19,12.01},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-1.84,3.98,-11.21},{-0.27,3.76,-7.98},{0.08,3.56,-2.44},{0.01,-0.0,-1.26},{-0.05,-3.29,-2.47},{1.14,-3.48,-7.9},{0.91,-3.3,-11.51},{0.35,0.0,8.79},{0.41,0.07,10.09},{2.67,5.18,-0.28},{0.73,4.74,4.36},{0.51,2.81,8.55},{0.25,-2.93,8.48},{-0.68,-4.5,4.22},{-0.82,-4.87,-0.3},{0.64,2.46,12.22},{0.35,0.22,14.46},{0.16,-2.19,12.01},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-1.84,-3.98,-11.21},{-0.27,-3.76,-7.98},{0.08,-3.56,-2.44},{0.01,0.0,-1.26},{-0.05,3.29,-2.47},{1.14,3.48,-7.9},{0.91,3.3,-11.51},{0.35,-0.0,8.79},{0.41,-0.07,10.09},{2.67,-5.18,-0.28},{0.73,-4.74,4.36},{0.51,-2.81,8.55},{0.25,2.93,8.48},{-0.68,4.5,4.22},{-0.82,4.87,-0.3},{0.64,-2.46,12.22},{0.35,-0.22,14.46},{0.16,2.19,12.01},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-2.92,4.11,-10.69},{-0.6,3.8,-7.95},{0.02,3.56,-2.44},{0.01,-0.0,-1.26},{0.03,-3.29,-2.47},{1.8,-3.52,-7.73},{1.39,-3.33,-11.33},{0.56,0.0,8.78},{0.65,0.07,10.08},{4.19,5.14,0.34},{1.17,4.73,4.37},{0.75,2.81,8.54},{0.44,-2.93,8.47},{-1.01,-4.51,4.36},{-1.33,-4.87,-0.16},{0.93,2.46,12.2},{0.69,0.22,14.45},{0.45,-2.19,12.0},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-2.92,-4.11,-10.69},{-0.6,-3.8,-7.95},{0.02,-3.56,-2.44},{0.01,0.0,-1.26},{0.03,3.29,-2.47},{1.8,3.52,-7.73},{1.39,3.33,-11.33},{0.56,-0.0,8.78},{0.65,-0.07,10.08},{4.19,-5.14,0.34},{1.17,-4.73,4.37},{0.75,-2.81,8.54},{0.44,2.93,8.47},{-1.01,4.51,4.36},{-1.33,4.87,-0.16},{0.93,-2.46,12.2},{0.69,-0.22,14.45},{0.45,2.19,12.0},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-3.95,4.18,-9.9},{-0.97,3.83,-7.91},{-0.05,3.56,-2.44},{0.01,-0.0,-1.26},{0.12,-3.29,-2.47},{2.5,-3.53,-7.48},{1.9,-3.33,-11.05},{0.8,0.0,8.76},{0.92,0.07,10.06},{5.65,5.07,1.31},{1.64,4.72,4.37},{1.0,2.81,8.52},{0.64,-2.93,8.46},{-1.34,-4.52,4.58},{-1.86,-4.87,0.08},{1.24,2.46,12.17},{1.06,0.22,14.43},{0.76,-2.19,11.98},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-3.95,-4.18,-9.9},{-0.97,-3.83,-7.91},{-0.05,-3.56,-2.44},{0.01,0.0,-1.26},{0.12,3.29,-2.47},{2.5,3.53,-7.48},{1.9,3.33,-11.05},{0.8,-0.0,8.76},{0.92,-0.07,10.06},{5.65,-5.07,1.31},{1.64,-4.72,4.37},{1.0,-2.81,8.52},{0.64,2.93,8.46},{-1.34,4.52,4.58},{-1.86,4.87,0.08},{1.24,-2.46,12.17},{1.06,-0.22,14.43},{0.76,2.19,11.98},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-4.76,4.18,-8.93},{-1.34,3.84,-7.85},{-0.13,3.56,-2.44},{0.01,-0.0,-1.26},{0.21,-3.28,-2.47},{3.17,-3.5,-7.17},{2.38,-3.3,-10.7},{1.04,0.0,8.74},{1.19,0.07,10.03},{6.8,4.98,2.52},{2.11,4.71,4.38},{1.26,2.81,8.5},{0.84,-2.93,8.44},{-1.64,-4.52,4.86},{-2.35,-4.85,0.39},{1.56,2.46,12.14},{1.43,0.22,14.4},{1.07,-2.19,11.96},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-4.76,-4.18,-8.93},{-1.34,-3.84,-7.85},{-0.13,-3.56,-2.44},{0.01,0.0,-1.26},{0.21,3.28,-2.47},{3.17,3.5,-7.17},{2.38,3.3,-10.7},{1.04,-0.0,8.74},{1.19,-0.07,10.03},{6.8,-4.98,2.52},{2.11,-4.71,4.38},{1.26,-2.81,8.5},{0.84,2.93,8.44},{-1.64,4.52,4.86},{-2.35,4.85,0.39},{1.56,-2.46,12.14},{1.43,-0.22,14.4},{1.07,2.19,11.96},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.27,4.11,-7.95},{-1.68,3.83,-7.78},{-0.21,3.56,-2.44},{0.01,-0.0,-1.26},{0.29,-3.28,-2.47},{3.75,-3.44,-6.82},{2.78,-3.25,-10.31},{1.25,0.0,8.72},{1.43,0.07,10.0},{7.55,4.9,3.74},{2.54,4.69,4.39},{1.49,2.81,8.47},{1.03,-2.93,8.42},{-1.87,-4.52,5.17},{-2.77,-4.83,0.73},{1.85,2.46,12.1},{1.77,0.22,14.36},{1.36,-2.19,11.94},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.27,-4.11,-7.95},{-1.68,-3.83,-7.78},{-0.21,-3.56,-2.44},{0.01,0.0,-1.26},{0.29,3.28,-2.47},{3.75,3.44,-6.82},{2.78,3.25,-10.31},{1.25,-0.0,8.72},{1.43,-0.07,10.0},{7.55,-4.9,3.74},{2.54,-4.69,4.39},{1.49,-2.81,8.47},{1.03,2.93,8.42},{-1.87,4.52,5.17},{-2.77,4.83,0.73},{1.85,-2.46,12.1},{1.77,-0.22,14.36},{1.36,2.19,11.94},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.52,4.02,-7.14},{-1.97,3.81,-7.72},{-0.28,3.55,-2.44},{0.01,-0.0,-1.26},{0.36,-3.27,-2.47},{4.19,-3.37,-6.5},{3.09,-3.2,-9.95},{1.43,0.0,8.69},{1.63,0.07,9.98},{7.93,4.85,4.74},{2.89,4.67,4.39},{1.69,2.8,8.44},{1.18,-2.92,8.4},{-2.03,-4.51,5.46},{-3.07,-4.81,1.04},{2.09,2.46,12.07},{2.05,0.22,14.33},{1.6,-2.19,11.91},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.52,-4.02,-7.14},{-1.97,-3.81,-7.72},{-0.28,-3.55,-2.44},{0.01,0.0,-1.26},{0.36,3.27,-2.47},{4.19,3.37,-6.5},{3.09,3.2,-9.95},{1.43,-0.0,8.69},{1.63,-0.07,9.98},{7.93,-4.85,4.74},{2.89,-4.67,4.39},{1.69,-2.8,8.44},{1.18,2.92,8.4},{-2.03,4.51,5.46},{-3.07,4.81,1.04},{2.09,-2.46,12.07},{2.05,-0.22,14.33},{1.6,2.19,11.91},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.61,3.92,-6.58},{-2.18,3.79,-7.67},{-0.34,3.55,-2.44},{0.01,-0.0,-1.26},{0.4,-3.27,-2.47},{4.46,-3.31,-6.26},{3.28,-3.16,-9.69},{1.55,0.0,8.67},{1.77,0.07,9.96},{8.08,4.81,5.39},{3.13,4.65,4.4},{1.82,2.8,8.42},{1.29,-2.92,8.38},{-2.12,-4.5,5.66},{-3.26,-4.8,1.27},{2.25,2.46,12.04},{2.23,0.22,14.3},{1.76,-2.19,11.89},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.61,-3.92,-6.58},{-2.18,-3.79,-7.67},{-0.34,-3.55,-2.44},{0.01,0.0,-1.26},{0.4,3.27,-2.47},{4.46,3.31,-6.26},{3.28,3.16,-9.69},{1.55,-0.0,8.67},{1.77,-0.07,9.96},{8.08,-4.81,5.39},{3.13,-4.65,4.4},{1.82,-2.8,8.42},{1.29,2.92,8.38},{-2.12,4.5,5.66},{-3.26,4.8,1.27},{2.25,-2.46,12.04},{2.23,-0.22,14.3},{1.76,2.19,11.89},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.65,3.84,-6.34},{-2.29,3.76,-7.65},{-0.39,3.54,-2.44},{0.01,-0.0,-1.26},{0.42,-3.26,-2.47},{4.56,-3.29,-6.17},{3.35,-3.14,-9.59},{1.6,0.0,8.67},{1.82,0.07,9.95},{8.11,4.8,5.62},{3.21,4.65,4.4},{1.86,2.8,8.41},{1.32,-2.92,8.37},{-2.14,-4.5,5.74},{-3.32,-4.79,1.36},{2.31,2.46,12.03},{2.3,0.22,14.29},{1.81,-2.19,11.88},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.65,-3.84,-6.34},{-2.29,-3.76,-7.65},{-0.39,-3.54,-2.44},{0.01,0.0,-1.26},{0.42,3.26,-2.47},{4.56,3.29,-6.17},{3.35,3.14,-9.59},{1.6,-0.0,8.67},{1.82,-0.07,9.95},{8.11,-4.8,5.62},{3.21,-4.65,4.4},{1.86,-2.8,8.41},{1.32,2.92,8.37},{-2.14,4.5,5.74},{-3.32,4.79,1.36},{2.31,-2.46,12.03},{2.3,-0.22,14.29},{1.81,2.19,11.88},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.61,3.77,-6.3},{-2.26,3.73,-7.63},{-0.43,3.54,-2.39},{0.01,-0.0,-1.21},{0.42,-3.26,-2.43},{4.51,-3.29,-6.18},{3.32,-3.14,-9.6},{1.6,0.0,8.71},{1.82,0.07,10.0},{8.08,4.81,5.54},{3.15,4.65,4.43},{1.86,2.8,8.46},{1.32,-2.92,8.42},{-2.12,-4.5,5.75},{-3.3,-4.79,1.37},{2.31,2.46,12.08},{2.3,0.22,14.34},{1.81,-2.19,11.93},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.61,-3.77,-6.3},{-2.26,-3.73,-7.63},{-0.43,-3.54,-2.39},{0.01,0.0,-1.21},{0.42,3.26,-2.43},{4.51,3.29,-6.18},{3.32,3.14,-9.6},{1.6,-0.0,8.71},{1.82,-0.07,10.0},{8.08,-4.81,5.54},{3.15,-4.65,4.43},{1.86,-2.8,8.46},{1.32,2.92,8.42},{-2.12,4.5,5.75},{-3.3,4.79,1.37},{2.31,-2.46,12.08},{2.3,-0.22,14.34},{1.81,2.19,11.93},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.48,3.71,-6.32},{-2.09,3.7,-7.57},{-0.47,3.53,-2.26},{0.01,-0.0,-1.08},{0.42,-3.26,-2.3},{4.38,-3.29,-6.19},{3.23,-3.13,-9.63},{1.6,0.0,8.84},{1.82,0.07,10.13},{7.97,4.84,5.33},{2.99,4.67,4.52},{1.85,2.8,8.59},{1.32,-2.92,8.55},{-2.04,-4.49,5.78},{-3.23,-4.79,1.4},{2.31,2.46,12.21},{2.3,0.22,14.47},{1.81,-2.19,12.06},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.48,-3.71,-6.32},{-2.09,-3.7,-7.57},{-0.47,-3.53,-2.26},{0.01,0.0,-1.08},{0.42,3.26,-2.3},{4.38,3.29,-6.19},{3.23,3.13,-9.63},{1.6,-0.0,8.84},{1.82,-0.07,10.13},{7.97,-4.84,5.33},{2.99,-4.67,4.52},{1.85,-2.8,8.59},{1.32,2.92,8.55},{-2.04,4.49,5.78},{-3.23,4.79,1.4},{2.31,-2.46,12.21},{2.3,-0.22,14.47},{1.81,2.19,12.06},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.24,3.67,-6.39},{-1.8,3.67,-7.47},{-0.49,3.53,-2.07},{0.01,-0.0,-0.89},{0.42,-3.26,-2.11},{4.16,-3.29,-6.22},{3.09,-3.11,-9.67},{1.6,0.0,9.03},{1.82,0.07,10.31},{7.78,4.89,4.99},{2.74,4.68,4.66},{1.83,2.8,8.78},{1.33,-2.92,8.74},{-1.92,-4.48,5.82},{-3.1,-4.78,1.44},{2.31,2.46,12.4},{2.3,0.22,14.66},{1.81,-2.19,12.25},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-5.24,-3.67,-6.39},{-1.8,-3.67,-7.47},{-0.49,-3.53,-2.07},{0.01,0.0,-0.89},{0.42,3.26,-2.11},{4.16,3.29,-6.22},{3.09,3.11,-9.67},{1.6,-0.0,9.03},{1.82,-0.07,10.31},{7.78,-4.89,4.99},{2.74,-4.68,4.66},{1.83,-2.8,8.78},{1.33,2.92,8.74},{-1.92,4.48,5.82},{-3.1,4.78,1.44},{2.31,-2.46,12.4},{2.3,-0.22,14.66},{1.81,2.19,12.25},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-4.89,3.63,-6.49},{-1.39,3.65,-7.32},{-0.51,3.53,-1.84},{0.01,-0.0,-0.66},{0.42,-3.26,-1.88},{3.86,-3.29,-6.23},{2.87,-3.1,-9.71},{1.6,0.0,9.26},{1.82,0.07,10.55},{7.47,4.95,4.58},{2.43,4.7,4.85},{1.81,2.81,9.01},{1.33,-2.92,8.97},{-1.75,-4.46,5.87},{-2.92,-4.78,1.49},{2.31,2.46,12.63},{2.3,0.22,14.89},{1.81,-2.19,12.48},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-4.89,-3.63,-6.49},{-1.39,-3.65,-7.32},{-0.51,-3.53,-1.84},{0.01,0.0,-0.66},{0.42,3.26,-1.88},{3.86,3.29,-6.23},{2.87,3.1,-9.71},{1.6,-0.0,9.26},{1.82,-0.07,10.55},{7.47,-4.95,4.58},{2.43,-4.7,4.85},{1.81,-2.81,9.01},{1.33,2.92,8.97},{-1.75,4.46,5.87},{-2.92,4.78,1.49},{2.31,-2.46,12.63},{2.3,-0.22,14.89},{1.81,2.19,12.48},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-4.44,3.61,-6.61},{-0.88,3.64,-7.13},{-0.52,3.52,-1.59},{0.01,-0.0,-0.41},{0.42,-3.26,-1.63},{3.5,-3.29,-6.25},{2.58,-3.08,-9.75},{1.6,0.0,9.51},{1.82,0.07,10.8},{7.04,5.02,4.11},{2.09,4.72,5.07},{1.78,2.81,9.26},{1.33,-2.92,9.22},{-1.54,-4.45,5.92},{-2.69,-4.77,1.54},{2.31,2.46,12.88},{2.3,0.22,15.14},{1.81,-2.19,12.73},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-4.44,-3.61,-6.61},{-0.88,-3.64,-7.13},{-0.52,-3.52,-1.59},{0.01,0.0,-0.41},{0.42,3.26,-1.63},{3.5,3.29,-6.25},{2.58,3.08,-9.75},{1.6,-0.0,9.51},{1.82,-0.07,10.8},{7.04,-5.02,4.11},{2.09,-4.72,5.07},{1.78,-2.81,9.26},{1.33,2.92,9.22},{-1.54,4.45,5.92},{-2.69,4.77,1.54},{2.31,-2.46,12.88},{2.3,-0.22,15.14},{1.81,2.19,12.73},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-3.89,3.59,-6.74},{-0.29,3.63,-6.89},{-0.53,3.52,-1.34},{0.01,-0.0,-0.16},{0.42,-3.26,-1.38},{3.09,-3.29,-6.24},{2.23,-3.07,-9.76},{1.6,0.0,9.76},{1.82,0.07,11.05},{6.5,5.09,3.64},{1.74,4.73,5.31},{1.75,2.81,9.51},{1.34,-2.92,9.47},{-1.3,-4.43,5.97},{-2.4,-4.77,1.58},{2.31,2.46,13.13},{2.3,0.22,15.39},{1.81,-2.19,12.98},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-3.89,-3.59,-6.74},{-0.29,-3.63,-6.89},{-0.53,-3.52,-1.34},{0.01,0.0,-0.16},{0.42,3.26,-1.38},{3.09,3.29,-6.24},{2.23,3.07,-9.76},{1.6,-0.0,9.76},{1.82,-0.07,11.05},{6.5,-5.09,3.64},{1.74,-4.73,5.31},{1.75,-2.81,9.51},{1.34,2.92,9.47},{-1.3,4.43,5.97},{-2.4,4.77,1.58},{2.31,-2.46,13.13},{2.3,-0.22,15.39},{1.81,2.19,12.98},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-3.25,3.58,-6.85},{0.34,3.63,-6.59},{-0.54,3.52,-1.11},{0.01,-0.0,0.07},{0.42,-3.26,-1.15},{2.65,-3.29,-6.23},{1.8,-3.07,-9.75},{1.6,0.0,10.0},{1.82,0.07,11.28},{5.86,5.15,3.19},{1.42,4.74,5.56},{1.72,2.81,9.74},{1.35,-2.92,9.7},{-1.03,-4.42,6.02},{-2.05,-4.77,1.6},{2.31,2.46,13.36},{2.3,0.22,15.62},{1.81,-2.19,13.21},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-3.25,-3.58,-6.85},{0.34,-3.63,-6.59},{-0.54,-3.52,-1.11},{0.01,0.0,0.07},{0.42,3.26,-1.15},{2.65,3.29,-6.23},{1.8,3.07,-9.75},{1.6,-0.0,10.0},{1.82,-0.07,11.28},{5.86,-5.15,3.19},{1.42,-4.74,5.56},{1.72,-2.81,9.74},{1.35,2.92,9.7},{-1.03,4.42,6.02},{-2.05,4.77,1.6},{2.31,-2.46,13.36},{2.3,-0.22,15.62},{1.81,2.19,13.21},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-2.55,3.58,-6.94},{0.99,3.63,-6.26},{-0.54,3.52,-0.92},{0.01,-0.0,0.26},{0.42,-3.26,-0.96},{2.19,-3.29,-6.22},{1.32,-3.08,-9.73},{1.6,0.0,10.18},{1.82,0.07,11.47},{5.19,5.19,2.78},{1.14,4.74,5.77},{1.69,2.81,9.93},{1.36,-2.93,9.89},{-0.76,-4.41,6.05},{-1.66,-4.77,1.61},{2.31,2.46,13.55},{2.3,0.22,15.81},{1.81,-2.19,13.4},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-2.55,-3.58,-6.94},{0.99,-3.63,-6.26},{-0.54,-3.52,-0.92},{0.01,0.0,0.26},{0.42,3.26,-0.96},{2.19,3.29,-6.22},{1.32,3.08,-9.73},{1.6,-0.0,10.18},{1.82,-0.07,11.47},{5.19,-5.19,2.78},{1.14,-4.74,5.77},{1.69,-2.81,9.93},{1.36,2.93,9.89},{-0.76,4.41,6.05},{-1.66,4.77,1.61},{2.31,-2.46,13.55},{2.3,-0.22,15.81},{1.81,2.19,13.4},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-1.82,3.59,-7.01},{1.62,3.64,-5.91},{-0.54,3.52,-0.79},{0.01,-0.0,0.39},{0.42,-3.26,-0.83},{1.75,-3.29,-6.22},{0.8,-3.11,-9.71},{1.6,0.0,10.31},{1.82,0.07,11.6},{4.54,5.22,2.41},{0.94,4.73,5.92},{1.66,2.81,10.06},{1.37,-2.93,10.02},{-0.48,-4.41,6.04},{-1.22,-4.77,1.57},{2.31,2.46,13.68},{2.3,0.22,15.94},{1.81,-2.19,13.53},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-1.82,-3.59,-7.01},{1.62,-3.64,-5.91},{-0.54,-3.52,-0.79},{0.01,0.0,0.39},{0.42,3.26,-0.83},{1.75,3.29,-6.22},{0.8,3.11,-9.71},{1.6,-0.0,10.31},{1.82,-0.07,11.6},{4.54,-5.22,2.41},{0.94,-4.73,5.92},{1.66,-2.81,10.06},{1.37,2.93,10.02},{-0.48,4.41,6.04},{-1.22,4.77,1.57},{2.31,-2.46,13.68},{2.3,-0.22,15.94},{1.81,2.19,13.53},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-1.08,3.6,-7.07},{2.2,3.66,-5.57},{-0.54,3.52,-0.75},{0.01,-0.0,0.43},{0.42,-3.26,-0.78},{1.35,-3.29,-6.26},{0.24,-3.14,-9.71},{1.6,0.0,10.36},{1.82,0.07,11.64},{3.99,5.24,2.06},{0.84,4.72,5.98},{1.63,2.81,10.11},{1.38,-2.93,10.07},{-0.22,-4.41,5.98},{-0.74,-4.77,1.48},{2.31,2.46,13.73},{2.3,0.22,15.99},{1.81,-2.19,13.58},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-1.08,-3.6,-7.07},{2.2,-3.66,-5.57},{-0.54,-3.52,-0.75},{0.01,0.0,0.43},{0.42,3.26,-0.78},{1.35,3.29,-6.26},{0.24,3.14,-9.71},{1.6,-0.0,10.36},{1.82,-0.07,11.64},{3.99,-5.24,2.06},{0.84,-4.72,5.98},{1.63,-2.81,10.11},{1.38,2.93,10.07},{-0.22,4.41,5.98},{-0.74,4.77,1.48},{2.31,-2.46,13.73},{2.3,-0.22,15.99},{1.81,2.19,13.58},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-0.36,3.62,-7.11},{2.73,3.67,-5.26},{-0.53,3.52,-0.77},{0.01,-0.0,0.41},{0.41,-3.26,-0.8},{0.99,-3.28,-6.33},{-0.29,-3.19,-9.72},{1.6,0.0,10.34},{1.82,0.07,11.62},{3.49,5.25,1.72},{0.79,4.71,5.96},{1.61,2.81,10.09},{1.41,-2.93,10.05},{0.01,-4.41,5.89},{-0.18,-4.78,1.36},{2.31,2.46,13.71},{2.3,0.22,15.97},{1.81,-2.19,13.55},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{-0.36,-3.62,-7.11},{2.73,-3.67,-5.26},{-0.53,-3.52,-0.77},{0.01,0.0,0.41},{0.41,3.26,-0.8},{0.99,3.28,-6.33},{-0.29,3.19,-9.72},{1.6,-0.0,10.34},{1.82,-0.07,11.62},{3.49,-5.25,1.72},{0.79,-4.71,5.96},{1.61,-2.81,10.09},{1.41,2.93,10.05},{0.01,4.41,5.89},{-0.18,4.78,1.36},{2.31,-2.46,13.71},{2.3,-0.22,15.97},{1.81,2.19,13.55},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{0.36,3.65,-7.11},{3.24,3.67,-4.93},{-0.49,3.53,-0.82},{0.01,-0.0,0.36},{0.4,-3.27,-0.86},{0.68,-3.28,-6.4},{-0.75,-3.23,-9.73},{1.6,0.0,10.28},{1.82,0.07,11.57},{2.95,5.25,1.38},{0.76,4.71,5.9},{1.59,2.81,10.03},{1.43,-2.93,9.99},{0.23,-4.42,5.77},{0.52,-4.79,1.25},{2.31,2.46,13.65},{2.3,0.22,15.91},{1.81,-2.19,13.5},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{0.36,-3.65,-7.11},{3.24,-3.67,-4.93},{-0.49,-3.53,-0.82},{0.01,0.0,0.36},{0.4,3.27,-0.86},{0.68,3.28,-6.4},{-0.75,3.23,-9.73},{1.6,-0.0,10.28},{1.82,-0.07,11.57},{2.95,-5.25,1.38},{0.76,-4.71,5.9},{1.59,-2.81,10.03},{1.43,2.93,9.99},{0.23,4.42,5.77},{0.52,4.79,1.25},{2.31,-2.46,13.65},{2.3,-0.22,15.91},{1.81,2.19,13.5},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{1.06,3.66,-7.07},{3.7,3.65,-4.6},{-0.44,3.53,-0.91},{0.01,-0.0,0.27},{0.38,-3.27,-0.94},{0.42,-3.28,-6.5},{-1.15,-3.27,-9.77},{1.6,0.0,10.2},{1.82,0.07,11.48},{2.4,5.23,1.08},{0.72,4.7,5.82},{1.57,2.81,9.95},{1.47,-2.93,9.91},{0.43,-4.43,5.65},{1.31,-4.81,1.21},{2.31,2.46,13.57},{2.3,0.22,15.83},{1.81,-2.19,13.42},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{1.06,-3.66,-7.07},{3.7,-3.65,-4.6},{-0.44,-3.53,-0.91},{0.01,0.0,0.27},{0.38,3.27,-0.94},{0.42,3.28,-6.5},{-1.15,3.27,-9.77},{1.6,-0.0,10.2},{1.82,-0.07,11.48},{2.4,-5.23,1.08},{0.72,-4.7,5.82},{1.57,-2.81,9.95},{1.47,2.93,9.91},{0.43,4.43,5.65},{1.31,4.81,1.21},{2.31,-2.46,13.57},{2.3,-0.22,15.83},{1.81,2.19,13.42},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{1.73,3.65,-6.99},{4.1,3.61,-4.28},{-0.38,3.54,-1.01},{0.01,-0.0,0.17},{0.35,-3.27,-1.04},{0.18,-3.27,-6.59},{-1.49,-3.29,-9.81},{1.6,0.0,10.1},{1.82,0.07,11.38},{1.85,5.21,0.83},{0.7,4.7,5.72},{1.55,2.81,9.85},{1.5,-2.93,9.81},{0.61,-4.44,5.52},{2.16,-4.81,1.26},{2.31,2.46,13.47},{2.3,0.22,15.73},{1.81,-2.19,13.31},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{1.73,-3.65,-6.99},{4.1,-3.61,-4.28},{-0.38,-3.54,-1.01},{0.01,0.0,0.17},{0.35,3.27,-1.04},{0.18,3.27,-6.59},{-1.49,3.29,-9.81},{1.6,-0.0,10.1},{1.82,-0.07,11.38},{1.85,-5.21,0.83},{0.7,-4.7,5.72},{1.55,-2.81,9.85},{1.5,2.93,9.81},{0.61,4.44,5.52},{2.16,4.81,1.26},{2.31,-2.46,13.47},{2.3,-0.22,15.73},{1.81,2.19,13.31},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{2.33,3.62,-6.89},{4.46,3.56,-3.97},{-0.3,3.55,-1.12},{0.01,-0.0,0.06},{0.32,-3.27,-1.15},{-0.03,-3.26,-6.69},{-1.79,-3.31,-9.86},{1.6,0.0,9.99},{1.82,0.07,11.27},{1.32,5.19,0.62},{0.67,4.69,5.61},{1.54,2.81,9.74},{1.54,-2.93,9.7},{0.78,-4.46,5.39},{3.01,-4.8,1.44},{2.31,2.46,13.36},{2.3,0.22,15.62},{1.81,-2.19,13.21},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{2.33,-3.62,-6.89},{4.46,-3.56,-3.97},{-0.3,-3.55,-1.12},{0.01,0.0,0.06},{0.32,3.27,-1.15},{-0.03,3.26,-6.69},{-1.79,3.31,-9.86},{1.6,-0.0,9.99},{1.82,-0.07,11.27},{1.32,-5.19,0.62},{0.67,-4.69,5.61},{1.54,-2.81,9.74},{1.54,2.93,9.7},{0.78,4.46,5.39},{3.01,4.8,1.44},{2.31,-2.46,13.36},{2.3,-0.22,15.62},{1.81,2.19,13.21},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{2.87,3.57,-6.77},{4.75,3.49,-3.69},{-0.23,3.56,-1.23},{0.01,-0.0,-0.05},{0.28,-3.28,-1.26},{-0.22,-3.25,-6.79},{-2.06,-3.32,-9.91},{1.6,0.0,9.88},{1.82,0.07,11.16},{0.85,5.16,0.47},{0.65,4.69,5.5},{1.52,2.81,9.63},{1.57,-2.93,9.59},{0.95,-4.47,5.26},{3.81,-4.78,1.74},{2.31,2.46,13.25},{2.3,0.22,15.51},{1.81,-2.19,13.1},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{2.87,-3.57,-6.77},{4.75,-3.49,-3.69},{-0.23,-3.56,-1.23},{0.01,0.0,-0.05},{0.28,3.28,-1.26},{-0.22,3.25,-6.79},{-2.06,3.32,-9.91},{1.6,-0.0,9.88},{1.82,-0.07,11.16},{0.85,-5.16,0.47},{0.65,-4.69,5.5},{1.52,-2.81,9.63},{1.57,2.93,9.59},{0.95,4.47,5.26},{3.81,4.78,1.74},{2.31,-2.46,13.25},{2.3,-0.22,15.51},{1.81,2.19,13.1},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{3.31,3.5,-6.65},{4.98,3.41,-3.45},{-0.15,3.56,-1.33},{0.01,-0.0,-0.15},{0.24,-3.28,-1.36},{-0.4,-3.24,-6.88},{-2.31,-3.32,-9.96},{1.6,0.0,9.78},{1.82,0.07,11.06},{0.46,5.13,0.37},{0.64,4.69,5.4},{1.52,2.81,9.53},{1.6,-2.94,9.49},{1.12,-4.47,5.14},{4.52,-4.74,2.14},{2.31,2.46,13.15},{2.3,0.22,15.41},{1.81,-2.19,12.99},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{3.31,-3.5,-6.65},{4.98,-3.41,-3.45},{-0.15,-3.56,-1.33},{0.01,0.0,-0.15},{0.24,3.28,-1.36},{-0.4,3.24,-6.88},{-2.31,3.32,-9.96},{1.6,-0.0,9.78},{1.82,-0.07,11.06},{0.46,-5.13,0.37},{0.64,-4.69,5.4},{1.52,-2.81,9.53},{1.6,2.94,9.49},{1.12,4.47,5.14},{4.52,4.74,2.14},{2.31,-2.46,13.15},{2.3,-0.22,15.41},{1.81,2.19,12.99},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{3.66,3.43,-6.54},{5.15,3.34,-3.27},{-0.07,3.56,-1.41},{0.01,-0.0,-0.23},{0.2,-3.28,-1.44},{-0.57,-3.23,-6.95},{-2.54,-3.31,-9.99},{1.6,0.0,9.7},{1.82,0.07,10.98},{0.15,5.11,0.3},{0.63,4.68,5.31},{1.51,2.81,9.44},{1.62,-2.93,9.4},{1.29,-4.48,5.05},{5.11,-4.7,2.59},{2.31,2.46,13.06},{2.3,0.22,15.32},{1.81,-2.19,12.91},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{3.66,-3.43,-6.54},{5.15,-3.34,-3.27},{-0.07,-3.56,-1.41},{0.01,0.0,-0.23},{0.2,3.28,-1.44},{-0.57,3.23,-6.95},{-2.54,3.31,-9.99},{1.6,-0.0,9.7},{1.82,-0.07,10.98},{0.15,-5.11,0.3},{0.63,-4.68,5.31},{1.51,-2.81,9.44},{1.62,2.93,9.4},{1.29,4.48,5.05},{5.11,4.7,2.59},{2.31,-2.46,13.06},{2.3,-0.22,15.32},{1.81,2.19,12.91},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{3.89,3.36,-6.47},{5.28,3.29,-3.15},{-0.01,3.56,-1.47},{0.01,-0.0,-0.29},{0.16,-3.29,-1.5},{-0.75,-3.22,-6.98},{-2.77,-3.29,-9.99},{1.6,0.0,9.64},{1.82,0.07,10.92},{-0.04,5.1,0.27},{0.62,4.68,5.26},{1.51,2.81,9.39},{1.64,-2.93,9.35},{1.47,-4.48,4.98},{5.58,-4.67,3.05},{2.31,2.46,13.01},{2.3,0.22,15.27},{1.81,-2.19,12.86},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{3.89,-3.36,-6.47},{5.28,-3.29,-3.15},{-0.01,-3.56,-1.47},{0.01,0.0,-0.29},{0.16,3.29,-1.5},{-0.75,3.22,-6.98},{-2.77,3.29,-9.99},{1.6,-0.0,9.64},{1.82,-0.07,10.92},{-0.04,-5.1,0.27},{0.62,-4.68,5.26},{1.51,-2.81,9.39},{1.64,2.93,9.35},{1.47,4.48,4.98},{5.58,4.67,3.05},{2.31,-2.46,13.01},{2.3,-0.22,15.27},{1.81,2.19,12.86},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{3.99,3.3,-6.45},{5.35,3.25,-3.11},{0.05,3.56,-1.49},{0.01,-0.0,-0.31},{0.12,-3.29,-1.52},{-0.93,-3.21,-6.98},{-3.01,-3.25,-9.95},{1.6,0.0,9.62},{1.82,0.07,10.9},{-0.11,5.09,0.25},{0.62,4.68,5.24},{1.5,2.81,9.37},{1.64,-2.93,9.33},{1.66,-4.48,4.96},{5.95,-4.65,3.48},{2.31,2.46,12.99},{2.3,0.22,15.25},{1.81,-2.19,12.83},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{3.99,-3.3,-6.45},{5.35,-3.25,-3.11},{0.05,-3.56,-1.49},{0.01,0.0,-0.31},{0.12,3.29,-1.52},{-0.93,3.21,-6.98},{-3.01,3.25,-9.95},{1.6,-0.0,9.62},{1.82,-0.07,10.9},{-0.11,-5.09,0.25},{0.62,-4.68,5.24},{1.5,-2.81,9.37},{1.64,2.93,9.33},{1.66,4.48,4.96},{5.95,4.65,3.48},{2.31,-2.46,12.99},{2.3,-0.22,15.25},{1.81,2.19,12.83},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.04,3.27,-6.46},{5.38,3.24,-3.11},{0.09,3.56,-1.47},{0.01,-0.0,-0.29},{0.08,-3.29,-1.51},{-1.13,-3.21,-6.93},{-3.24,-3.22,-9.87},{1.6,0.0,9.63},{1.82,0.07,10.92},{-0.16,5.09,0.28},{0.55,4.68,5.27},{1.51,2.81,9.38},{1.64,-2.93,9.34},{1.87,-4.47,4.98},{6.28,-4.64,3.9},{2.31,2.46,13.0},{2.31,0.22,15.26},{1.82,-2.19,12.85},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.04,-3.27,-6.46},{5.38,-3.24,-3.11},{0.09,-3.56,-1.47},{0.01,0.0,-0.29},{0.08,3.29,-1.51},{-1.13,3.21,-6.93},{-3.24,3.22,-9.87},{1.6,-0.0,9.63},{1.82,-0.07,10.92},{-0.16,-5.09,0.28},{0.55,-4.68,5.27},{1.51,-2.81,9.38},{1.64,2.93,9.34},{1.87,4.47,4.98},{6.28,4.64,3.9},{2.31,-2.46,13.0},{2.31,-0.22,15.26},{1.82,2.19,12.85},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.11,3.27,-6.49},{5.4,3.26,-3.12},{0.13,3.56,-1.43},{0.02,-0.0,-0.25},{0.05,-3.29,-1.47},{-1.33,-3.21,-6.85},{-3.47,-3.2,-9.77},{1.61,0.0,9.68},{1.83,0.07,10.96},{-0.32,5.09,0.37},{0.35,4.67,5.36},{1.53,2.81,9.42},{1.64,-2.93,9.38},{2.1,-4.46,5.03},{6.59,-4.65,4.36},{2.32,2.46,13.04},{2.32,0.22,15.3},{1.83,-2.19,12.89},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.11,-3.27,-6.49},{5.4,-3.26,-3.12},{0.13,-3.56,-1.43},{0.02,0.0,-0.25},{0.05,3.29,-1.47},{-1.33,3.21,-6.85},{-3.47,3.2,-9.77},{1.61,-0.0,9.68},{1.83,-0.07,10.96},{-0.32,-5.09,0.37},{0.35,-4.67,5.36},{1.53,-2.81,9.42},{1.64,2.93,9.38},{2.1,4.46,5.03},{6.59,4.65,4.36},{2.32,-2.46,13.04},{2.32,-0.22,15.3},{1.83,2.19,12.89},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.19,3.29,-6.53},{5.42,3.3,-3.14},{0.16,3.56,-1.37},{0.03,-0.0,-0.19},{0.02,-3.29,-1.41},{-1.55,-3.22,-6.74},{-3.7,-3.19,-9.66},{1.62,0.0,9.73},{1.84,0.07,11.02},{-0.53,5.09,0.53},{0.05,4.66,5.53},{1.57,2.81,9.48},{1.64,-2.93,9.44},{2.34,-4.45,5.12},{6.87,-4.66,4.82},{2.33,2.46,13.1},{2.33,0.22,15.36},{1.84,-2.19,12.95},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.19,-3.29,-6.53},{5.42,-3.3,-3.14},{0.16,-3.56,-1.37},{0.03,0.0,-0.19},{0.02,3.29,-1.41},{-1.55,3.22,-6.74},{-3.7,3.19,-9.66},{1.62,-0.0,9.73},{1.84,-0.07,11.02},{-0.53,-5.09,0.53},{0.05,-4.66,5.53},{1.57,-2.81,9.48},{1.64,2.93,9.44},{2.34,4.45,5.12},{6.87,4.66,4.82},{2.33,-2.46,13.1},{2.33,-0.22,15.36},{1.84,2.19,12.95},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.29,3.33,-6.59},{5.41,3.36,-3.16},{0.19,3.56,-1.3},{0.04,-0.0,-0.12},{-0.01,-3.29,-1.33},{-1.76,-3.23,-6.6},{-3.91,-3.2,-9.52},{1.63,0.0,9.81},{1.86,0.07,11.09},{-0.78,5.09,0.76},{-0.3,4.66,5.77},{1.61,2.81,9.55},{1.63,-2.93,9.51},{2.58,-4.45,5.24},{7.12,-4.69,5.29},{2.35,2.46,13.17},{2.34,0.22,15.43},{1.85,-2.19,13.02},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.29,-3.33,-6.59},{5.41,-3.36,-3.16},{0.19,-3.56,-1.3},{0.04,0.0,-0.12},{-0.01,3.29,-1.33},{-1.76,3.23,-6.6},{-3.91,3.2,-9.52},{1.63,-0.0,9.81},{1.86,-0.07,11.09},{-0.78,-5.09,0.76},{-0.3,-4.66,5.77},{1.61,-2.81,9.55},{1.63,2.93,9.51},{2.58,4.45,5.24},{7.12,4.69,5.29},{2.35,-2.46,13.17},{2.34,-0.22,15.43},{1.85,2.19,13.02},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.4,3.38,-6.66},{5.4,3.42,-3.19},{0.22,3.56,-1.22},{0.06,-0.0,-0.04},{-0.03,-3.29,-1.26},{-1.97,-3.26,-6.46},{-4.12,-3.22,-9.38},{1.65,0.0,9.88},{1.87,0.07,11.17},{-1.03,5.11,1.06},{-0.65,4.66,6.08},{1.65,2.81,9.63},{1.62,-2.93,9.59},{2.8,-4.45,5.38},{7.33,-4.72,5.74},{2.36,2.46,13.25},{2.36,0.22,15.51},{1.87,-2.19,13.1},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.4,-3.38,-6.66},{5.4,-3.42,-3.19},{0.22,-3.56,-1.22},{0.06,0.0,-0.04},{-0.03,3.29,-1.26},{-1.97,3.26,-6.46},{-4.12,3.22,-9.38},{1.65,-0.0,9.88},{1.87,-0.07,11.17},{-1.03,-5.11,1.06},{-0.65,-4.66,6.08},{1.65,-2.81,9.63},{1.62,2.93,9.59},{2.8,4.45,5.38},{7.33,4.72,5.74},{2.36,-2.46,13.25},{2.36,-0.22,15.51},{1.87,2.19,13.1},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.51,3.43,-6.73},{5.38,3.49,-3.23},{0.24,3.56,-1.14},{0.07,-0.0,0.04},{-0.04,-3.29,-1.18},{-2.18,-3.29,-6.31},{-4.33,-3.25,-9.22},{1.66,0.0,9.96},{1.89,0.07,11.24},{-1.25,5.13,1.42},{-0.98,4.68,6.44},{1.69,2.81,9.71},{1.62,-2.93,9.67},{3.01,-4.45,5.52},{7.5,-4.76,6.17},{2.38,2.46,13.33},{2.37,0.22,15.59},{1.88,-2.19,13.18},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.51,-3.43,-6.73},{5.38,-3.49,-3.23},{0.24,-3.56,-1.14},{0.07,0.0,0.04},{-0.04,3.29,-1.18},{-2.18,3.29,-6.31},{-4.33,3.25,-9.22},{1.66,-0.0,9.96},{1.89,-0.07,11.24},{-1.25,-5.13,1.42},{-0.98,-4.68,6.44},{1.69,-2.81,9.71},{1.62,2.93,9.67},{3.01,4.45,5.52},{7.5,4.76,6.17},{2.38,-2.46,13.33},{2.37,-0.22,15.59},{1.88,2.19,13.18},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.64,3.49,-6.8},{5.36,3.55,-3.27},{0.26,3.56,-1.07},{0.09,-0.0,0.11},{-0.05,-3.29,-1.11},{-2.37,-3.32,-6.16},{-4.53,-3.27,-9.07},{1.68,0.0,10.03},{1.9,0.07,11.32},{-1.42,5.15,1.78},{-1.25,4.69,6.8},{1.73,2.81,9.78},{1.61,-2.93,9.74},{3.18,-4.46,5.66},{7.63,-4.8,6.54},{2.39,2.46,13.4},{2.39,0.22,15.66},{1.9,-2.19,13.25},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.64,-3.49,-6.8},{5.36,-3.55,-3.27},{0.26,-3.56,-1.07},{0.09,0.0,0.11},{-0.05,3.29,-1.11},{-2.37,3.32,-6.16},{-4.53,3.27,-9.07},{1.68,-0.0,10.03},{1.9,-0.07,11.32},{-1.42,-5.15,1.78},{-1.25,-4.69,6.8},{1.73,-2.81,9.78},{1.61,2.93,9.74},{3.18,4.46,5.66},{7.63,4.8,6.54},{2.39,-2.46,13.4},{2.39,-0.22,15.66},{1.9,2.19,13.25},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.78,3.54,-6.87},{5.33,3.6,-3.31},{0.27,3.56,-1.01},{0.1,-0.0,0.17},{-0.06,-3.29,-1.05},{-2.55,-3.35,-6.01},{-4.73,-3.3,-8.91},{1.69,0.0,10.09},{1.91,0.07,11.38},{-1.54,5.17,2.1},{-1.45,4.71,7.13},{1.77,2.81,9.84},{1.61,-2.93,9.8},{3.32,-4.47,5.78},{7.72,-4.83,6.84},{2.41,2.46,13.46},{2.4,0.22,15.72},{1.91,-2.19,13.31},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.78,-3.54,-6.87},{5.33,-3.6,-3.31},{0.27,-3.56,-1.01},{0.1,0.0,0.17},{-0.06,3.29,-1.05},{-2.55,3.35,-6.01},{-4.73,3.3,-8.91},{1.69,-0.0,10.09},{1.91,-0.07,11.38},{-1.54,-5.17,2.1},{-1.45,-4.71,7.13},{1.77,-2.81,9.84},{1.61,2.93,9.8},{3.32,4.47,5.78},{7.72,4.83,6.84},{2.41,-2.46,13.46},{2.4,-0.22,15.72},{1.91,2.19,13.31},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.93,3.57,-6.95},{5.3,3.62,-3.36},{0.29,3.56,-0.97},{0.11,-0.0,0.21},{-0.07,-3.28,-1.01},{-2.71,-3.38,-5.89},{-4.93,-3.32,-8.75},{1.7,0.0,10.13},{1.92,0.07,11.42},{-1.6,5.19,2.32},{-1.57,4.73,7.35},{1.79,2.81,9.88},{1.6,-2.93,9.84},{3.4,-4.47,5.86},{7.78,-4.85,7.04},{2.41,2.46,13.5},{2.41,0.22,15.76},{1.92,-2.19,13.35},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{4.93,-3.57,-6.95},{5.3,-3.62,-3.36},{0.29,-3.56,-0.97},{0.11,0.0,0.21},{-0.07,3.28,-1.01},{-2.71,3.38,-5.89},{-4.93,3.32,-8.75},{1.7,-0.0,10.13},{1.92,-0.07,11.42},{-1.6,-5.19,2.32},{-1.57,-4.73,7.35},{1.79,-2.81,9.88},{1.6,2.93,9.84},{3.4,4.47,5.86},{7.78,4.85,7.04},{2.41,-2.46,13.5},{2.41,-0.22,15.76},{1.92,2.19,13.35},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.08,3.57,-7.01},{5.28,3.62,-3.41},{0.3,3.56,-0.96},{0.11,-0.0,0.22},{-0.07,-3.28,-0.99},{-2.84,-3.4,-5.8},{-5.14,-3.33,-8.61},{1.7,0.0,10.15},{1.92,0.07,11.43},{-1.63,5.19,2.41},{-1.61,4.74,7.44},{1.8,2.81,9.9},{1.6,-2.93,9.86},{3.43,-4.47,5.89},{7.79,-4.86,7.14},{2.42,2.46,13.51},{2.41,0.22,15.77},{1.92,-2.19,13.36},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.08,-3.57,-7.01},{5.28,-3.62,-3.41},{0.3,-3.56,-0.96},{0.11,0.0,0.22},{-0.07,3.28,-0.99},{-2.84,3.4,-5.8},{-5.14,3.33,-8.61},{1.7,-0.0,10.15},{1.92,-0.07,11.43},{-1.63,-5.19,2.41},{-1.61,-4.74,7.44},{1.8,-2.81,9.9},{1.6,2.93,9.86},{3.43,4.47,5.89},{7.79,4.86,7.14},{2.42,-2.46,13.51},{2.41,-0.22,15.77},{1.92,2.19,13.36},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.25,3.54,-7.08},{5.26,3.6,-3.47},{0.31,3.56,-0.97},{0.11,-0.0,0.21},{-0.07,-3.29,-1.0},{-2.96,-3.41,-5.74},{-5.34,-3.34,-8.48},{1.7,-0.0,10.14},{1.92,0.07,11.42},{-1.63,5.19,2.39},{-1.61,4.74,7.42},{1.79,2.81,9.88},{1.6,-2.93,9.85},{3.41,-4.47,5.87},{7.75,-4.86,7.14},{2.41,2.46,13.5},{2.41,0.22,15.76},{1.92,-2.19,13.35},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.25,-3.54,-7.08},{5.26,-3.6,-3.47},{0.31,-3.56,-0.97},{0.11,0.0,0.21},{-0.07,3.29,-1.0},{-2.96,3.41,-5.74},{-5.34,3.34,-8.48},{1.7,0.0,10.14},{1.92,-0.07,11.42},{-1.63,-5.19,2.39},{-1.61,-4.74,7.42},{1.79,-2.81,9.88},{1.6,2.93,9.85},{3.41,4.47,5.87},{7.75,4.86,7.14},{2.41,-2.46,13.5},{2.41,-0.22,15.76},{1.92,2.19,13.35},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.42,3.51,-7.14},{5.25,3.57,-3.54},{0.31,3.55,-1.0},{0.1,-0.0,0.18},{-0.08,-3.29,-1.03},{-3.07,-3.42,-5.71},{-5.55,-3.34,-8.35},{1.69,-0.0,10.11},{1.91,0.06,11.39},{-1.63,5.19,2.35},{-1.61,4.73,7.38},{1.79,2.81,9.85},{1.59,-2.94,9.81},{3.34,-4.48,5.81},{7.69,-4.86,7.08},{2.41,2.46,13.47},{2.4,0.22,15.73},{1.91,-2.2,13.32},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.42,-3.51,-7.14},{5.25,-3.57,-3.54},{0.31,-3.55,-1.0},{0.1,0.0,0.18},{-0.08,3.29,-1.03},{-3.07,3.42,-5.71},{-5.55,3.34,-8.35},{1.69,0.0,10.11},{1.91,-0.06,11.39},{-1.63,-5.19,2.35},{-1.61,-4.73,7.38},{1.79,-2.81,9.85},{1.59,2.94,9.81},{3.34,4.48,5.81},{7.69,4.86,7.08},{2.41,-2.46,13.47},{2.4,-0.22,15.73},{1.91,2.2,13.32},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.59,3.47,-7.19},{5.25,3.54,-3.6},{0.32,3.55,-1.05},{0.09,-0.01,0.13},{-0.09,-3.29,-1.09},{-3.17,-3.43,-5.71},{-5.77,-3.34,-8.23},{1.68,-0.01,10.06},{1.9,0.06,11.34},{-1.63,5.19,2.28},{-1.6,4.73,7.31},{1.78,2.81,9.8},{1.58,-2.94,9.76},{3.24,-4.48,5.72},{7.6,-4.87,6.96},{2.4,2.46,13.42},{2.39,0.21,15.68},{1.9,-2.2,13.27},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.59,-3.47,-7.19},{5.25,-3.54,-3.6},{0.32,-3.55,-1.05},{0.09,0.01,0.13},{-0.09,3.29,-1.09},{-3.17,3.43,-5.71},{-5.77,3.34,-8.23},{1.68,0.01,10.06},{1.9,-0.06,11.34},{-1.63,-5.19,2.28},{-1.6,-4.73,7.31},{1.78,-2.81,9.8},{1.58,2.94,9.76},{3.24,4.48,5.72},{7.6,4.87,6.96},{2.4,-2.46,13.42},{2.39,-0.21,15.68},{1.9,2.2,13.27},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.77,3.43,-7.25},{5.25,3.5,-3.69},{0.33,3.55,-1.12},{0.08,-0.01,0.06},{-0.1,-3.29,-1.15},{-3.25,-3.44,-5.72},{-5.99,-3.35,-8.1},{1.67,-0.01,9.99},{1.89,0.06,11.27},{-1.63,5.18,2.19},{-1.6,4.72,7.23},{1.77,2.8,9.73},{1.57,-2.94,9.7},{3.12,-4.48,5.61},{7.48,-4.87,6.81},{2.38,2.45,13.35},{2.38,0.21,15.61},{1.89,-2.2,13.2},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.77,-3.43,-7.25},{5.25,-3.5,-3.69},{0.33,-3.55,-1.12},{0.08,0.01,0.06},{-0.1,3.29,-1.15},{-3.25,3.44,-5.72},{-5.99,3.35,-8.1},{1.67,0.01,9.99},{1.89,-0.06,11.27},{-1.63,-5.18,2.19},{-1.6,-4.72,7.23},{1.77,-2.8,9.73},{1.57,2.94,9.7},{3.12,4.48,5.61},{7.48,4.87,6.81},{2.38,-2.45,13.35},{2.38,-0.21,15.61},{1.89,2.2,13.2},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.93,3.38,-7.32},{5.24,3.46,-3.78},{0.33,3.54,-1.2},{0.07,-0.01,-0.02},{-0.11,-3.3,-1.23},{-3.33,-3.44,-5.76},{-6.21,-3.35,-7.96},{1.66,-0.02,9.91},{1.88,0.05,11.19},{-1.64,5.18,2.09},{-1.6,4.72,7.12},{1.75,2.8,9.65},{1.56,-2.95,9.61},{2.98,-4.49,5.48},{7.36,-4.88,6.65},{2.37,2.45,13.27},{2.36,0.2,15.53},{1.88,-2.21,13.12},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.93,-3.38,-7.32},{5.24,-3.46,-3.78},{0.33,-3.54,-1.2},{0.07,0.01,-0.02},{-0.11,3.3,-1.23},{-3.33,3.44,-5.76},{-6.21,3.35,-7.96},{1.66,0.02,9.91},{1.88,-0.05,11.19},{-1.64,-5.18,2.09},{-1.6,-4.72,7.12},{1.75,-2.8,9.65},{1.56,2.95,9.61},{2.98,4.49,5.48},{7.36,4.88,6.65},{2.37,-2.45,13.27},{2.36,-0.2,15.53},{1.88,2.21,13.12},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.09,3.32,-7.4},{5.24,3.42,-3.89},{0.33,3.54,-1.29},{0.05,-0.02,-0.11},{-0.11,-3.3,-1.33},{-3.4,-3.44,-5.81},{-6.43,-3.35,-7.79},{1.64,-0.02,9.81},{1.87,0.05,11.09},{-1.64,5.17,1.97},{-1.59,4.72,7.01},{1.74,2.79,9.56},{1.54,-2.95,9.52},{2.84,-4.49,5.35},{7.23,-4.88,6.48},{2.36,2.44,13.18},{2.35,0.2,15.44},{1.86,-2.21,13.03},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.09,-3.32,-7.4},{5.24,-3.42,-3.89},{0.33,-3.54,-1.29},{0.05,0.02,-0.11},{-0.11,3.3,-1.33},{-3.4,3.44,-5.81},{-6.43,3.35,-7.79},{1.64,0.02,9.81},{1.87,-0.05,11.09},{-1.64,-5.17,1.97},{-1.59,-4.72,7.01},{1.74,-2.79,9.56},{1.54,2.95,9.52},{2.84,4.49,5.35},{7.23,4.88,6.48},{2.36,-2.44,13.18},{2.35,-0.2,15.44},{1.86,2.21,13.03},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.23,3.27,-7.49},{5.22,3.38,-4.03},{0.33,3.53,-1.4},{0.04,-0.02,-0.22},{-0.12,-3.31,-1.43},{-3.47,-3.44,-5.86},{-6.65,-3.35,-7.6},{1.63,-0.02,9.71},{1.85,0.04,10.99},{-1.64,5.17,1.85},{-1.59,4.71,6.88},{1.73,2.79,9.45},{1.53,-2.96,9.42},{2.72,-4.5,5.21},{7.11,-4.89,6.32},{2.35,2.44,13.07},{2.34,0.19,15.33},{1.85,-2.22,12.92},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.23,-3.27,-7.49},{5.22,-3.38,-4.03},{0.33,-3.53,-1.4},{0.04,0.02,-0.22},{-0.12,3.31,-1.43},{-3.47,3.44,-5.86},{-6.65,3.35,-7.6},{1.63,0.02,9.71},{1.85,-0.04,10.99},{-1.64,-5.17,1.85},{-1.59,-4.71,6.88},{1.73,-2.79,9.45},{1.53,2.96,9.42},{2.72,4.5,5.21},{7.11,4.89,6.32},{2.35,-2.44,13.07},{2.34,-0.19,15.33},{1.85,2.22,12.92},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.35,3.2,-7.6},{5.19,3.33,-4.18},{0.33,3.53,-1.51},{0.03,-0.03,-0.33},{-0.12,-3.31,-1.54},{-3.53,-3.43,-5.93},{-6.86,-3.34,-7.38},{1.62,-0.03,9.6},{1.84,0.04,10.88},{-1.65,5.17,1.72},{-1.59,4.71,6.75},{1.72,2.78,9.34},{1.52,-2.96,9.3},{2.61,-4.5,5.07},{7.0,-4.89,6.19},{2.34,2.43,12.96},{2.33,0.19,15.22},{1.84,-2.22,12.81},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.35,-3.2,-7.6},{5.19,-3.33,-4.18},{0.33,-3.53,-1.51},{0.03,0.03,-0.33},{-0.12,3.31,-1.54},{-3.53,3.43,-5.93},{-6.86,3.34,-7.38},{1.62,0.03,9.6},{1.84,-0.04,10.88},{-1.65,-5.17,1.72},{-1.59,-4.71,6.75},{1.72,-2.78,9.34},{1.52,2.96,9.3},{2.61,4.5,5.07},{7.0,4.89,6.19},{2.34,-2.43,12.96},{2.33,-0.19,15.22},{1.84,2.22,12.81},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.45,3.14,-7.73},{5.15,3.29,-4.37},{0.33,3.52,-1.63},{0.02,-0.03,-0.45},{-0.12,-3.32,-1.66},{-3.6,-3.41,-6.0},{-7.05,-3.32,-7.11},{1.61,-0.03,9.48},{1.84,0.04,10.76},{-1.65,5.16,1.59},{-1.59,4.71,6.62},{1.71,2.78,9.22},{1.52,-2.96,9.19},{2.54,-4.5,4.94},{6.92,-4.89,6.1},{2.33,2.43,12.84},{2.32,0.19,15.1},{1.83,-2.22,12.69},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.45,-3.14,-7.73},{5.15,-3.29,-4.37},{0.33,-3.52,-1.63},{0.02,0.03,-0.45},{-0.12,3.32,-1.66},{-3.6,3.41,-6.0},{-7.05,3.32,-7.11},{1.61,0.03,9.48},{1.84,-0.04,10.76},{-1.65,-5.16,1.59},{-1.59,-4.71,6.62},{1.71,-2.78,9.22},{1.52,2.96,9.19},{2.54,4.5,4.94},{6.92,4.89,6.1},{2.33,-2.43,12.84},{2.32,-0.19,15.1},{1.83,2.22,12.69},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.52,3.08,-7.9},{5.1,3.26,-4.59},{0.33,3.52,-1.75},{0.02,-0.03,-0.57},{-0.11,-3.32,-1.78},{-3.66,-3.39,-6.06},{-7.21,-3.29,-6.79},{1.61,-0.03,9.36},{1.83,0.04,10.64},{-1.65,5.16,1.47},{-1.59,4.7,6.5},{1.71,2.78,9.1},{1.51,-2.97,9.06},{2.51,-4.5,4.81},{6.87,-4.89,6.06},{2.33,2.43,12.72},{2.32,0.19,14.98},{1.83,-2.22,12.57},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.52,-3.08,-7.9},{5.1,-3.26,-4.59},{0.33,-3.52,-1.75},{0.02,0.03,-0.57},{-0.11,3.32,-1.78},{-3.66,3.39,-6.06},{-7.21,3.29,-6.79},{1.61,0.03,9.36},{1.83,-0.04,10.64},{-1.65,-5.16,1.47},{-1.59,-4.7,6.5},{1.71,-2.78,9.1},{1.51,2.97,9.06},{2.51,4.5,4.81},{6.87,4.89,6.06},{2.33,-2.43,12.72},{2.32,-0.19,14.98},{1.83,2.22,12.57},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.55,3.04,-8.1},{5.0,3.24,-4.84},{0.32,3.52,-1.87},{0.02,-0.04,-0.69},{-0.1,-3.32,-1.91},{-3.72,-3.36,-6.12},{-7.34,-3.26,-6.41},{1.61,-0.03,9.23},{1.83,0.04,10.51},{-1.76,5.16,1.4},{-1.63,4.7,6.43},{1.71,2.78,8.98},{1.51,-2.97,8.94},{2.53,-4.5,4.69},{6.84,-4.89,6.06},{2.33,2.43,12.6},{2.32,0.19,14.86},{1.83,-2.22,12.45},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.55,-3.04,-8.1},{5.0,-3.24,-4.84},{0.32,-3.52,-1.87},{0.02,0.04,-0.69},{-0.1,3.32,-1.91},{-3.72,3.36,-6.12},{-7.34,3.26,-6.41},{1.61,0.03,9.23},{1.83,-0.04,10.51},{-1.76,-5.16,1.4},{-1.63,-4.7,6.43},{1.71,-2.78,8.98},{1.51,2.97,8.94},{2.53,4.5,4.69},{6.84,4.89,6.06},{2.33,-2.43,12.6},{2.32,-0.19,14.86},{1.83,2.22,12.45},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.5,3.03,-8.33},{4.86,3.25,-5.13},{0.29,3.52,-2.0},{0.02,-0.04,-0.82},{-0.08,-3.32,-2.03},{-3.78,-3.34,-6.17},{-7.4,-3.23,-5.99},{1.61,-0.03,9.11},{1.83,0.04,10.39},{-2.07,5.16,1.43},{-1.73,4.7,6.45},{1.71,2.78,8.86},{1.51,-2.97,8.82},{2.56,-4.5,4.58},{6.83,-4.89,6.08},{2.33,2.43,12.48},{2.32,0.19,14.74},{1.83,-2.22,12.33},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.5,-3.03,-8.33},{4.86,-3.25,-5.13},{0.29,-3.52,-2.0},{0.02,0.04,-0.82},{-0.08,3.32,-2.03},{-3.78,3.34,-6.17},{-7.4,3.23,-5.99},{1.61,0.03,9.11},{1.83,-0.04,10.39},{-2.07,-5.16,1.43},{-1.73,-4.7,6.45},{1.71,-2.78,8.86},{1.51,2.97,8.82},{2.56,4.5,4.58},{6.83,4.89,6.08},{2.33,-2.43,12.48},{2.32,-0.19,14.74},{1.83,2.22,12.33},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.41,3.05,-8.59},{4.69,3.28,-5.43},{0.24,3.52,-2.11},{0.02,-0.04,-0.93},{-0.05,-3.32,-2.15},{-3.84,-3.31,-6.21},{-7.4,-3.2,-5.54},{1.61,-0.03,8.99},{1.83,0.04,10.27},{-2.51,5.16,1.56},{-1.88,4.7,6.56},{1.71,2.78,8.74},{1.51,-2.97,8.7},{2.61,-4.5,4.47},{6.83,-4.89,6.13},{2.33,2.43,12.36},{2.32,0.19,14.62},{1.83,-2.22,12.21},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.41,-3.05,-8.59},{4.69,-3.28,-5.43},{0.24,-3.52,-2.11},{0.02,0.04,-0.93},{-0.05,3.32,-2.15},{-3.84,3.31,-6.21},{-7.4,3.2,-5.54},{1.61,0.03,8.99},{1.83,-0.04,10.27},{-2.51,-5.16,1.56},{-1.88,-4.7,6.56},{1.71,-2.78,8.74},{1.51,2.97,8.7},{2.61,4.5,4.47},{6.83,4.89,6.13},{2.33,-2.43,12.36},{2.32,-0.19,14.62},{1.83,2.22,12.21},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.28,3.08,-8.85},{4.48,3.32,-5.73},{0.18,3.52,-2.23},{0.02,-0.04,-1.05},{-0.02,-3.32,-2.26},{-3.89,-3.28,-6.24},{-7.33,-3.17,-5.11},{1.61,-0.03,8.88},{1.83,0.04,10.16},{-3.02,5.16,1.8},{-2.04,4.7,6.73},{1.71,2.78,8.63},{1.51,-2.97,8.59},{2.68,-4.5,4.38},{6.83,-4.89,6.18},{2.33,2.43,12.25},{2.32,0.19,14.51},{1.83,-2.22,12.1},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.28,-3.08,-8.85},{4.48,-3.32,-5.73},{0.18,-3.52,-2.23},{0.02,0.04,-1.05},{-0.02,3.32,-2.26},{-3.89,3.28,-6.24},{-7.33,3.17,-5.11},{1.61,0.03,8.88},{1.83,-0.04,10.16},{-3.02,-5.16,1.8},{-2.04,-4.7,6.73},{1.71,-2.78,8.63},{1.51,2.97,8.59},{2.68,4.5,4.38},{6.83,4.89,6.18},{2.33,-2.43,12.25},{2.32,-0.19,14.51},{1.83,2.22,12.1},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.12,3.12,-9.1},{4.27,3.36,-6.02},{0.12,3.53,-2.33},{0.02,-0.04,-1.15},{0.02,-3.32,-2.36},{-3.93,-3.26,-6.27},{-7.2,-3.15,-4.7},{1.61,-0.03,8.78},{1.83,0.04,10.06},{-3.55,5.16,2.11},{-2.19,4.7,6.95},{1.71,2.78,8.52},{1.51,-2.97,8.49},{2.75,-4.5,4.3},{6.83,-4.89,6.25},{2.33,2.43,12.14},{2.32,0.19,14.4},{1.83,-2.22,11.99},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{6.12,-3.12,-9.1},{4.27,-3.36,-6.02},{0.12,-3.53,-2.33},{0.02,0.04,-1.15},{0.02,3.32,-2.36},{-3.93,3.26,-6.27},{-7.2,3.15,-4.7},{1.61,0.03,8.78},{1.83,-0.04,10.06},{-3.55,-5.16,2.11},{-2.19,-4.7,6.95},{1.71,-2.78,8.52},{1.51,2.97,8.49},{2.75,4.5,4.3},{6.83,4.89,6.25},{2.33,-2.43,12.14},{2.32,-0.19,14.4},{1.83,2.22,11.99},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.95,3.16,-9.33},{4.05,3.4,-6.27},{0.06,3.53,-2.42},{0.02,-0.04,-1.24},{0.05,-3.32,-2.45},{-3.97,-3.24,-6.29},{-7.03,-3.13,-4.34},{1.61,-0.03,8.69},{1.83,0.04,9.97},{-4.04,5.16,2.48},{-2.3,4.7,7.2},{1.71,2.78,8.44},{1.51,-2.97,8.4},{2.82,-4.5,4.23},{6.84,-4.89,6.31},{2.33,2.43,12.05},{2.32,0.19,14.32},{1.83,-2.22,11.9},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.95,-3.16,-9.33},{4.05,-3.4,-6.27},{0.06,-3.53,-2.42},{0.02,0.04,-1.24},{0.05,3.32,-2.45},{-3.97,3.24,-6.29},{-7.03,3.13,-4.34},{1.61,0.03,8.69},{1.83,-0.04,9.97},{-4.04,-5.16,2.48},{-2.3,-4.7,7.2},{1.71,-2.78,8.44},{1.51,2.97,8.4},{2.82,4.5,4.23},{6.84,4.89,6.31},{2.33,-2.43,12.05},{2.32,-0.19,14.32},{1.83,2.22,11.9},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.78,3.19,-9.53},{3.85,3.43,-6.49},{0.0,3.53,-2.49},{0.02,-0.03,-1.31},{0.08,-3.32,-2.53},{-4.0,-3.23,-6.3},{-6.84,-3.11,-4.06},{1.61,-0.03,8.61},{1.83,0.04,9.9},{-4.46,5.16,2.85},{-2.39,4.7,7.44},{1.71,2.78,8.36},{1.51,-2.97,8.32},{2.88,-4.5,4.17},{6.84,-4.89,6.37},{2.33,2.43,11.98},{2.32,0.19,14.24},{1.83,-2.22,11.83},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.78,-3.19,-9.53},{3.85,-3.43,-6.49},{0.0,-3.53,-2.49},{0.02,0.03,-1.31},{0.08,3.32,-2.53},{-4.0,3.23,-6.3},{-6.84,3.11,-4.06},{1.61,0.03,8.61},{1.83,-0.04,9.9},{-4.46,-5.16,2.85},{-2.39,-4.7,7.44},{1.71,-2.78,8.36},{1.51,2.97,8.32},{2.88,4.5,4.17},{6.84,4.89,6.37},{2.33,-2.43,11.98},{2.32,-0.19,14.24},{1.83,2.22,11.83},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.64,3.22,-9.68},{3.69,3.46,-6.66},{-0.04,3.53,-2.55},{0.02,-0.03,-1.37},{0.1,-3.32,-2.58},{-4.02,-3.21,-6.31},{-6.68,-3.1,-3.85},{1.61,-0.03,8.56},{1.83,0.04,9.84},{-4.77,5.16,3.19},{-2.44,4.7,7.65},{1.71,2.78,8.3},{1.51,-2.97,8.27},{2.93,-4.5,4.13},{6.84,-4.89,6.42},{2.33,2.43,11.92},{2.32,0.19,14.18},{1.83,-2.22,11.77},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.64,-3.22,-9.68},{3.69,-3.46,-6.66},{-0.04,-3.53,-2.55},{0.02,0.03,-1.37},{0.1,3.32,-2.58},{-4.02,3.21,-6.31},{-6.68,3.1,-3.85},{1.61,0.03,8.56},{1.83,-0.04,9.84},{-4.77,-5.16,3.19},{-2.44,-4.7,7.65},{1.71,-2.78,8.3},{1.51,2.97,8.27},{2.93,4.5,4.13},{6.84,4.89,6.42},{2.33,-2.43,11.92},{2.32,-0.19,14.18},{1.83,2.22,11.77},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.54,3.24,-9.78},{3.58,3.47,-6.76},{-0.07,3.53,-2.58},{0.02,-0.03,-1.4},{0.12,-3.32,-2.62},{-4.03,-3.2,-6.31},{-6.56,-3.09,-3.72},{1.61,-0.03,8.52},{1.83,0.04,9.8},{-4.97,5.16,3.43},{-2.46,4.7,7.79},{1.71,2.78,8.27},{1.51,-2.97,8.23},{2.97,-4.5,4.11},{6.84,-4.89,6.46},{2.33,2.43,11.89},{2.32,0.19,14.15},{1.83,-2.22,11.74},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
{vertexes = {{5.54,-3.24,-9.78},{3.58,-3.47,-6.76},{-0.07,-3.53,-2.58},{0.02,0.03,-1.4},{0.12,3.32,-2.62},{-4.03,3.2,-6.31},{-6.56,3.09,-3.72},{1.61,0.03,8.52},{1.83,-0.04,9.8},{-4.97,-5.16,3.43},{-2.46,-4.7,7.79},{1.71,-2.78,8.27},{1.51,2.97,8.23},{2.97,4.5,4.11},{6.84,4.89,6.46},{2.33,-2.43,11.89},{2.32,-0.19,14.15},{1.83,2.22,11.74},},segments = {{0,1,2,3,4,5,6,},{3,7,8,},{9,10,11,8,12,13,14,},{8,15,16,17,8,},}, },
local a=0xffffffff
local b=0xff2986ff
local c=0xffa2e7ff
local d=0x000000ff
local e=0x0080ffff
local f=0x00aaffff
local g=0x0050ffff
local h=0x60ffffff
local i=0x00ffffff
meshes = {
vertexes={{-8,7},{-4,3,3},{0,3,3},{2,7},{-4,-3,3},{-8,-7},{0,-3,3},{2,-7},{13,7},{6,11},{2,7},{-2,12},{-8,10},{-8,7},{-13,11},{-1,17},{2,14},{6,17},{17,6},{12,4,3},{-8,-7},{-13,-11},{2,-7},{-1,-17},{2,-14},{6,-17},{17,-6},{12,-4,3},{13,-7},{6,-11},{-8,-10},{-2,-12},{-1,-3,3},{-3,-3,3},{-5,-1,3},{-5,1,3},{-3,3,3},{-1,3,3},{5,0,3},{-6,0,3},{-10,-1,3}},
segments={{38,37,36,35,34,33,32,38},{31,22,29,28,27,26,25,24,23,21,20,30,31},{19,8,9,10,11,12,13,14,15,16,17,18,19},{7,6},{5,4},{3,2},{1,0},{39,40}},
colors={a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,c,c,c,c,c,c,c,d,d}
vertexes={{-8,7},{-4,3,3},{0,3,3},{2,7},{-4,-3,3},{-8,-7},{0,-3,3},{2,-7},{13,7},{6,11},{2,7},{-2,12},{-8,10},{-8,7},{-13,11},{-1,17},{2,14},{6,17},{17,6},{12,4,3},{-8,-7},{-13,-11},{2,-7},{-1,-17},{2,-14},{6,-17},{17,-6},{12,-4,3},{13,-7},{6,-11},{-8,-10},{-2,-12},{-1,-3,3},{-3,-3,3},{-5,-1,3},{-5,1,3},{-3,3,3},{-1,3,3},{5,0,3},{-6,0,3},{-10,-1,3}},
segments={{38,37,36,35,34,33,32,38},{31,22,29,28,27,26,25,24,23,21,20,30,31},{19,8,9,10,11,12,13,14,15,16,17,18,19},{7,6},{5,4},{3,2},{1,0},{39,40}},
colors={e,a,a,f,a,e,a,f,f,f,f,f,e,e,g,f,f,f,h,i,e,g,f,f,f,f,h,i,i,f,e,f,a,a,a,a,a,a,a,d,d}
local a=0xfa8c25ff
local b=0xf83a27ff
local c=0xffff00ff
local d=0xaa90ffff
local e=0xcc60ffff
local f=0x70aa80ff
meshes = {
vertexes={{-1,0},{-5,4},{-5,19,3},{0,16,3},{0,3},{5,0},{10,0},{3,5},{3,13,3},{15,0},{8,6},{8,10,3},{-9,0},{-12,-3},{-12,-11,3},{-8,-11,3},{-8,-3},{-8,3},{-8,11,3},{-5,-4},{-5,-19,3},{0,-16,3},{0,-3},{-12,11,3},{-12,3},{3,-5},{3,-13,3},{-5,0},{8,-6},{8,-10,3}},
segments={{27,16,15,14,13,12,24,23,18,17,27},{29,26,25,6,7,8,11,10,9,28,29},{22,5,4,3,2,1,0,19,20,21,22}},
colors={a,a,a,a,a,a,b,b,b,b,b,b,c,c,c,c,c,c,c,a,a,a,a,c,c,b,b,c,b,b}
vertexes={{-1,0},{-5,4},{-5,19,3},{0,16,3},{0,3},{5,0},{10,0},{3,5},{3,13,3},{15,0},{8,6},{8,10,3},{-9,0},{-12,-3},{-12,-11,3},{-8,-11,3},{-8,-3},{-8,3},{-8,11,3},{-5,-4},{-5,-19,3},{0,-16,3},{0,-3},{-12,11,3},{-12,3},{3,-5},{3,-13,3},{-5,0},{8,-6},{8,-10,3}},
segments={{27,16,15,14,13,12,24,23,18,17,27},{29,26,25,6,7,8,11,10,9,28,29},{22,5,4,3,2,1,0,19,20,21,22}},
colors={d,d,d,d,d,d,e,e,e,e,e,e,f,f,f,f,f,f,f,d,d,d,d,f,f,e,e,f,e,e}
local yellow = 0xFFCC00ff
local cyan = 0x43766Cff
local dark_green = 0x31511Eff
local white = 0xFFFFFFFF
local gray = 0xFFFFFF66
local bright_yellow = 0xFFFF77FF
local brown = 0xB19470ff
local green = 0x859F3Dff
local red = 0xff0000ff
local dark_red = 0x990000ff
local dark_blue = 0x2E5077ff
local cyan = 0x4DA1A9ff
local light_cyan = 0x79D7BEff
local candy_red = 0xFF8383ff
local candy_yellow = 0xFFF574ff
local candy_cyan = 0xA1D6CBff
local candy_purple = 0xA19AD3ff
meshes = {
vertexes = {{16,2},{16,-2},{-3,-6,3},{-10,-3},{-10,3},{-3,6,3},
segments = {{0,1,2,3,4,5,0},{6,7,8,9,6},{10,11,12,13,10},{14,15,16,14},{17,18,19,17}},
colors = {0xffff00ff,0xffff00ff,0xffff00ff,0xffff00ff,0xffff00ff,0xffff00ff,
0xffaa00ff,0xffaa00ff,0xffaa00ff,0xffaa00ff,
0xffaa00ff,0xffaa00ff,0xffaa00ff,0xffaa00ff,
0xffaa00ff,0xffaa00ff,0xffaa00ff,
0xffaa00ff,0xffaa00ff,0xffaa00ff},
vertexes = {{16,2},{16,-2},{-3,-6,3},{-10,-3},{-10,3},{-3,6,3},
segments = {{0,1,2,3,4,5,0},{6,7,8,9,6},{10,11,12,13,10},{14,15,16,14},{17,18,19,17}, {20, 21, 22, 23, 20}},
colors = {white,white,white,white,white,white,
dark_red,dark_red,dark_red,dark_red,
dark_red,dark_red,dark_red,dark_red,
red,red,red,
red,red,red,
red,red,red, red},
vertexes = {{16,2},{16,-2},{-3,-6,3},{-10,-3},{-10,3},{-3,6,3},
segments = {{0,1,2,3,4,5,0},{6,7,8,9,6},{10,11,12,13,10},{14,15,16,14},{17,18,19,17}, {20, 21, 22, 23, 20}},
colors = {white,white,white,white,white,white,
red,red,red,red,
red,red,red,red,
red,red,red,
red,red,red,
red,red,red, red},
vertexes = {{16,2},{16,-2},{-3,-6,3},{-10,-3},{-10,3},{-3,6,3},
segments = {{0,1,2,3,4,5,0},{6,7,8,9,6},{10,11,12,13,10},{14,15,16,14},{17,18,19,17}, {20, 21, 22, 23, 20}},
colors = {white,white,white,white,white,white,
cyan,cyan,cyan,cyan,
cyan,cyan,cyan,cyan,
dark_blue,dark_blue,dark_blue,
dark_blue,dark_blue,dark_blue,
light_cyan, light_cyan, light_cyan, light_cyan},
vertexes = {{16,2},{16,-2},{-3,-6,3},{-10,-3},{-10,3},{-3,6,3},
segments = {{0,1,2,3,4,5,0},{6,7,8,9,6},{10,11,12,13,10},{14,15,16,14},{17,18,19,17}, {20, 21, 22, 23, 20}},
colors = {white,white,white,white,white,white,
dark_blue,dark_blue,dark_blue,dark_blue,
dark_blue,dark_blue,dark_blue,dark_blue,
dark_blue,dark_blue,dark_blue,
dark_blue,dark_blue,dark_blue,
dark_blue, dark_blue, dark_blue, dark_blue},
vertexes = {{16,2},{16,-2},{-3,-6,3},{-10,-3},{-10,3},{-3,6,3},
segments = {{0,1,2,3,4,5,0},{6,7,8,9,6},{10,11,12,13,10},{14,15,16,14},{17,18,19,17}, {20, 21, 22, 23, 20}},
colors = {candy_red,candy_red,candy_red,candy_red,candy_red,candy_red,
candy_yellow,candy_yellow,candy_yellow,candy_yellow,
candy_yellow,candy_yellow,candy_yellow,candy_yellow,
candy_purple,candy_purple,candy_purple,
candy_purple,candy_purple,candy_purple,
candy_cyan, candy_cyan, candy_cyan, candy_cyan},
local a=0x00ff9cff
local b=0x00d800ff
local c=0x80ff00ff
local d=0xff2000ff
local e=0xff8000ff
local f=0xffbb00ff
meshes = {
vertexes={{6,-3,2},{6,3,2},{-15,-1},{-9,-1},{-11,-4},{-14,-4},{3,2},{5,4,2},{15,1},{15,0},{-1,0,4},{1,5,3},{-6,14},{-11,14,2},{-8,0,2},{-11,6,2},{-16,8},{-16,12},{-11,18},{-5,18},{3,8},{19,2},{19,0},{-5,0,2},{-3,-3,2},{-11,-14},{-15,1},{-9,1},{-11,4},{-14,4},{3,-2},{5,-4,2},{15,-1},{15,0},{-3,3,2},{1,-5,3},{-6,-14},{-11,-14,2},{-11,14},{-11,-6,2},{-16,-8},{-16,-12},{-11,-18},{-5,-18},{3,-8},{19,-2},{19,0}},
segments={{33,32,31,30,6,7,8,9},{38,34,23,24,25},{46,45,44,43,42,41,40,39,14,15,16,17,18,19,20,21,22},{40,37,36,35,10,11,12,13,16},{27,26,29,28},{3,2,5,4},{1,0}},
colors={a,a,b,b,b,b,a,a,a,c,c,c,c,c,c,c,c,c,c,c,c,c,c,b,b,b,b,b,b,b,a,a,a,c,b,c,c,c,b,c,c,c,c,c,c,c,c}
vertexes={{6,-3,2},{6,3,2},{-15,-1},{-9,-1},{-11,-4},{-14,-4},{3,2},{5,4,2},{15,1},{15,0},{-1,0,4},{1,5,3},{-6,14},{-11,14,2},{-8,0,2},{-11,6,2},{-16,8},{-16,12},{-11,18},{-5,18},{3,8},{19,2},{19,0},{-5,0,2},{-3,-3,2},{-11,-14},{-15,1},{-9,1},{-11,4},{-14,4},{3,-2},{5,-4,2},{15,-1},{15,0},{-3,3,2},{1,-5,3},{-6,-14},{-11,-14,2},{-11,14},{-11,-6,2},{-16,-8},{-16,-12},{-11,-18},{-5,-18},{3,-8},{19,-2},{19,0}},
segments={{33,32,31,30,6,7,8,9},{38,34,23,24,25},{46,45,44,43,42,41,40,39,14,15,16,17,18,19,20,21,22},{40,37,36,35,10,11,12,13,16},{27,26,29,28},{3,2,5,4},{1,0}},
colors={d,d,d,e,f,d,d,d,d,d,e,e,e,e,f,e,e,e,e,e,e,e,e,f,f,f,d,e,e,d,d,d,d,d,f,e,e,e,f,e,e,e,e,e,e,e,e}
function makeMesh(a, b)
local z = 5
return   {
vertexes = {{0,0},{-10,14},{-3,11.8}, {-1,11.2},{1,10.5}, {3,10},{5,9.2}, {7,8.8},{14,6.5},{1,0},{14,-6.5},{7,-8.8}, {3,-10},{5,-9.2}, {1,-10.5},{-1,-11.2}, {-3,-11.8},{-10,-14},
{-11,15},{-13,6,z},{-5,8},
{-11,-15},{-13,-6,z},{-5,-8}
colors = {
a,a,a,
b,b,
b,b,
a,a,a,a,a,
b,b,
b,b,
a,a,
b,b,b,
b,b,b},
segments = {{0,1,2},{3,4},{5,6},{7,8,9,10,11},{12,13},{14,15},{16,17,0}, {18,19,20},{21,22,23}}
end
local a = 0xffffffff
local b = 0x37bdffff
local a2 = 0xffffffff
local b2 = 0xff0000ff
meshes = {
makeMesh(a,b),
makeMesh(a2,b2)
local width = 32
local height = 32
local hwidth = width/2
local hheight = height/2
function symmetrize(mesh)
local index_start = #mesh.vertexes
for i = 1, #mesh.segments do
local segment = {}
for j = 1, #mesh.segments[i] do
table.insert(segment, mesh.segments[i][j]+index_start)
end
table.insert(mesh.segments, segment)
end
for i = 1, #mesh.vertexes do
local vertex = {mesh.vertexes[i][1], -mesh.vertexes[i][2]}
if #mesh.vertexes[i] == 3 then
vertex[3] = mesh.vertexes[i][3]
end
table.insert(mesh.vertexes, vertex)
end
end
function make(c1, c2, c3)
local m = {
vertexes = {{-hwidth+10, 0, 6},{-hwidth+2, 5, 2},{-hwidth, 3, 0}, {10,2},{-hwidth+11,2, 4},{-hwidth+4.5, 9.5}, {-hwidth+13,4, 3},{-hwidth+8.5, 12}, {0, 4, 2},{-3, 14},{16,4}},
segments = {{0,1,2},  {3,4,5}, {8,6,7}, {8,9,10,8}},
colors = {c1,c2,c2, c3,c1,c2, c1,c2, c1,c2,c1,
c1,c2,c2, c3,c1,c2, c1,c2, c1,c2,c1, c1, c3}
symmetrize(m)
table.insert(m.vertexes, {2,0,2})
table.insert(m.vertexes, {14,0})
table.insert(m.segments, {0, #m.vertexes-2, #m.vertexes-1})
local gh = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
gh.scale_and_translate_in_place(m.vertexes,1.1,-2,0,0)
return m
end
meshes = {
make(0x00ffffff, 0x0000ffbb, 0x2200ff20),
make(0xffff00ff, 0x00ff00ff, 0x00ff0000),
make(0xff00ffff, 0xfff000bb, 0xff000000),
make(0xff50ffff, 0x00ffffff, 0x0020ff20),
meshes={
{vertexes={{0,6},{-12,0},{24,0},{0,-6},{-32.6,19.2},{-38.6,19.2},{-30.2,9.6},{-35,4.8},{-35,-4.8},{-30.2,-9.6},{-38.6,-19.2},{-32.6,-19.2},{-20.4,12},{-10.8,19.2},{-15.6,22.8},{-24,16.8},{-22.2,14.4},{-13.2,21},{-15.6,-22.8},{-24,-16.8},{-20.4,-13.2},{-10.8,-19.2},{-22.2,-15},{-13.2,-21},{-30.2,-2.4},{-35,-2.4},{-35,2.4},{-30.2,2.4}},segments={{4,5,7,8,10,11,9,6,4},{12,13,14,15,12},{18,19,20,21,18},{0,1,3,2,0},{16,17},{22,23},{25,24},{26,27}}},
{vertexes={{-16.8,-2.4},{-24,4.8},{-16.8,2.4},{0,15.6},{0,24},{-24,-4.8},{0,-15.6},{0,-24},{15.6,8.4},{15.6,-8.4}},segments={{2,0,6,9,7,5,1,4,8,3,2}}}
local gh = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local scale = 1.0
for i = 1,#meshes do
gh.scale_and_translate_in_place(meshes[i].vertexes, scale, 6, 0, 0)
end
local a=0xffffff00
local b=0xffffffff
local c=0xff0000ff
local d=0x1166ffff
local e=0xff8000ff
local f=0x20ff10ff
local g=0x00bbffff
local h=0xff7777ff
local i=0x0b5934ff
local j=0xffaa00ff
local k=0x000000ff
local l=0x94c4d8ff
local m=0x2a5973ff
local n=0xd99935ff
local o=0xbc3a3cff
local p=0xff4488ff
meshes = {
vertexes={{-1,0},{-1,0},{-16,0},{9,4},{3,0},{9,-4},{16,0},{-9,1},{8,11},{0,4},{-7,4},{-9,2},{8,22,4},{4,19,3},{4,13},{-2,8},{-10,8},{-13,5},{-13,1},{0,17,2},{0,15,1},{-4,12},{-13,12},{-17,8},{-17,1},{-9,-1},{8,-11},{0,-4},{-7,-4},{-9,-2},{8,-22,4},{4,-19,3},{4,-13},{-2,-8},{-10,-8},{-13,-5},{-13,-1},{0,-17,2},{0,-15,1},{-4,-12},{-13,-12},{-17,-8},{-17,-1}},
segments={{37,38,39,40,41,42},{31,32,33,34,35,36},{25,29,28,27,26,30},{19,20,21,22,23,24},{13,14,15,16,17,18},{7,11,10,9,8,12},{3,4,5,6,3},{2,1}},
colors={a,a,a,b,b,b,b,c,c,c,c,c,c,b,b,b,b,b,b,d,d,d,d,d,d,c,c,c,c,c,c,b,b,b,b,b,b,d,d,d,d,d,d}
vertexes={{-1,0},{-16,0},{9,4},{3,0},{9,-4},{16,0},{-9,1},{8,11},{0,4},{-7,4},{-9,2},{8,22,4},{4,19,3},{4,13},{-2,8},{-10,8},{-13,5},{-13,1},{0,17,2},{0,15,1},{-4,12},{-13,12},{-17,8},{-17,1},{-9,-1},{8,-11},{0,-4},{-7,-4},{-9,-2},{8,-22,4},{4,-19,3},{4,-13},{-2,-8},{-10,-8},{-13,-5},{-13,-1},{0,-17,2},{0,-15,1},{-4,-12},{-13,-12},{-17,-8},{-17,-1}},
segments={{36,37,38,39,40,41},{30,31,32,33,34,35},{24,28,27,26,25,29},{18,19,20,21,22,23},{12,13,14,15,16,17},{6,10,9,8,7,11},{2,3,4,5,2},{1,0}},
colors={a,a,e,e,e,e,e,e,e,e,e,e,b,b,b,b,b,b,f,f,f,f,f,f,e,e,e,e,e,e,b,b,b,b,b,b,f,f,f,f,f,f}
vertexes={{-1,0},{-16,0},{9,4},{3,0},{9,-4},{16,0},{-9,1},{8,11},{0,4},{-7,4},{-9,2},{8,22,4},{4,19,3},{4,13},{-2,8},{-10,8},{-13,5},{-13,1},{0,17,2},{0,15,1},{-4,12},{-13,12},{-17,8},{-17,1},{-9,-1},{8,-11},{0,-4},{-7,-4},{-9,-2},{8,-22,4},{4,-19,3},{4,-13},{-2,-8},{-10,-8},{-13,-5},{-13,-1},{0,-17,2},{0,-15,1},{-4,-12},{-13,-12},{-17,-8},{-17,-1}},
segments={{36,37,38,39,40,41},{30,31,32,33,34,35},{24,28,27,26,25,29},{18,19,20,21,22,23},{12,13,14,15,16,17},{6,10,9,8,7,11},{2,3,4,5,2},{1,0}},
colors={a,a,g,g,g,g,b,b,b,b,b,b,h,h,h,h,h,h,g,g,g,g,g,g,b,b,b,b,b,b,h,h,h,h,h,h,g,g,g,g,g,g}
vertexes={{-17,-1},{-17,-8},{-13,-12},{-4,-12},{0,-15,1},{0,-17,2},{-13,-1},{-13,-5},{-10,-8},{-2,-8},{4,-13},{4,-19,3},{8,-22,4},{-9,-2},{-7,-4},{0,-4},{8,-11},{-9,-1},{-17,1},{-17,8},{-13,12},{-4,12},{0,15,1},{0,17,2},{-13,1},{-13,5},{-10,8},{-2,8},{4,13},{4,19,3},{8,22,4},{-9,2},{-7,4},{0,4},{8,11},{-9,1},{16,0},{9,-4},{3,0},{9,4},{-16,0},{-1,0}},
segments={{5,4,3,2,1,0},{11,10,9,8,7,6},{17,13,14,15,16,12},{23,22,21,20,19,18},{29,28,27,26,25,24},{35,31,32,33,34,30},{39,38,37,36,39},{40,41}},
colors={c,c,c,c,c,c,i,i,i,i,i,i,j,j,j,j,j,j,c,c,c,c,c,c,i,i,i,i,i,i,j,j,j,j,j,j,j,j,j,j,k,k}
vertexes={{-17,-1},{-17,-8},{-13,-12},{-4,-12},{0,-15,1},{0,-17,2},{-13,-1},{-13,-5},{-10,-8},{-2,-8},{4,-13},{4,-19,3},{8,-22,4},{-9,-2},{-7,-4},{0,-4},{8,-11},{-9,-1},{-17,1},{-17,8},{-13,12},{-4,12},{0,15,1},{0,17,2},{-13,1},{-13,5},{-10,8},{-2,8},{4,13},{4,19,3},{8,22,4},{-9,2},{-7,4},{0,4},{8,11},{-9,1},{16,0},{9,-4},{3,0},{9,4},{-16,0},{-1,0}},
segments={{5,4,3,2,1,0},{11,10,9,8,7,6},{17,13,14,15,16,12},{23,22,21,20,19,18},{29,28,27,26,25,24},{35,31,32,33,34,30},{39,38,37,36,39},{40,41}},
colors={l,l,l,l,l,l,m,m,m,m,m,m,n,n,n,n,n,n,l,l,l,l,l,l,m,m,m,m,m,m,n,n,n,n,n,n,o,o,o,o,l,l}
vertexes={{-17,-1},{-17,-8},{-13,-12},{-4,-12},{0,-15,1},{0,-17,2},{-13,-1},{-13,-5},{-10,-8},{-2,-8},{4,-13},{4,-19,3},{8,-22,4},{-9,-2},{-7,-4},{0,-4},{8,-11},{-9,-1},{-17,1},{-17,8},{-13,12},{-4,12},{0,15,1},{0,17,2},{-13,1},{-13,5},{-10,8},{-2,8},{4,13},{4,19,3},{8,22,4},{-9,2},{-7,4},{0,4},{8,11},{-9,1},{16,0},{9,-4},{3,0},{9,4},{-16,0},{-1,0}},
segments={{5,4,3,2,1,0},{11,10,9,8,7,6},{17,13,14,15,16,12},{23,22,21,20,19,18},{29,28,27,26,25,24},{35,31,32,33,34,30},{39,38,37,36,39},{40,41}},
colors={p,p,p,p,p,p,b,b,b,b,b,b,e,e,e,e,e,e,p,p,p,p,p,p,b,b,b,b,b,b,e,e,e,e,e,e,b,b,b,b,a,a}
local yellow = 0xFFCC00ff
local cyan = 0x43766Cff
local dark_green = 0x31511Eff
local white = 0xFFFFFFFF
local bright_yellow = 0xFFFF77FF
local brown = 0xB19470ff
local green = 0x859F3Dff
local wing = {
verts = {{3, 7.75, 0}, {6.5, 10.25, 0}, {1, 13.75, 0}, {-13, 10.75, 0}, {-3,  7.75, 0}, {-4.5, 3.25, 0}, {2, 4.75, 0}},
segs = {0, 1, 2, 3, 4, 5, 6, 0},
colors = {yellow, yellow, yellow, white, white, bright_yellow, bright_yellow},
colors2 = {cyan, cyan, cyan, white, white, brown, brown},
colors3 = {dark_green, dark_green, dark_green, white, white, green, green}
local back_wing = {
verts = {{-7.5, 4.25, 0}, {-11.5, 5.5, 0}, {-15, 0, 0}, {-11.5, -5.5, 0}, {-7.5, -4.25, 0}, {-9, 0, 0}},
segs = {0, 1, 2, 3, 4, 5, 0},
colors = {yellow, yellow, white, yellow, yellow, bright_yellow},
colors2 = {cyan, cyan, white, cyan, cyan, brown},
colors3 = {dark_green, dark_green, white, dark_green, dark_green, green}
local head = {
verts = {{6.5, 4.75, 0}, {16, 0, 0}, {4.5, 2.25, 0}, {7, 0, 0}, {4.5, -2.25, 0}, {6.5, -4.75, 0} },
segs = {0, 1, 5, 4, 3, 2, 0},
colors = {bright_yellow, bright_yellow, white, white, white, bright_yellow},
colors2 = {brown, brown, white, white, white, brown},
colors3 = {green, green, white, white, white, green}
local body_2 = {
verts = {{1, 1.7, 0}, {2.35, 0, 0}, {1, -1.7, 0}, {-5, 0, 0}},
segs = {0, 1, 2, 3, 0},
colors = {white, white, white, white  },
colors2 = {white, white, white, white  },
colors3 = {white, white, white, white  }
local origin = {0, 0}
local function transform(mesh, position_x, position_y, rotation, scale_x, scale_y)
local new_mesh = {}
for i, vert in ipairs(mesh) do
local vx, vy = vert[1], vert[2]
vx = vx + position_x
vy = vy + position_y
local rot = math.rad(rotation)
local rotated_vx = vx * math.cos(rot) - vy * math.sin(rot)
local rotated_vy = vx * math.sin(rot) + vy * math.cos(rot)
rotated_vx = rotated_vx * scale_x
rotated_vy = rotated_vy * scale_y
table.insert(new_mesh, {rotated_vx + origin[1], rotated_vy + origin[2], vert[3]})
end
return new_mesh
end
local function add_verts(mesh, mesh_to_add)
for _, value in ipairs(mesh_to_add) do
table.insert(mesh, value)
end
end
local segs_count = 0
local function add_segs(mesh, mesh_to_add)
local cur_segs_count = 0
local segment = {}
for _, value in ipairs(mesh_to_add) do
if cur_segs_count < value then
cur_segs_count = value
end
table.insert(segment, segs_count + value)
end
table.insert(mesh, segment)
segs_count = segs_count + cur_segs_count + 1
end
local function add_colors(mesh, mesh_to_add)
for _, value in ipairs(mesh_to_add) do
table.insert(mesh, value)
end
end
local function add_mesh_element(mesh, mesh_to_add)
add_segs(mesh, mesh_to_add)
add_colors(mesh, mesh_to_add)
end
meshes = {
local mesh = {
vertexes = {},
segments = {},
colors = {}
add_verts(mesh.vertexes, transform(wing.verts, 0, 1.2, 0, 1, 0.9))
add_verts(mesh.vertexes, transform(wing.verts, 0, 1.2, 0, 1, -0.9))
add_verts(mesh.vertexes, transform(back_wing.verts, -1, 0, 0, 1, 1.1))
add_verts(mesh.vertexes, transform(head.verts, 0, 0, 0, 1, 1.1))
add_verts(mesh.vertexes, body_2.verts)
add_segs(mesh.segments, wing.segs)
add_segs(mesh.segments, wing.segs)
add_segs(mesh.segments, back_wing.segs)
add_segs(mesh.segments, head.segs)
add_segs(mesh.segments, body_2.segs)
add_colors(mesh.colors, wing.colors)
add_colors(mesh.colors, wing.colors)
add_colors(mesh.colors, back_wing.colors)
add_colors(mesh.colors, head.colors)
add_colors(mesh.colors, body_2.colors)
local mesh2 = {
vertexes = {},
segments = {},
colors = {}
mesh2.vertexes = mesh.vertexes
mesh2.segments = mesh.segments
add_colors(mesh2.colors, wing.colors2)
add_colors(mesh2.colors, wing.colors2)
add_colors(mesh2.colors, back_wing.colors2)
add_colors(mesh2.colors, head.colors2)
add_colors(mesh2.colors, body_2.colors2)
local mesh3 = {
vertexes = {},
segments = {},
colors = {}
mesh3.vertexes = mesh.vertexes
mesh3.segments = mesh.segments
add_colors(mesh3.colors, wing.colors3)
add_colors(mesh3.colors, wing.colors3)
add_colors(mesh3.colors, back_wing.colors3)
add_colors(mesh3.colors, head.colors3)
add_colors(mesh3.colors, body_2.colors3)
meshes = {mesh, mesh2, mesh3}
local a=0xffffffff
local b=0x0055ffff
local c=0xffaa00ff
local d=0xff8000ff
local e=0xff0080ff
local f=0xff008000
meshes = {
vertexes={{6,12},{8,-6},{17,0},{8,6},{-13,-4},{-3,-3},{-2,-6},{-8,-19},{6,-12},{-8,19},{-2,6},{-3,3},{-13,4},{-20,0},{-2,13,2},{4,8,2},{-2,-13,2},{4,-8,2},{3,-3,2},{1,0,3},{3,3,2},{11,0,1}},
segments={{0,9,10,11,12,13,4,5,6,7,8,1,2,3,0},{14,15},{16,17},{21,20,19,18,21}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,a,b,a,b,b,b,b}
vertexes={{6,12},{8,-6},{17,0},{8,6},{-15,-7},{-3,-3},{-2,-6},{-8,-19},{6,-12},{-8,19},{-2,6},{-3,3},{-15,7},{11,0,1},{-2,13,2},{4,8,2},{-2,-13,2},{4,-8,2},{3,-3,2},{1,0,3},{3,3,2},{-10,0},{-3,0,1}},
segments={{12,11,10,9,0,3,2,1,8,7,6,5,4,21,12},{15,14},{17,16},{13,20,19,18,13},{22,21}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,c,d,a,d,a,c,c,c,a,a}
vertexes={{6,12},{8,-6},{17,0},{8,6},{-14,-10},{-3,-3},{-2,-6},{-8,-19},{6,-12},{-8,19},{-2,6},{-3,3},{-14,10},{11,0,1},{-2,13,2},{4,8,2},{-2,-13,2},{4,-8,2},{3,-3,2},{1,0,3},{3,3,2},{-11,-2},{-16,0},{-11,2},{-3,0,2},{-14,0}},
segments={{12,11,10,9,0,3,2,1,8,7,6,5,4,21,22,23,12},{15,14},{17,16},{13,20,19,18,13},{24,25}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,e,e,f,e,f,e,e,e,a,a,a,e,f}
local ih = require("/static/graphics/helpers/icosahedron_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local c1 = 0xffffffff
local c2 = 0xffffff40
function ComputeMesh()
local m = mh.new_mesh()
local r = 6
local sides = 4
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, r, sides, c2, 0)
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, r, sides, c2, math.tau/8)
r = 2
sides = 3
local r2 = 12
local n = 12
for i = 1, n do
local angle = i * math.tau / n
local dy,dx = math.sincos(angle)
mh.add_regular_polygon_to_mesh(m, {dx * r2,dy * r2,0}, {0,0,1}, r, sides, c1, angle)
end
return m
end
function ComputeMesh3()
local m = mh.new_mesh()
local r = 6
local sides = 4
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, r, sides, c2, 0)
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, r, sides, c2, math.tau/8)
r = 2
sides = 3
local r2 = 12
local n = 3
for i = 1, n do
local angle = i * math.tau / n
local dy,dx = math.sincos(angle)
mh.add_regular_polygon_to_mesh(m, {dx * r2,dy * r2,0}, {0,0,1}, r, sides, c1, 0)
end
return m
end
meshes = {
ComputeMesh3()
}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local gh = require("/static/graphics/helpers/geometry_helpers.lua")
function CreateInertiac(color1, color2)
local big_radius = 25
local small_radius = 15
local corners1 = 8
local corners2 = 5
local mesh = mh.new_mesh()
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0, 0, 1}, big_radius, corners1, color1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1, 0, 0}, big_radius, corners1, color1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0, 0, 1}, small_radius, corners2, color2, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1, 0, 0}, small_radius, corners2, color2, 0)
return mesh
end
function CreateSquares(color1)
local big_radius = 25
local small_radius = 15
local corners1 = 4
local corners2 = 4
local mesh = mh.new_mesh()
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0, 0, 1}, big_radius, corners1, color1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1, 0, 0}, big_radius, corners1, color1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0, 0, 1}, small_radius, corners2, color1, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1, 0, 0}, small_radius, corners2, color1, 0)
return mesh
end
function CreateUrchin(color1)
local big_radius = 25
local small_radius = 10
local mesh = mh.new_mesh()
for i=0,20 do
local x,y,z = gh.random_point_on_sphere()
for j=0,1 do
local x1 = x * big_radius
local x2 = x * small_radius
local y1 = y * big_radius
local y2 = y * small_radius
local z1 = z * big_radius
local z2 = z * small_radius
mh.add_segments_to_mesh(mesh, {{x1,y1,z1},{x2,y2,z2}}, color1)
x = x * -1
y = y * -1
z = z * -1
end
end
return mesh
end
meshes = {
CreateInertiac(0x00ffffff, 0x0000ffff),
CreateSquares(0xff2222ff),
CreateUrchin(0x22ff22ff),
CreateUrchin(0xff22ffff),
CreateInertiac(0xff2080ff, 0xff0000ff),
CreateInertiac(0x20ff80ff, 0x00ff00ff),
local a=0x00aaffff
local b=0x30ff60ff
local c=0x00ff40ff
local d=0x60ff00ff
local e=0xff0050ff
local f=0x8000ffff
local g=0xff0000ff
local h=0x0080ffff
local i=0xff0080ff
local j=0x80ff00ff
local k=0x00ff00ff
local l=0x00ffffff
local m=0x8080ffff
local n=0xff00ffff
local o=0xff8000ff
local p=0xffff00ff
meshes = {
vertexes={{-8,10},{-12,6},{0,10},{4,14},{-12,2},{-8,2},{-4,5},{4,5},{10,11},{10,14},{5,19},{1,19},{-3,15},{-11,15},{-16,10},{-16,6},{-8,-10},{-12,-6},{0,-10},{4,-14},{-12,-2},{-8,-2},{-4,-5},{4,-5},{10,-11},{10,-14},{5,-19},{1,-19},{-3,-15},{-11,-15},{-16,-10},{-16,-6},{-18,-3},{-15,0},{-18,3},{-4,0},{-2,-2},{6,-2},{11,-7},{14,-4},{14,4},{-2,2},{6,2},{11,7}},
segments={{4,5,6,7,8,9,10,11,12,13,14,15,4},{3,2,0,1},{20,31,30,29,28,27,26,25,24,23,22,21,20},{19,18,16,17},{32,33,34},{40,43,42,41,35,36,37,38,39}},
colors={a,a,b,c,a,a,b,c,d,d,c,c,b,a,a,a,a,a,b,c,a,a,b,c,d,d,c,c,b,a,a,a,a,a,a,b,b,c,d,d,d,b,c,d}
vertexes={{11,7},{-8,10},{-12,6},{0,10},{4,14},{-12,2},{-8,2},{-4,5},{4,5},{10,11},{10,14},{5,19},{1,19},{-3,15},{-11,15},{-16,10},{-16,6},{-8,-10},{-12,-6},{0,-10},{4,-14},{-12,-2},{-8,-2},{-4,-5},{4,-5},{10,-11},{10,-14},{5,-19},{1,-19},{-3,-15},{-11,-15},{-16,-10},{-16,-6},{-18,-3},{-15,0},{-18,3},{-4,0},{-2,-2},{6,-2},{11,-7},{14,-4},{14,4},{-2,2},{6,2},{11,7}},
segments={{5,6,7,8,9,10,11,12,13,14,15,16,5},{4,3,1,2},{21,32,31,30,29,28,27,26,25,24,23,22,21},{20,19,17,18},{35,34,33},{41,44,43,42,36,37,38,39,40}},
colors={e,f,f,f,f,g,e,e,e,e,e,e,e,e,g,g,g,f,f,f,f,g,e,e,e,e,e,e,e,e,g,g,g,g,e,g,e,e,e,e,e,e,e,e,e}
vertexes={{11,7},{-8,10},{-12,6},{0,10},{4,14},{-12,2},{-8,2},{-4,5},{4,5},{10,11},{10,14},{5,19},{1,19},{-3,15},{-11,15},{-16,10},{-16,6},{-8,-10},{-12,-6},{0,-10},{4,-14},{-12,-2},{-8,-2},{-4,-5},{4,-5},{10,-11},{10,-14},{5,-19},{1,-19},{-3,-15},{-11,-15},{-16,-10},{-16,-6},{-18,-3},{-15,0},{-18,3},{-4,0},{-2,-2},{6,-2},{11,-7},{14,-4},{14,4},{-2,2},{6,2}},
segments={{5,6,7,8,9,10,11,12,13,14,15,16,5},{4,3,1,2},{21,32,31,30,29,28,27,26,25,24,23,22,21},{20,19,17,18},{35,34,33},{41,0,43,42,36,37,38,39,40}},
colors={h,i,g,f,h,j,j,k,l,h,m,f,n,i,o,p,p,i,g,f,h,j,j,k,l,h,m,f,n,i,o,p,p,p,p,p,k,k,l,h,n,n,k,l}
local red1 = 0x8174A0ff
local red2 = 0xA888B566
local red4 = 0xEFB6C8ff
local red3 = 0xFFD2A0ff
local wing_1 = {
verts = {{-4, 0, 0}, {0, 4.2, 2.5}, {12, 0, 0}, {0, -4.2, 2.5}},
segs = {0, 1, 2, 3, 0},
colors = {red4, red2, red1, red2}
local wing_2 = {
verts = {{-4, 0, 0}, {0, 3.5, 1}, {11, 0, 0}, {0, -3.5, 1}},
segs = {0, 1, 2, 3, 0},
colors = {red4, red2, red1, red2}
local body = {
verts = {{8, 0, 0}, {-4, 6, 0}, {-1, 0, 0}, {-4, -6, 0}},
segs = {0, 1, 2, 3, 0},
colors = {red1, red4, red3, red4}
local point = {
verts = {{0, 2, 0}, {-2, 0, 0}, {0, -2, 0}, {2, 0, 0}},
segs = {0, 1, 2, 3, 0},
colors = {red3, red3, red3, red3}
local rect = {
verts = {{-16, -16, 0}, {16, -16, 0}, {16, 16, 0}, {-16, 16, 0}},
segs = {0, 1, 2, 3, 0},
colors = {0xffffff33, 0xffffff33, 0xffffff33, 0xffffff33}
local origin = {0, 0}
local function transform(mesh, position_x, position_y, rotation, scale_x, scale_y)
local new_mesh = {}
for i, vert in ipairs(mesh) do
local vx, vy = vert[1], vert[2]
vx = vx + position_x
vy = vy + position_y
local rot = math.rad(rotation)
local rotated_vx = vx * math.cos(rot) - vy * math.sin(rot)
local rotated_vy = vx * math.sin(rot) + vy * math.cos(rot)
rotated_vx = rotated_vx * scale_x
rotated_vy = rotated_vy * scale_y
table.insert(new_mesh, {rotated_vx + origin[1], rotated_vy + origin[2], vert[3]})
end
return new_mesh
end
local function add_verts(mesh, mesh_to_add)
for _, value in ipairs(mesh_to_add) do
table.insert(mesh, value)
end
end
local segs_count = 0
local function add_segs(mesh, mesh_to_add)
local cur_segs_count = 0
local segment = {}
for _, value in ipairs(mesh_to_add) do
if cur_segs_count < value then
cur_segs_count = value
end
table.insert(segment, segs_count + value)
end
table.insert(mesh, segment)
segs_count = segs_count + cur_segs_count + 1
end
local function add_colors(mesh, mesh_to_add)
for _, value in ipairs(mesh_to_add) do
table.insert(mesh, value)
end
end
local function add_mesh_element(mesh, mesh_to_add)
add_segs(mesh, mesh_to_add)
add_colors(mesh, mesh_to_add)
end
meshes = {
local mesh = {
vertexes = {},
segments = {},
colors = {}
origin = {-5, 0}
add_verts(mesh.vertexes, transform(wing_1.verts, 7, 9, -10, 1, 1))
add_verts(mesh.vertexes, transform(wing_1.verts, 7, 9, -10, 1, -1))
add_verts(mesh.vertexes, transform(wing_2.verts, 0, 13, 16, 1, 1))
add_verts(mesh.vertexes, transform(wing_2.verts, 0, 13, 16, 1, -1))
add_verts(mesh.vertexes, transform(body.verts, -2, 0, 0, 1, 1))
add_verts(mesh.vertexes, transform(point.verts, -9, 0, 0, 1, 1))
add_segs(mesh.segments, wing_1.segs)
add_segs(mesh.segments, wing_1.segs)
add_segs(mesh.segments, wing_2.segs)
add_segs(mesh.segments, wing_2.segs)
add_segs(mesh.segments, body.segs)
add_segs(mesh.segments, point.segs)
add_colors(mesh.colors, wing_1.colors)
add_colors(mesh.colors, wing_1.colors)
add_colors(mesh.colors, wing_2.colors)
add_colors(mesh.colors, wing_2.colors)
add_colors(mesh.colors, body.colors)
add_colors(mesh.colors, point.colors)
local gh = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
gh.scale_and_translate_in_place(mesh.vertexes,0.95,0,0,0)
table.insert(meshes, mesh)
local a=0xffffffff
local b=0xffff00ff
local c=0xff0000ff
meshes = {
vertexes={{-14,-5},{-2,-17},{-9,-8},{-14,5},{-2,17},{-9,8},{18,-4},{-1,-14},{18,4},{-1,14},{-12,0,3},{-8,4,3},{-8,-4,3},{11,-1},{9,-3},{7,-3},{5,-1},{5,1},{7,3},{9,3},{11,1},{-4,17},{2,16},{-11,13},{-5,4,3},{0,9},{18,4},{-14,8},{-14,-8},{-11,-13},{-4,-17},{2,-16},{1,0,3},{-5,-4,3},{0,-9},{18,-4}},
segments={{35,31,30,29,28,27,23,21,22,26,25,24,32,33,34,35},{20,19,18,17,16,15,14,13,20},{6,7,12,10,11,9,8},{4,5,3},{1,2,0}},
colors={a,a,a,a,a,a,b,b,b,b,b,b,b,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b}
vertexes={{-14,-5},{-2,-17},{-9,-8},{-14,5},{-2,17},{-9,8},{18,-4},{-1,-14},{18,4},{-1,14},{-12,0,3},{-8,4,3},{-8,-4,3},{11,-1},{9,-3},{7,-3},{5,-1},{5,1},{7,3},{9,3},{11,1},{-4,17},{2,16},{-11,13},{-5,4,3},{0,9},{18,4},{-14,8},{-14,-8},{-11,-13},{-4,-17},{2,-16},{1,0,3},{-5,-4,3},{0,-9},{18,-4}},
segments={{35,31,30,29,28,27,23,21,22,26,25,24,32,33,34,35},{20,19,18,17,16,15,14,13,20},{6,7,12,10,11,9,8},{4,5,3},{1,2,0}},
colors={a,a,a,a,a,a,c,c,c,c,c,c,c,a,a,a,a,a,a,a,a,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c}
local a=0xff1111ff
local b=0x62e9aaff
local c=0x44ff55ff
local d=0x0080ffff
local e=0xffff00ff
meshes = {
vertexes={{-9,10,4},{16,0},{-9,5,-4},{-9,-15,-4},{-9,0,4},{-9,-5,-4},{-9,-10,4},{16,0},{-9,15,-4}},
segments={{7,8,0,2,4,5,6,3,7},{6,1},{4,1},{0,1},{5,7},{2,7}},
colors={a,a,b,b,a,b,a,c,b}
vertexes={{-9,10,4},{16,0},{-9,5,-4},{-9,-15,-4},{-9,0,4},{-9,-5,-4},{-9,-10,4},{16,0},{-9,15,-4}},
segments={{7,8,0,2,4,5,6,3,7},{6,1},{4,1},{0,1},{5,7},{2,7}},
colors={d,d,e,e,d,e,d,e,e}
local ih = require("/static/graphics/helpers/icosahedron_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function remove_triangles_with_negative_vertexes(triangles, vertexes)
local new_triangles = {}
for i = 1, #triangles do
local i1 = triangles[i][1] + 1
local i2 = triangles[i][2] + 1
local i3 = triangles[i][3] + 1
if vertexes[i1][3] >= -0.1 and vertexes[i2][3] >= -0.1 and vertexes[i3][3] >= -0.1 then
table.insert(new_triangles, triangles[i])
end
end
return new_triangles
end
function ComputeExplosion()
local radius = 300
local vertexes = ih.make_pointy_end_of_icosahedron_up(ih.get_icosahedron_vertexes(radius))
local triangles = ih.get_icosahedron_triangles()
triangles = ih.icosahedron_subdivide(vertexes, triangles, radius)
triangles = remove_triangles_with_negative_vertexes(triangles, vertexes)
local mesh = mh.new_mesh()
mesh.vertexes = vertexes
mesh.segments = ih.transform_triangles_into_segments(triangles)
return mesh
end
meshes = {
ComputeExplosion()
local a=0xff2222ff
local b=0x2277ffff
local c=0x000000ff
local d=0xff8010ff
local e=0xffff00ff
local f=0xff0080ff
local g=0x1080ffff
local h=0x00ff40ff
local i=0xaa00ffff
meshes = {
vertexes={{-7,4},{-1,11},{-9,16},{6,14},{2,6},{5,6},{9,12},{16,2,3},{-11,2,3},{-7,-4},{-1,-11},{-9,-16},{6,-14},{2,-6},{6,-6},{9,-12},{16,-2,3},{-11,-2,3},{-13,0,3},{-6,0,3}},
segments={{17,9,10,11,12,13,14,15,16,17},{8,0,1,2,3,4,5,6,7,8},{18,19}},
colors={a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,c,c}
vertexes={{-7,4},{-1,11},{-9,16},{6,14},{2,6},{5,6},{9,12},{16,2,3},{-11,2,3},{-7,-4},{-1,-11},{-9,-16},{6,-14},{2,-6},{6,-6},{9,-12},{16,-2,3},{-11,-2,3},{-13,0,3},{-6,0,3}},
segments={{17,9,10,11,12,13,14,15,16,17},{8,0,1,2,3,4,5,6,7,8},{18,19}},
colors={d,d,e,e,d,d,d,f,f,g,b,h,h,b,b,b,i,i,c,c}
local a=0x000000ff
local b=0xff00ffff
local c=0x1500ffff
local d=0xffffffff
local e=0x8080ffff
local f=0x4040ffff
meshes = {
vertexes={{-10,0,4},{-13,0,4},{-15,-7},{-12,4,4},{-12,-4,4},{1,2},{-5,2},{-8,5},{1,10},{-15,7},{6,11},{15,6},{4,18,5},{-1,14,5},{-4,17,5},{-8,0,4},{1,-2},{-5,-2},{-8,-5},{1,-10},{6,-11},{15,-6},{4,-18,5},{-1,-14,5},{-4,-17,5},{11,0}},
segments={{3,15,4,3},{2,24,23,22,21,20,19,18,17,16,25,5,6,7,8,10,11,12,13,14,9,2},{1,0}},
colors={a,a,b,c,c,b,b,b,b,b,c,c,c,b,b,c,b,b,b,b,c,c,c,b,b,b}
vertexes={{25,-10},{11,0},{-4,-17,5},{-1,-14,5},{4,-18,5},{15,-6},{6,-11},{1,-10},{-8,-5},{-5,-2},{1,-4},{-8,0,4},{-4,17,5},{-1,14,5},{4,18,5},{15,6},{6,11},{-15,7},{1,10},{-8,5},{-5,2},{1,4},{-12,-4,4},{-12,4,4},{-15,-7},{-13,0,4},{-10,0,4}},
segments={{23,11,22,23},{24,2,3,4,5,6,7,8,9,10,1,21,20,19,18,16,15,14,13,12,17,24},{25,26}},
colors={d,e,e,e,d,d,d,e,e,e,e,d,e,e,d,d,d,f,e,e,e,e,d,d,f,a,a}
local a=0x72f332ff
local b=0xaaffbbff
local c=0xff1010ff
local d=0xff0080ff
local e=0xff80aaff
local f=0xffaaaaff
meshes = {
vertexes={{15,3},{4,5},{10,0},{3,1},{12,6},{8,8},{2,9},{-7,-1},{-12,-4},{10,0},{3,-1},{3,13},{-1,15},{-1,9},{-6,-4},{-10,-8},{-7,-14},{-7,1},{-12,4},{-5,-9},{-5,9},{-7,14},{-10,8},{-1,-9},{-1,-15},{3,-13},{2,-9},{8,-8},{12,-6},{15,-3},{-6,4},{4,-5}},
segments={{2,3,17,18,8,7,10,9},{2,9},{29,31,14,15,16,19,23,24,25,26,27,28,29},{5,6,11,12,13,20,21,22,30,1,0,4,5}},
colors={a,a,b,b,a,a,a,b,b,b,b,a,a,a,a,a,a,b,b,a,a,a,a,a,a,a,a,a,a,a,a,a}
vertexes={{15,3},{4,5},{10,0},{3,1},{12,6},{8,8},{2,9},{-7,-1},{-12,-4},{10,0},{3,-1},{3,13},{-1,15},{-1,9},{-6,-4},{-10,-8},{-7,-14},{-7,1},{-12,4},{-5,-9},{-5,9},{-7,14},{-10,8},{-1,-9},{-1,-15},{3,-13},{2,-9},{8,-8},{12,-6},{15,-3},{-6,4},{4,-5}},
segments={{2,3,17,18,8,7,10,9},{2,9},{29,31,14,15,16,19,23,24,25,26,27,28,29},{5,6,11,12,13,20,21,22,30,1,0,4,5}},
colors={c,d,e,f,c,c,c,f,e,e,f,c,c,c,d,d,c,f,e,c,c,c,d,c,c,c,c,c,c,c,d,d}
local radius = 4
local width = 3
local precision = 4
meshes = {
vertexes = {},
segments = {},
colors = 0xffffffff
for i = 0, 2 * math.pi - 2 * math.pi / precision, 2 * math.pi / precision do
table.insert(meshes[1].vertexes, {width, radius * math.cos(i), radius * math.sin(i)})
end
for i = 0, 2 * math.pi - 2 * math.pi / precision, 2 * math.pi / precision do
table.insert(meshes[1].vertexes, {-width, radius * math.cos(i), radius * math.sin(i)})
end
for i = 0, precision - 1 do
table.insert(meshes[1].segments, {i, precision + i})
end
local a=0xff0c28ff
local b=0xff1422ff
local c=0xff1b5dff
local d=0xffe71bff
local e=0xff1603ff
local f=0xff5014ff
local g=0x1422ffff
local h=0x1b5dffff
local i=0x1603ffff
local j=0xe71bffff
local k=0x5014ffff
local l=0x0c28ffff
meshes = {
vertexes={{1,-7},{16,-5,1},{8,-14,5},{9,-9},{-2,-3},{-9,10},{3,-10},{2,-7},{3,-14},{2,-3,3},{-3,-7},{1,10},{-5,13},{1,-10},{-4,-10},{-12,-4},{1,13},{1,-13},{-5,-13},{-9,-10},{-12,4},{1,7},{16,5,1},{8,14,5},{9,9},{-2,3},{-5,0},{8,0},{-4,10},{3,10},{2,7},{3,14},{2,3,3},{-3,7},{-12,0}},
segments={{8,6,3,2,1,7},{26,4,9,27,32,25,26},{0,10,34,33,21},{13,14,15},{17,18,19},{31,29,24,23,22,30},{11,28,20},{16,12,5}},
colors={a,b,c,c,b,d,c,b,c,e,f,a,f,a,f,d,a,a,f,d,d,a,b,c,c,b,b,e,f,c,b,c,e,f,d}
vertexes={{1,-7},{16,-5,1},{8,-14,5},{9,-9},{-2,-3},{-9,10},{3,-10},{2,-7},{3,-14},{2,-3,3},{-3,-7},{1,10},{-5,13},{1,-10},{-4,-10},{-12,-4},{1,13},{1,-13},{-5,-13},{-9,-10},{-12,4},{1,7},{16,5,1},{8,14,5},{9,9},{-2,3},{-5,0},{8,0},{-4,10},{3,10},{2,7},{3,14},{2,3,3},{-3,7},{-12,0}},
segments={{8,6,3,2,1,7},{26,4,9,27,32,25,26},{0,10,34,33,21},{13,14,15},{17,18,19},{31,29,24,23,22,30},{11,28,20},{16,12,5}},
colors={g,g,h,h,i,j,h,g,h,i,k,g,k,g,k,j,g,g,k,j,j,i,l,h,h,i,i,i,k,h,l,h,i,k,j}
local width = 32
local height = 32
local hwidth = width/2
local hheight = height/2
local color1 = 0x474E93FF
local color2 = 0x7E5CADFF
local color3 = 0x72BAA9FF
local color4 = 0xD5E7B5FF
local a = 8
local b = 4
local c = 9.5
local d = 10
local c2 = -4.5
local d2 = 9
meshes = {
vertexes = {{-hwidth+6, b}, {-hwidth+9, 0}, {-hwidth+6, -b}, {0.11798292645455, 4.998607809087}, {-4.2699298829973, 2.601480116066}, {-4.3879128094519, -2.397127693021}, {-0.11798292645455, -4.998607809087}, {4.2699298829973, -2.601480116066}, {4.3879128094519, 2.397127693021},
{c2, c}, {d2,d}, {16,0}, {c2, -c}, {d2,-d},
segments = {{0,4,5,2,1,0}, {3,4,9,3}, {3,8,10,3}, {7,8,11,7}, {5,6,12,5}, {6,7,13,6}, {14, 15, 16, 17, 18, 19, 14}},
colors = {color2,color4,color2,
color3,color4,color4,color3,color2,color2,
color2,color1,color1,color2,color1,
color2,color3,color3,color2,color1,color1}
function add_line_to_mesh(mesh, vertexes, colors, close_loop)
local vertex_count = #mesh.vertexes
local color_count = #mesh.colors
local segment_count = #mesh.segments
local number_of_new_segments = #vertexes - 1
local segments = {}
for i = 1, #vertexes do
table.insert(mesh.vertexes, vertexes[i])
table.insert(mesh.colors, colors[i])
end
table.insert(segments, vertex_count)
for i = 1, number_of_new_segments do
table.insert(segments, vertex_count + i)
end
if close_loop then
table.insert(segments, vertex_count)
end
table.insert(mesh.segments, segments)
end
function add_circle(mesh, center, color, radius)
local x = center[1]
local y = center[2]
local z = center[3]
local vertices = {}
local colors = {}
local vertex_amount = 6
local increment = math.pi/vertex_amount
local offset = 0.5
for i = 1, vertex_amount do
table.insert(vertices, {x + radius*(math.cos(increment*i*2+offset)), y + radius*(math.sin(increment*i*2+offset)), z})
table.insert(colors,color)
end
add_line_to_mesh(mesh, vertices, colors, true)
end
local gh = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
gh.scale_and_translate_in_place(meshes[1].vertexes,1.3,-5,0,0)
local a=0xff0030c8
local b=0x00d4ecff
local c=0xff8000ff
local d=0x00ff10ff
meshes = {
vertexes={{-10,9},{-10,-9},{-9,-9},{-4,-3,3},{5,-1,4},{8,0,3},{5,1,4},{-4,3,3},{-9,9},{1,7},{-3,11},{10,11},{0,17},{-11,12},{-11,3},{-15,0},{-11,-3},{-11,-12},{0,-17},{10,-11},{-3,-11},{1,-7},{11,-5},{18,0},{11,5}},
segments={{24,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24},{1,2,3,4,5,6,7,8,0}},
colors={a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b}
vertexes={{-10,9},{-10,-9},{-9,-9},{-4,-3,3},{5,-1,4},{8,0,3},{5,1,4},{-4,3,3},{-9,9},{1,7},{-3,11},{10,11},{0,17},{-11,12},{-11,3},{-15,0},{-11,-3},{-11,-12},{0,-17},{10,-11},{-3,-11},{1,-7},{11,-5},{18,0},{11,5}},
segments={{24,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24},{1,2,3,4,5,6,7,8,0}},
colors={c,c,c,c,c,c,c,c,c,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d,d}
meshes = {
vertexes={{-7,0},{7,0},{14,-7},{14,-18},{0,-30},{-14,-18},{-14,-7},{0,-18},{0,-7},{0,7},{0,18},{14,7},{14,18},{0,30},{-14,18},{-14,7}},
segments={{1,11,12,13,14,15,8,7},{10,9,2,3,4,5,6,0}},
meshes = {
vertexes={{-22,16},{-17,26},{-5,28},{2,25},{12,19},{19,12},{28,0},{-8,0},{-19,-8},{-22,-16},{-17,-26},{-5,-28},{3,-25},{12,-19},{19,-12},{-19,8}},
segments={{15,0,1,2,3,4,5,6,14,13,12,11,10,9,8,7,15}},
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function PeaceMesh()
local r = 20
local m = mh.new_mesh()
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, r, 20, 0xffffffff, 0)
local inner_r = r - 1.5
local sin,cos = math.sincos(math.tau / 8)
sin = sin * inner_r
cos = cos * inner_r
mh.add_line_to_mesh(m, {{sin,-cos},{0,0},{-sin,-cos}}, nil, false)
mh.add_line_to_mesh(m, {{0,-inner_r},{0,0},{0,inner_r}}, nil, false)
return m
end
meshes = {
PeaceMesh(),
meshes = {
vertexes = {{-10,0},{10,0},{0,-10},{0,10}},
segments = {{0,1},{2,3}},
colors = 0xffffffff
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function add_partial_circle(mesh, n1, n2, radius1, radius2, color, angle_start, angle_end)
local compute_vertex = function(i)
if i <= n1 then
local angle = (i - 1) * (angle_end - angle_start) / (n1-1)
local sin_angle, cos_angle = math.sincos(angle_start + angle)
return {cos_angle * radius1, sin_angle * radius1}, color
else
local j = n2 - (i - n1) + 1
local angle = (j - 1) * (angle_end - angle_start) / (n2-1)
local sin_angle, cos_angle = math.sincos(angle_start + angle)
return {cos_angle * radius2, sin_angle * radius2}, color
end
end
mh.add_computed_segments_to_mesh(mesh, n1 + n2, compute_vertex, true)
end
function add_third(m,offset)
start = #m.vertexes
add_partial_circle(m, 4, 8, 10, 20,0xffffffff,offset, offset + math.tau / 6)
end
local m = mh.new_mesh()
add_third(m,0)
add_third(m,math.tau / 3)
add_third(m,2 * math.tau / 3)
mh.add_horizontal_regular_polygon_to_mesh(m, {0,0,0}, 4, 10, 0xffffffff, 0)
meshes = {m}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function add_partial_circle(mesh, n, radius, color, angle_start, angle_end)
local compute_vertex = function(i)
local angle = (i - 1) * (angle_end - angle_start) / (n-1)
local sin_angle, cos_angle = math.sincos(angle_start + angle)
return {cos_angle * radius, sin_angle * radius}, color
end
mh.add_computed_segments_to_mesh(mesh, n, compute_vertex, false)
end
local m = mh.new_mesh()
add_partial_circle(m, 8, 10, 0xffffffff, -math.tau/4 + math.tau / 7, -math.tau/4 - math.tau / 7)
local r = 20
mh.add_horizontal_regular_polygon_to_mesh(m, {0,0,0}, r, 30, 0xffffffff, 0)
mh.add_horizontal_regular_polygon_to_mesh(m, {-7,5,0}, 3, 20, 0xffffffff, 0)
mh.add_horizontal_regular_polygon_to_mesh(m, {7,5,0}, 3, 20, 0xffffffff, 0)
meshes = {m}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local m = mh.new_mesh()
local r = 8
mh.add_horizontal_regular_polygon_to_mesh(m, {0,0,0}, r, 4, 0xffffffff, 3.1415 / 4)
local m2 = mh.new_mesh()
local r = 8
mh.add_horizontal_regular_polygon_to_mesh(m2, {0,0,0}, r, 12, 0xffffffff, 0)
meshes = {m, m2}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function Star5()
local r = 20
local m = mh.new_mesh()
for i = 1,5 do
local a = (i + 0.25) * math.tau / 5
local s,c = math.sincos(a)
table.insert(m.vertexes, {s * r, c * r})
end
m.segments = {{0,2,4,1,3,0}}
return m
end
meshes = {
Star5(),
meshes = {
vertexes={{8,16},{15,3},{15,24},{19,19},{15,14},{17,11},{21,15},{23,9},{19,7},{22,4},{25,5},{26,-1},{22,-2},{20,-5},{23,-7},{19,-11},{16,-9},{12,-11},{16,-14},{10,-18},{5,-10},{13,-2},{-8,16},{-15,3},{-15,24},{-19,19},{-15,14},{-17,11},{-21,15},{-23,9},{-19,7},{-22,4},{-25,5},{-26,-1},{-22,-2},{-20,-5},{-23,-7},{-19,-11},{-16,-9},{-12,-11},{-16,-14},{-10,-18},{-5,-10},{-13,-2}},
segments={{1,0,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,1},{43,23,22,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43}},
local a = 0x00ffffff
local b = 0xffffffff
local c = 0xff4080ff
local d = 0xff0000ff
local a2 = 0xffff00ff
local b2 = 0x00ffffff
local c2 = 0xff0000ff
local d2 = 0x0030ffff
function makeMesh(a, b, c, d)
local m = {
vertexes = {
segments = {
colors = {
c,a,a,b,
b,c,
c,d,
d,d,
c,a,a,b,
b,c,
c,d,
d,d,
b,b,b,b
for i = 1,#m.vertexes do
m.vertexes[i][1] = m.vertexes[i][1] * 0.9
m.vertexes[i][2] = m.vertexes[i][2] * 0.9
end
return m
end
meshes = {
makeMesh(a,b,c,d),
makeMesh(a2,b2,c2,d2)
local ch = require("/static/graphics/helpers/color_helpers.lua")
for i = 1,#meshes[2].vertexes do
local x = meshes[2].vertexes[i][1]
d = -x * 10 + 0
local c = ch.make_color_with_hsv(d, 1, 1, 255)
meshes[2].colors[i] = c
end
meshes = {
vertexes={{11,-8},{14,-17},{-14,-17},{-11,-8},{4,15},{8,8},{4,2},{-4,2},{-8,8},{3,-3},{-3,-3},{-4,15}},
segments={{7,6,5,4,11,8,7},{3,10,9,0,1,2,3}},
local a=0xff4040ff
local b=0xff8080ff
local c=0xffffffff
local d=0xffff00ff
meshes = {
vertexes={{10,-6},{17,-21},{11,-19},{7,-24},{2,-9},{-2,-8},{-7,-24},{-10,-19},{-16,-21},{-10,-6},{-12,0},{-12,-6},{-6,-6},{-1,-10},{5,-6},{11,-6},{11,0},{16,6},{-17,7},{-12,12},{11,12},{11,18},{5,18},{-1,23},{-7,18},{-12,18},{-9,9},{-5,5},{-4,9},{-1,14},{2,9},{7,9},{3,4},{4,-1},{-1,2},{-6,-1}},
segments={{28,29,30,31,32,33,34,35,27,26,28},{17,16,15,14,13,12,11,10,18,19,25,24,23,22,21,20,17},{9,8,7,6,5},{4,3,2,1,0}},
colors={a,b,b,b,a,a,b,b,b,a,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,c,d,d,d,d,d,d,d,d,d,d}
meshes = {
vertexes = {{-7,0},{0,-7},{7,0},{0,7},{-3,0},{0,-3},{3,0},{0,3}},
segments = {{0,1,2,3,0},{4,5,6,7,4}},
meshes = {
vertexes={{-16,0,-1},{0,12},{14,-4},{0,-12},{0,-4},{0,4},{14,4}},
segments={{4,3,0,1,5,6,2,4}},
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local mgth = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local width = 140
local height = 60
rectangle_size = 10
distance = 5
offset = rectangle_size + distance
max_amount = 3
offset_x, offset_y = -width / 2 - rectangle_size, -height / 2 - rectangle_size - distance / 2
offset_r = rectangle_size / 2
mesh = mh.new_mesh()
local function add_figure(x, y)
local x, y = x + offset_x, y + offset_y
if math.random(0, 2) == 0 then
mh.add_line_to_mesh(mesh, {{x, y}, {x + rectangle_size, y}, {x + rectangle_size, y + rectangle_size}, {x, y + rectangle_size}}, 0xffffffff, true)
else
local v = {{-offset_r, -offset_r}, {offset_r, -offset_r}, {-offset_r, offset_r}}
local angle = math.pi / 2 * math.random(0, 3)
v = mgth.rotate_vertexes_around_z(v, angle)
for i=1,3 do
v[i][1] = v[i][1] + x + rectangle_size / 2
v[i][2] = v[i][2] + y + rectangle_size / 2
end
mh.add_line_to_mesh(mesh, v, 0xffffffff, true)
end
end
local x, y = 0, 0
while x < width do
add_figure(x, y)
x = x + rectangle_size + distance
end
while y < height + offset do
add_figure(x, y)
y = y + rectangle_size + distance
end
while x > 0 do
add_figure(x, y)
x = x - rectangle_size - distance
end
while y > 0 do
add_figure(x, y)
y = y - rectangle_size - distance
end
meshes = { mesh }local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local width = 140
local height = 60
rectangle_size = 10
distance = 5
offset = rectangle_size + distance
max_amount = 3
offset_x, offset_y = -width / 2 - rectangle_size, -height / 2 - rectangle_size - distance / 2
mesh = mh.new_mesh()
local function add_rectangle(x, y, dx, dy)
local x, y = x + offset_x, y + offset_y
mh.add_line_to_mesh(mesh, {{x, y}, {x + dx, y}, {x + dx, y + dy}, {x, y + dy}}, 0xffffffff, true)
end
local x, y = 0, 0
local function get_d(i)
return i * rectangle_size + (i - 1) * distance
end
while x < width do
local amount = math.random(1, max_amount)
local d = get_d(amount)
while x + d > width - offset and amount > 1 do
amount = amount - 1
d = get_d(amount)
end
add_rectangle(x, y, d, rectangle_size)
x = x + d + distance
end
while y < height + offset do
local amount = math.random(1, max_amount)
local d = get_d(amount)
while y + d > height - offset and amount > 1 do
amount = amount - 1
d = get_d(amount)
end
add_rectangle(x, y, rectangle_size, d)
y = y + d + distance
end
while x > 0 do
local amount = math.random(1, max_amount)
local d = -get_d(amount)
while x + d < offset and amount > 1 do
amount = amount - 1
d = -get_d(amount)
end
add_rectangle(x + rectangle_size, y, d, rectangle_size)
x = x + d - distance
end
while y > 0 do
local amount = math.random(1, max_amount)
local d = -get_d(amount)
while y + d < offset and amount > 1 do
amount = amount - 1
d = -get_d(amount)
end
add_rectangle(x, y + rectangle_size, rectangle_size, d)
y = y + d - distance
end
meshes = { mesh }local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local width = 140
local height = 60
s1 = 6
s2 = 3
b = 4
local mesh = mh.new_mesh()
cx, cy = width / 2, height / 2
b2 = b / 2
local function add_rhombus(c, x, y, s)
mh.add_line_to_mesh(mesh, {{x - s, y}, {x, y - s}, {x + s, y}, {x, y + s}}, c, true)
end
local x, y = 0, 0
local ix, iy = 0, 0
local max_x, max_y = 0, 0
local w = 0xffffffff
local w2 = 0xffffff60
while x < width do
add_rhombus(w, x, y, s1)
x = x + s1 * 2 + b
ix = ix + 1
end
max_x = x
while y < height do
add_rhombus(w, x, y, s1)
y = y + s1 * 2 + b
iy = iy + 1
end
max_y = y
while x > 0 do
add_rhombus(w, x, y, s1)
x = x - s1 * 2 - b
end
while y > 0 do
add_rhombus(w, x, y, s1)
y = y - s1 * 2 - b
end
for i = 0, ix - 1 do
add_rhombus(w2, s1 + b2 + i * (s1 * 2 + b), -s1, s2)
add_rhombus(w2, s1 + b2 + i * (s1 * 2 + b), max_y + s1, s2)
end
for i = 0, iy - 1 do
add_rhombus(w2, -s1, s1 + b2 + i * (s1 * 2 + b), s2)
add_rhombus(w2, max_x + s1, s1 + b2 + i * (s1 * 2 + b), s2)
end
for _, v in ipairs(mesh.vertexes) do
v[1], v[2] = v[1] - max_x / 2, v[2] - max_y / 2
end
meshes = {mesh}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local w = 140
local h = 60
local width = w
local height = h
local function make_top_era_rank_badge(color)
local mesh = mh.new_mesh()
local in_radius = 40
local out_radius = 50
local bumps = 30
local in_points = {}
local out_points = {}
local colors = {}
for i = 1, bumps do
local angle = ((math.pi * 2) / bumps) * i
local radius = i % 2 == 0 and in_radius or out_radius
table.insert(in_points, { math.cos(angle) * radius, math.sin(angle) * radius })
table.insert(out_points, { math.cos(angle) * (radius + 7.5), math.sin(angle) * (radius + 7.5) })
table.insert(colors, color)
end
mh.add_line_to_mesh(mesh, in_points, colors, true)
mh.add_line_to_mesh(mesh, out_points, colors, true)
return mesh
end
local function make_lower_era_rank_badge()
local mesh = mh.new_mesh()
local initial_radius = 45
local radius_bump = 1.5
local bumps = 20
local points = {}
local colors = {}
local tau = math.pi * 2
local step = 1 / 100
for i = 0, tau, step do
local radius = initial_radius + (math.cos(i * bumps) * radius_bump)
table.insert(points, { math.cos(i) * radius, math.sin(i) * radius })
table.insert(colors, 0xffffff90)
end
mh.add_line_to_mesh(mesh, points, colors, true)
return mesh
end
local function make_bottom_era_rank_badge()
local mesh = mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0,0,0}, 50, 30, 0xffffff90, 0)
return mesh
end
local function make_butterfly()
local mesh = mh.new_mesh()
local w2 = w/2-10
local h2 = h/2
local dw = 6
local dh = 6
local c = 0xffffffff
local f = 3
for i=0,2 do
dw = dw + f
dh = dh + f
local d = f * i
local vertexes = {{-w2-dw,-h2-dh},{0,-h2-d},{w2+dw,-h2-dh},{w2+d,0},{w2+dw,h2+dh},{0,h2+d},{-w2-dw,h2+dh},{-w2-d,0}}
local colors = {c,c,c,c,c,c,c,c}
c = c - 60
mh.add_line_to_mesh(mesh, vertexes, colors, true)
end
return mesh
end
local function make_fallback_badge()
local mesh = mh.new_mesh()
mh.add_horizontal_rectangle(mesh, { 0, 0, 0 }, w, h, 0xffffffff)
mh.add_horizontal_rectangle(mesh, { 0, 0, 0 }, w + 5, h + 5, 0xffffffa0)
mh.add_horizontal_rectangle(mesh, { 0, 0, 0 }, w + 10, h + 10, 0xffffff50)
return mesh
end
local function make_arrow_badge()
local m = mh.new_mesh()
local a = 7
local b = 5
local c = 5
local d = 15
local h = 6
local cx, cy = width / 2, height / 2
local d2 = d / 2
local c1 = 0xffffffff
local c2 = 0xffffff80
mh.add_line_to_mesh(m, {{-cx, -d2 - c}, {-cx, -cy + a}, {-cx + a, -cy}, {-d2 - c, -cy}}, c1)
mh.add_line_to_mesh(m, {{cx, -d2 - c}, {cx, -cy + a}, {cx - a, -cy}, {d2 + c, -cy}}, c1)
mh.add_line_to_mesh(m, {{-cx, d2 + c}, {-cx, cy - a}, {-cx + a, cy}, {-d2 - c, cy}}, c1)
mh.add_line_to_mesh(m, {{cx, d2 + c}, {cx, cy - a}, {cx - a, cy}, {d2 + c, cy}}, c1)
mh.add_line_to_mesh(m, {{-cx, -d2}, {-cx, d2}, {-cx + h, 0}}, c1, true)
mh.add_line_to_mesh(m, {{-d2, -cy}, {d2, -cy}, {0, -cy + h}}, c1, true)
mh.add_line_to_mesh(m, {{cx, -d2}, {cx, d2}, {cx - h, 0}}, c1, true)
mh.add_line_to_mesh(m, {{-d2, cy}, {d2, cy}, {0, cy - h}}, c1, true)
local o2 = 2
mh.add_line_to_mesh(m, {{-cx - b, -d2 - c}, {-cx - b, -cy + a - o2}, {-cx + a - o2, -cy - b}, {-d2 - c, -cy - b}}, c2)
mh.add_line_to_mesh(m, {{cx + b, -d2 - c}, {cx + b, -cy + a - o2}, {cx - a + o2, -cy - b}, {d2 + c, -cy - b}}, c2)
mh.add_line_to_mesh(m, {{-cx - b, d2 + c}, {-cx - b, cy - a + o2}, {-cx + a - o2, cy + b}, {-d2 - c, cy + b}}, c2)
mh.add_line_to_mesh(m, {{cx + b, d2 + c}, {cx + b, cy - a + o2}, {cx - a + o2, cy + b}, {d2 + c, cy + b}}, c2)
mh.add_line_to_mesh(m, {{-cx - b, -d2}, {-cx - b, d2}, {-cx - b - h, 0}}, c2, true)
mh.add_line_to_mesh(m, {{-d2, -cy - b}, {d2, -cy - b}, {0, -cy - b - h}}, c2, true)
mh.add_line_to_mesh(m, {{cx + b, -d2}, {cx + b, d2}, {cx + b + h, 0}}, c2, true)
mh.add_line_to_mesh(m, {{-d2, cy + b}, {d2, cy + b}, {0, cy + b + h}}, c2, true)
return m
end
meshes = {
make_top_era_rank_badge(0xffee41ff),
make_top_era_rank_badge(0xddddddff),
make_top_era_rank_badge(0xff9000ff),
make_lower_era_rank_badge(),
make_bottom_era_rank_badge(),
make_fallback_badge(),
make_butterfly(),
make_arrow_badge(),
local a=0xff4000ff
local b=0xff0000ff
local c=0xffaa00ff
local d=0x0040ffff
local e=0x0000ffff
local f=0x0080ffff
local g=0x00ff00ff
local h=0x00ff00c8
meshes = {
vertexes={{-6,0},{-12,0},{0,14},{12,0},{6,0},{6,-10},{-6,-10}},
segments={{6,5,4,3,2,1,0,6}},
colors={a,a,b,a,a,c,c}
vertexes={{6,0},{12,0},{0,-14},{-12,0},{-6,0},{-6,10},{6,10}},
segments={{6,5,4,3,2,1,0,6}},
colors={d,d,e,d,d,f,f}
vertexes={{-13,5},{13,5},{13,-5},{-13,-5}},
segments={{0,1},{2,3}},
colors={g,g,h,h}
local r1 = 10
local r2 = 8
local c1 = 0xffffffff
local c2 = 0xffffffa0
local h = require("/static/graphics/helpers/mesh_helpers.lua")
local m = h.new_mesh()
h.add_horizontal_regular_polygon_to_mesh(m, {0,0,0}, r1, 7, c1, 0)
for y = -0.95,0.95,0.38 do
local segment = {}
local x = math.sin(math.acos(y))
table.insert(segment, #m.vertexes)
table.insert(m.vertexes, {x * r2,y * r2})
table.insert(segment, #m.vertexes)
table.insert(m.vertexes, {-x * r2,y * r2})
table.insert(m.colors, c2)
table.insert(m.colors, c2)
table.insert(m.segments, segment)
end
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
m.vertexes = geometry.rotate_vertexes_around_z(m.vertexes, -3.14/4)
meshes = {
m,
local dx = 40
local dy = 30
local c = {0xffffff00,0xffffffff,0xffffff00}
meshes = {
vertexes={{0,-dy},{0,0},{-dx,0}},
segments={{0,1,2}},
colors = c,
vertexes={{dx,0},{0,0},{0,-dy}},
segments={{0,1,2}},
colors = c,
vertexes={{0,dy},{0,0},{dx,0}},
segments={{0,1,2}},
colors = c,
vertexes={{-dx,0},{0,0},{0,dy}},
segments={{0,1,2}},
colors = c,
local a=0xffffff64
local b=0xffffffff
local c=0xffffff50
meshes = {
vertexes={{0,-17},{-8,-17},{-4,-1},{10,7},{-4,15},{-4,-17},{-1,9},{-1,5},{4,7}},
segments={{5,4,3,2},{1,0},{6,7,8,6}},
colors={a,a,b,b,b,b,a,a,a}
vertexes={{0,-17},{-8,-17},{-4,4},{12,4},{-4,18},{-4,-17},{0,11},{0,8},{8,8},{12,15},{8,11},{-3,15},{-15,12}},
segments={{1,0},{7,6,10,8,7},{11,9,3,2},{5,4}},
colors={a,a,b,b,b,b,c,c,c,b,c,b,b}
meshes = {
vertexes={{0,6},{9,15},{15,9},{6,0},{15,-9},{9,-15},{0,-6},{-9,-15},{-15,-9},{-6,0},{-15,9},{-9,15}},
segments={{0,1,2,3,4,5,6,7,8,9,10,11,0}},
local a=0x88ff33ff
local b=0x33ffbbff
local c=0x33aaffff
local d=0x4444ffff
local e=0x8844ffff
local f=0xff44ffff
local g=0xaaff55ff
local h=0xffff00ff
local i=0xff9910ff
local j=0xff3030ff
meshes = {
vertexes={{38,60},{-14,-3},{-14,-16},{-7,-3},{-7,-16},{0,-3},{0,-16},{7,-3},{7,-16},{14,-3},{14,-16},{-16,16},{-16,3},{-9,16},{-9,3},{-2,16},{-2,3},{5,16},{5,3},{12,16},{12,3},{-16,-3},{-16,-16},{-9,-3},{-9,-16},{-2,-3},{-2,-16},{5,-3},{5,-16},{12,-3},{12,-16},{-14,16},{-14,3},{-7,16},{-7,3},{0,16},{0,3},{7,16},{7,3},{14,16},{14,3}},
segments={{40,39},{38,37},{36,35},{34,33},{32,31},{20,19},{18,17},{16,15},{14,13},{12,11},{21,22},{23,24},{25,26},{27,28},{29,30},{1,2},{3,4},{5,6},{7,8},{9,10}},
colors={a,b,b,c,c,d,d,e,e,f,f,a,a,g,g,g,h,i,i,j,j,b,b,c,c,d,d,e,e,f,f,a,a,g,g,g,h,i,i,j,j}
local c0 = 0xffffffff
meshes = {
vertexes = {{14,12},{14,-9},{-1,-9},{-9,-15},{-9,-9},{-14,-9},{-14,12}},
segments = {{6,5,4,3,2,1,0,6}},
colors = 0xffffffff
local a=0xffffffff
local b=0xffff00ff
meshes = {
vertexes={{6,-2},{10,-1},{15,1},{17,9},{14,12},{10,10},{10,11},{0,17},{-9,-17},{9,-17},{7,-14},{2,-13},{2,-6},{5,-3},{10,4},{11,17},{-11,17},{-10,4},{-5,-3},{-2,-6},{-2,-13},{-7,-14},{-10,10},{-14,12},{-17,9},{-15,1},{-10,-1},{-6,-2},{-2,10},{0,12},{2,10},{4,10},{2,7},{3,4},{0,5},{-3,4},{-2,7},{-4,10}},
segments={{6,6},{5,4,3,2,1,0},{9,10,11,12,13,14,15,7,16,17,18,19,20,21,8,9},{22,23,24,25,26,27},{28,29,30,31,32,33,34,35,36,37,28}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b}
meshes = {
vertexes={{5,10},{5,13},{3,15},{-3,15},{-5,13},{-5,10},{-4,-8},{-5,5},{0,-8},{0,5},{5,5},{-10,8},{-8,-11},{-6,-13},{6,-13},{8,-11},{10,8},{-14,9},{14,9},{4,-8}},
segments={{11,12,13,14,15,16},{17,18},{7,6},{8,9},{10,19},{5,4,3,2,1,0}},
local a=0xffffffff
local b=0xff3333ff
meshes = {
vertexes={{14,-8},{0,-15},{-14,-8},{-14,9},{0,16},{14,9},{0,3},{-9,4},{-9,1},{-4,-5},{-4,-8},{3,-7},{5,-8},{6,-2},{8,-3},{9,3},{11,2},{-1,11},{0,9}},
segments={{0,1,2,3,4,5,0},{5,6,3},{6,1},{7,8},{9,10},{11,12},{13,14},{15,16},{17,18}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function add(mesh, count, color, filled)
local center = {0, 18*(count-2.5),0}
mh.add_horizontal_rectangle(mesh, center, 12, 8, color - 0x90)
if filled == true then
mh.add_horizontal_rectangle(mesh, center, 8, 3, color)
end
end
function build(n, color)
m = mh.new_mesh()
for i=0,5 do
add(m, i, color, i < n)
end
return m
end
local m1 = build(1, 0x00ff00ff)
local m2 = build(2, 0x00ff00ff)
local m3 = build(3, 0xffff00ff)
local m4 = build(4, 0xffff00ff)
local m5 = build(5, 0xff0000ff)
local m6 = build(6, 0xff0000ff)
meshes = {m1, m2, m3, m4, m5, m6}
local a=0x7382d064
local b=0xffffffff
meshes = {
vertexes={{-57,48},{-30,21},{-33,14},{-57,38},{-35,6},{-57,28},{-37,-2},{-57,18},{-38,-11},{-57,8},{-5,-54},{-57,-2},{-15,-54},{-57,-12},{-25,-54},{-57,-22},{-35,-54},{-57,-32},{-46,-53},{-57,-42},{-36,5},{-38,-13},{-29,23},{-31,19},{-55,56},{-25,26},{18,-24},{-21,29},{-48,59},{-18,29},{15,23},{5,26},{-6,27},{-40,61},{-30,61},{5,26},{-20,61},{19,22},{-10,61},{57,-6},{0,61},{57,4},{10,61},{57,14},{20,61},{57,24},{30,61},{57,34},{40,61},{57,44},{-32,-21},{-18,-24},{15,-19},{30,-21},{-7,26},{-16,23},{-44,61},{-55,57},{-57,48},{-57,-42},{7,2},{7,-5},{13,-8},{18,-4},{17,3},{12,6},{-10,-16},{-18,-15},{-23,-13},{38,-14},{37,-2},{23,20},{57,-69},{57,47},{54,58},{43,61},{9,-16},{22,-14},{-22,21},{-18,27},{-13,30},{32,16},{28,24},{20,29},{12,30},{20,25},{-12,6},{-7,3},{-6,-4},{-11,-8},{-17,-5},{-17,2},{-14,-19},{-20,-17},{19,-17},{26,-41},{30,-54},{-44,-54},{-53,-51},{57,-16},{35,6},{57,-26},{38,-7},{-27,-22},{5,-54},{-17,-22},{15,-54},{-13,-16},{25,-54},{-3,-16},{28,-47},{7,-16},{57,-66},{23,-22},{57,-56},{31,-20},{57,-46},{37,-16},{57,-36}},
segments={{72,73,74,75,56,57,58,59,98,97,96,95,72},{70,69,53,26,52,94,77,76,66,67,68,93,92,51,50,21,20,23,22,27,80,79,78,55,54,31,30,71,85,84,83,82,81,70},{86,87,88,89,90,91,86},{60,65,64,63,62,61,60},{19,18},{17,16},{15,14},{13,12},{25,24},{0,1},{2,3},{4,5},{6,7},{8,9},{10,11},{28,29},{32,33},{34,35},{36,37},{38,39},{40,41},{42,43},{49,48},{47,46},{45,44},{103,104},{105,106},{107,108},{109,110},{111,112},{113,114},{115,116},{117,118},{102,101},{100,99}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,a,a,b,b,a,a,b,b,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a}
local a=0xffffffff
local b=0xaaffaaff
local c=0xffaa20ff
meshes = {
vertexes={{-28,16},{0,13},{-4,16},{22,8},{5,8},{22,-4},{5,-4},{-5,-4},{-22,-4},{-5,2},{-22,2},{22,2},{5,2},{-5,8},{-22,8},{32,-15},{-28,-11},{-4,-11},{0,-14},{4,-11},{28,-11},{28,16},{4,16},{-28,12},{-32,9},{-32,-15},{-7,-15},{-3,-18},{3,-18},{7,-15},{32,9},{28,12}},
segments={{0,16,17,18,19,20,21,22,1,2,0},{14,13},{10,9},{8,7},{4,3},{12,11},{6,5},{23,24,25,26,27,28,29,15,30,31}},
colors={a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,c,a,a,a,a,a,a,a,c,c,c,c,c,c,c,c,c}
local a=0xffffffff
local b=0x0040ffff
local c=0xffffff78
meshes = {
vertexes={{-9,24},{23,-25},{23,-21},{6,1},{6,21},{9,24},{6,26},{-6,26},{-6,21},{-23,-25},{-23,-21},{-6,1},{-20,-21},{18,-21},{10,-9},{-9,-9},{-11,-12},{11,-12},{13,-15},{-14,-15},{-16,-18},{16,-18},{5,4},{1,4},{5,10},{1,10},{5,16},{1,16}},
segments={{11,8,0,7,6,5,4,3,2,1,9,10,11},{14,15,16,17,18,19,20,21,13,12},{22,23},{24,25},{26,27}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,c,c,c,c,c,c}
vertexes={{-50,30},{50,-30},{50,30},{-50,-30}},
segments={{0,1},{2,3}},
meshes = {
vertexes = {{-2,6},{-14,1},{8,-6},{14,1},{2,6},{-5,3},{-5,-1},{-2,-4},{2,-4},{5,-1},{5,2},{-8,-6},{0,-8},{-7,8},{0,10},{7,8}, {-12,-11}, {12,11}},
segments = {{5,6,7,8,9,10,4,0,5},{3,2,12,11,1,13,14,15,3}, {16,17}},
vertexes = {{-2,6},{-14,1},{8,-6},{14,1},{2,6},{-5,3},{-5,-1},{-2,-4},{2,-4},{5,-1},{5,2},{-8,-6},{0,-8},{-7,8},{0,10},{7,8}},
segments = {{5,6,7,8,9,10,4,0,5},{3,2,12,11,1,13,14,15,3}},
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local mesh = mh.new_mesh()
local mesh2 = mh.new_mesh()
local in_radius = 12
local out_radius = 15
local bumps = 18
local in_points = {}
local out_points = {}
local colors = {}
local c = 0xa0ffa0ff
local c2 = 0x00ff00ff
for i = 1, bumps do
local angle = ((math.pi * 2) / bumps) * i
local radius = i % 2 == 0 and in_radius or out_radius
table.insert(in_points, { math.cos(angle) * radius, math.sin(angle) * radius })
table.insert(colors, c)
end
mh.add_line_to_mesh(mesh, in_points, colors, true)
mh.add_line_to_mesh(mesh, out_points, colors, true)
function add_check(m)
mh.add_line_to_mesh(m, {{-6,1,0},{0,-6,0},{10,10,0}}, {c2,c2,c2}, false)
end
add_check(mesh)
add_check(mesh2)
meshes = {
mesh,
mesh2
meshes = {
vertexes={{-11,-4},{15,-4},{15,4},{-11,4},{-15,-4},{-18,-4},{-15,4},{-18,4},{15,-12},{-18,12},{-15,12},{-11,12},{15,12},{-11,-12},{-15,-12},{-18,-12}},
segments={{9,10},{11,12},{7,6},{5,4},{3,2},{1,0},{15,14},{13,8}},
meshes = {
vertexes={{-10,15},{-10,-15},{2,15},{2,3},{-10,3},{-2,3},{-2,-2},{11,-2},{7,4},{11,10},{2,10}},
segments={{1,0,2,3,4},{5,6,7,8,9,10}},
meshes = {
vertexes={{-14,-2},{4,14},{8,15},{13,12},{16,8},{16,2},{14,-2},{0,-17},{0,11},{-4,14},{-8,15},{-13,12},{-16,8},{-16,2}},
segments={{13,0,7,6,5,4,3,2,1,8,9,10,11,12,13}},
meshes = {
vertexes={{17,11},{4,-18},{7,4},{12,14},{8,13},{3,9},{-5,10},{-5,-8},{-1,-4},{1,0},{7,-5},{-7,1},{0,5},{-4,-17},{20,7},{-8,14},{-12,15},{-17,12},{-20,8},{-20,2},{-18,-2},{18,-3},{20,1},{3,-9}},
segments={{5,2,9,10,23,1,21,22,14,0,3,4,5},{6,12,11,8,7,13,20,19,18,17,16,15,6}},
meshes = {
vertexes={{-3,16},{3,16},{3,10},{-3,10},{3,-16},{3,4},{-3,4},{-3,-16}},
segments={{7,6,5,4,7},{3,2,1,0,3}},
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
function createSinMesh()
local m = mh.new_mesh()
local v = {}
for x=-20,20,1 do
table.insert(v, {x, 10*math.sin(x / 3.0),0})
end
mh.add_line_to_mesh(m, v, nil, false)
return m
end
function ElispsisVertexes(x)
local v = {}
local count = 12
for i = 1,count,1 do
local angle = i * 6.1 / count
local sin,cos = math.sin(angle), math.cos(angle)
table.insert(v, {x + 6.0*cos, 12.0*sin,0})
print(#v)
end
return v
end
function createCircleMesh()
local m = mh.new_mesh()
mh.add_line_to_mesh(m, ElispsisVertexes(-9), nil, true)
mh.add_line_to_mesh(m, ElispsisVertexes(9), nil, true)
return m
end
function createTriangleMesh()
local m = mh.new_mesh()
local v = {}
local y = -10
for x = -25,25,10 do
table.insert(v, {x,y,0})
y = -y
end
mh.add_line_to_mesh(m, v, nil, false)
return m
end
function createChevrons()
local m = mh.new_mesh()
for x = -20,10,15 do
mh.add_line_to_mesh(m, {{x,8,0},{x+8,0,0},{x,-8,0}}, nil, false)
end
return m
end
function createSquares()
local m = mh.new_mesh()
for x = -10,10,20 do
mh.add_regular_polygon_to_mesh(m, {x,0,0}, {0,0,1}, 8, 4, nil, math.pi / 4)
end
return m
end
function createVice()
local m = mh.new_mesh()
for x = -20,20,3 do
local y = math.sin(x * 0.15) * 8
mh.add_line_to_mesh(m, {{x,y,0},{x,-y,0}}, nil, false)
end
return m
end
meshes = {
mh.new_mesh(),
createChevrons(),
createTriangleMesh(),
createSquares(),
createSinMesh(),
createCircleMesh(),
createVice(),
for i=1,7 do
mh.add_line_to_mesh(meshes[i], {{-25,0,0}, {-12.5,0,0}, {0,0,0}, {12.5,0,0}, {25,0,0}}, nil, false)
meshes[i].vertexes = geometry.rotate_vertexes_around_z(meshes[i].vertexes, math.tau / 8)
end
meshes = {
vertexes={{10,10},{-10,-10},{8,-2},{-2,18},{18,38},{28,38},{38,28},{38,18},{18,-2},{-2,8},{2,-8},{-8,2},{2,-18},{-18,-38},{-28,-38},{-38,-28},{-38,-18},{-18,2}},
segments={{11,10,12,13,14,15,16,17,11},{2,9,3,4,5,6,7,8,2},{1,0}},
local a=0xff0030ff
local b=0x00aaaaff
local c=0xffffffff
local d=0xff5080ff
local e=0x00ffffff
meshes = {
vertexes={{-311,14},{-311,107},{-221,107},{-221,67},{-235,53},{-290,53},{-290,14},{-215,107},{-215,14},{-129,14},{-129,36},{-193,36},{-193,50},{-129,50},{-129,68},{-194,68},{-194,83},{-128,83},{-128,107},{-119,106},{-90,13},{-65,13},{-59,29},{-55,13},{-33,13},{3,106},{-19,106},{-41,39},{-47,39},{-55,63},{-63,63},{-72,41},{-80,41},{-99,106},{-289,90},{-289,73},{-241,73},{-241,90},{84,89},{84,72},{36,72},{36,89},{226,105},{245,40},{253,40},{262,62},{270,62},{278,38},{284,38},{306,105},{328,105},{292,12},{270,12},{266,28},{260,12},{235,12},{206,105},{197,106},{197,82},{131,82},{131,67},{196,67},{196,49},{132,49},{132,35},{196,35},{196,13},{110,13},{110,106},{35,13},{35,52},{90,52},{104,66},{104,106},{14,106},{14,13},{80,-6},{80,-99},{166,-99},{166,-77},{102,-77},{102,-63},{166,-63},{166,-45},{101,-45},{101,-30},{167,-30},{167,-6},{-165,-6},{-165,-99},{-81,-99},{-81,-79},{-145,-79},{-145,-6},{-69,-6},{-69,-99},{-46,-99},{-46,-6},{-34,-6},{-10,-6},{13,-80},{25,-80},{45,-6},{67,-6},{38,-100},{-2,-100}},
segments={{0,1,2,3,4,5,6,0},{8,7,18,17,16,15,14,13,12,11,10,9,8},{19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,19},{34,35,36,37,34},{75,74,73,72,71,70,69,75},{68,67,66,65,64,63,62,61,60,59,58,57,68},{56,55,54,53,52,51,50,49,48,47,46,45,44,43,42,56},{41,40,39,38,41},{87,76,77,78,79,80,81,82,83,84,85,86,87},{88,89,90,91,92,93,88},{94,95,96,97,94},{98,99,100,101,102,103,104,105,98}},
colors={a,b,b,c,c,c,a,b,a,a,d,d,d,d,c,c,e,e,b,b,a,a,d,a,a,b,b,d,d,c,c,d,d,b,e,e,e,e,e,e,e,e,b,d,d,c,c,d,d,b,b,a,a,d,a,a,b,b,e,e,c,c,d,d,d,d,a,a,b,a,c,c,c,b,b,a,b,a,a,d,d,d,d,c,c,e,e,b,e,a,a,a,a,e,e,a,a,e,e,e,a,a,e,e,a,a}
meshes={{vertexes={{20.77,-3.964,9.371},{29.854,-3.964,9.371},{30.941,-1.141,9.371},{15.088,-1.141,9.371},{16.456,-2.824,9.371},{12.756,-12.469,9.371},{26.592,-12.469,9.371},{27.662,-9.663,9.371},{18.578,-9.663,9.371},{19.139,-8.208,9.371},{28.223,-8.208,9.371},{29.31,-5.402,9.371},{20.226,-5.402,9.371},{14.317,-1.141,9.371},{9.565,-1.141,9.371},{7.092,-7.559,9.371},{3.76,-9.646,9.371},{2.007,-7.559,9.371},{4.479,-1.141,9.371},{-2.289,-1.141,9.371},{-0.922,-2.824,9.371},{-3.289,-9.014,9.371},{-0.255,-12.469,9.371},{5.602,-12.469,9.371},{11.301,-9.014,9.371},{-8.462,-2.824,9.371},{-12.162,-12.469,9.371},{-7.41,-12.469,9.371},{-3.061,-1.141,9.371},{-9.83,-1.141,9.371},{-19.071,-1.141,9.371},{-25.84,-1.141,9.371},{-24.472,-2.824,9.371},{-28.172,-12.469,9.371},{-14.337,-12.469,9.371},{-13.267,-9.663,9.371},{-22.35,-9.663,9.371},{34.799,4.962,9.371},{55.316,4.962,9.371},{59.664,16.29,9.371},{54.912,16.29,9.371},{51.633,7.767,9.371},{48.494,7.767,9.371},{51.773,16.29,9.371},{47.021,16.29,9.371},{43.742,7.767,9.371},{40.621,7.767,9.371},{43.9,16.29,9.371},{37.131,16.29,9.371},{38.499,14.606,9.371},{26.189,13.466,9.371},{35.272,13.466,9.371},{36.359,16.29,9.371},{20.507,16.29,9.371},{21.875,14.606,9.371},{18.175,4.962,9.371},{32.01,4.962,9.371},{33.08,7.767,9.371},{23.997,7.767,9.371},{24.558,9.223,9.371},{33.641,9.223,9.371},{34.729,12.029,9.371},{25.645,12.029,9.371},{19.753,16.29,9.371},{3.147,16.29,9.371},{4.514,14.606,9.371},{0.814,4.962,9.371},{5.567,4.962,9.371},{6.952,8.592,9.371},{16.789,8.592,9.371},{8.828,13.466,9.371},{13.914,13.466,9.371},{13.124,11.397,9.371},{8.039,11.397,9.371},{-22.491,4.962,9.371},{-1.974,4.962,9.371},{2.375,16.29,9.371},{-2.377,16.29,9.371},{-5.656,7.767,9.371},{-8.795,7.767,9.371},{-5.516,16.29,9.371},{-10.268,16.29,9.371},{-13.547,7.767,9.371},{-16.669,7.767,9.371},{-13.39,16.29,9.371},{-20.159,16.29,9.371},{-18.791,14.606,9.371},{-31.101,13.466,9.371},{-22.017,13.466,9.371},{-20.93,16.29,9.371},{-36.782,16.29,9.371},{-35.415,14.606,9.371},{-39.115,4.962,9.371},{-25.279,4.962,9.371},{-24.209,7.767,9.371},{-33.293,7.767,9.371},{-32.732,9.223,9.371},{-23.648,9.223,9.371},{-22.561,12.029,9.371},{-31.644,12.029,9.371},{-37.536,16.29,9.371},{-54.143,16.29,9.371},{-52.775,14.606,9.371},{-56.475,4.962,9.371},{-51.723,4.962,9.371},{-50.338,8.592,9.371},{-40.5,8.592,9.371},{-48.461,13.466,9.371},{-43.376,13.466,9.371},{-44.165,11.397,9.371},{-49.25,11.397,9.371}},segments={{101,102,103,104,105,106,100,101},{107,108,109,110,107},{85,86,74,75,76,77,78,79,80,81,82,83,84,85},{64,65,66,67,68,69,63,64},{70,71,72,73,70},{53,54,55,56,57,58,59,60,61,62,50,51,52,53},{38,39,40,41,42,43,44,45,46,47,48,49,37,38},{31,32,33,34,35,36,30,31},{25,29,28,27,26,25},{19,20,21,22,23,24,13,14,15,16,17,18,19},{3,4,5,6,7,8,9,10,11,12,0,1,2,3},{87,88,89,90,91,92,93,94,95,96,97,98,99,87}}}}require("/static/graphics/ui/logo2.lua")
local colors_helpers = require("/static/graphics/helpers/color_helpers.lua")
local colors = {}
for i=1,#meshes[1].vertexes do
local y = meshes[1].vertexes[i][2]
local c = colors_helpers.make_color_with_hsv(y * 3 + 0, 1, 1, 255)
table.insert(colors, c)
end
meshes[1].colors = colorsmeshes={{vertexes={{7.747,4.068},{-4.338,4.068},{-3.344,2.844},{-3.663,2.015},{3.489,2.015},{3.094,0.97},{-4.071,0.97},{-6.047,-4.168},{4.547,-4.168},{5.325,-2.128},{-1.814,-2.128},{-1.406,-1.07},{5.771,-1.07},{5.561,2.954},{5.561,2.954}},segments={{0,1,2,3,4,5,6,7,8,9,10,11,12,0}}}}
local a=0x488fd3ff
local b=0xffffffff
meshes = {
vertexes={{-9,-3},{5,-12},{0,-12},{-22,5},{-5,23},{-8,1},{-3,1},{-8,6},{0,13},{-3,6},{22,11},{-6,9},{-14,-3},{-21,9},{-14,2},{-10,23},{7,16},{-1,24},{3,15},{-20,18},{-13,11},{-7,15},{-15,23},{-14,7},{-21,14},{-18,21},{-11,14},{-22,0},{-9,-13},{-4,-23},{-21,-6},{-9,-23},{-20,-12},{5,23},{22,6},{11,22},{2,14},{-4,9},{-2,14},{-5,16},{-11,15},{-3,8},{14,4},{21,-3},{14,-1},{20,-7},{0,-2},{10,-12},{-4,-18},{1,-23},{12,-4},{18,-10},{14,9},{22,1},{4,9},{8,5},{3,0},{14,-11},{12,15},{0,12},{-14,11},{-3,-1},{3,-1},{3,8},{4,9},{7,9},{8,8},{8,-4},{14,-4},{14,11},{-8,8},{5,16},{-14,-4},{-8,-4},{-7,9},{-1,-18},{-7,-17},{-10,-13},{-8,-12},{0,-12},{8,-12},{16,-11},{20,-8},{22,3},{22,10},{21,16},{-13,-4},{-5,-12},{3,5},{8,0},{1,-18},{6,-23},{8,-17},{8,-22},{-3,-24},{-14,-22},{-20,-15},{-22,1},{-21,15},{-19,20},{-2,24},{8,23},{16,21},{-15,23},{-29,53}},
segments={{32,31},{30,29},{27,28},{3,12},{13,14},{9,11},{7,6},{5,1},{0,2},{15,8},{4,18},{17,16},{33,34},{35,10},{21,22},{25,26},{20,19},{24,23},{42,43},{44,45},{46,47},{48,49},{50,51},{52,53},{54,55},{56,57},{86,87},{88,89},{90,91},{92,93,94,95,96,97,98,99,103,100,101,102,85,84,83,82,81,80,79,78,77,76,75,92},{73,72,60,40,39,38,59,36,71,58,69,68,67,66,65,64,63,62,61,41,37,74,70,73}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function NewMedal(radius, vertex_count)
local white = 0xffffffff
local mesh = mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0,0,-1}, radius, vertex_count, white, 0)
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0,0,0}, radius + 2, vertex_count, white, 0)
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0,0,1}, radius, vertex_count, white, 0)
mh.add_line_to_mesh(mesh, {{-2, -5}, {-2, 3}, {3, 3}, {3, -1}, {-1, -1}}, {white, white, white, white, white})
return mesh
end
function NewMilitaryMedal(offset_x, offset_y, scale)
local white = 0xffffffff
local mesh = mh.new_mesh()
local star_generator = function(radius, z)
return function(i)
local r = radius
if i % 2 == 0 then
r = radius * 0.5
end
r = r * scale
local angle = (i - 0.5) * 2 * math.pi / 10
return { offset_x + (math.cos(angle) * r), offset_y + (math.sin(angle) * r), 0}, white
end
end
mh.add_computed_segments_to_mesh(mesh, 10, star_generator(13, 0), true)
mh.add_computed_segments_to_mesh(mesh, 10, star_generator(4, 0), true)
return mesh
end
function NewSpeedrunMedal()
local mesh = require("/static/graphics/ui/speed_template.lua")[1]
for i = 1, #mesh.vertexes do
local x = mesh.vertexes[i][1] * 1.2
local y = mesh.vertexes[i][2] * 1.1
mesh.vertexes[i] = {x + 10, y + 10}
end
return mesh
endrequire("/static/graphics/ui/medal_generator.lua")
meshes = {}
table.insert(meshes, NewMedal(8,8))
table.insert(meshes, NewMedal(3,4))
table.insert(meshes, NewMilitaryMedal(0,0,0.8))
local a=0xffffff90
local b=0xffffffff
meshes = {
vertexes={{-2,-4},{-3,-2},{-12,-14},{3,-2},{2,-4},{2,-10},{-2,-10},{4,5},{4,11},{2,13},{-2,13},{-4,11},{-4,4},{9,6},{9,14},{5,18},{-5,18},{-9,14},{-9,5},{-12,5},{12,5},{12,-14},{-3,1},{3,1}},
segments={{2,21,20,19,2},{18,17,16,15,14,13},{12,11,10,9,8,7},{22,23,3,4,5,6,0,1,22}},
colors={a,a,b,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,a,a}
local x1 = 4
local x2 = 10
local y = 12
meshes = {
vertexes = {{x2, y}, {x1, y}, {x1, -y}, {x2, -y}, {-x2, y}, {-x1, y}, {-x1, -y}, {-x2, -y} },
segments = {{0,1,2,3,0}, {4,5,6,7,4} },
meshes = {
vertexes={{12,0},{-12,-13.8564},{-12,13.8564}},
segments = {{0,1,2,0}}
meshes = {
vertexes = {},
segments = {},
colors = {}
local offset = math.tau / 9
meshes[1].vertexes = {}
meshes[1].vertexes = {}
for i = 0, 8 do
local sin, cos = math.sin(i * offset - math.pi / 3), math.cos(i * offset - math.pi / 3)
table.insert(meshes[1].vertexes, { sin * 11, cos * 11 })
table.insert(meshes[1].colors, 0xffffffff)
end
local mesh_segments = {}
for i = 1, #meshes[1].vertexes do
table.insert(mesh_segments, i - 1)
end
meshes[1].segments = { mesh_segments }
local firstv = meshes[1].vertexes[1]
table.insert(meshes[1].vertexes, { firstv[1] + 6, firstv[2] })
table.insert(meshes[1].vertexes, { firstv[1], firstv[2] + 6 })
table.insert(meshes[1].colors, 0xffffffff)
table.insert(meshes[1].colors, 0xffffffff)
table.insert(meshes[1].segments, { 9, 0, 10 })
table.insert(meshes[1].vertexes, { -1.5, 2 })
table.insert(meshes[1].vertexes, { -1.5, -2 })
table.insert(meshes[1].vertexes, { 2.5, 0 })
table.insert(meshes[1].colors, 0xff0000ff)
table.insert(meshes[1].colors, 0xff0000ff)
table.insert(meshes[1].colors, 0xff0000ff)
table.insert(meshes[1].segments, { 11, 12, 13, 11 })
local w = 4
local W = 14
meshes = {
vertexes = {{W,-w},{W,w},{w,w},{w,W},{-w,W},{-w,w},{-W,w},{-W,-w},{-w,-w},{-w,-W},{w,-W},{w,-w}},
segments = {{0,1,2,3,4,5,6,7,8,9,10,11,0}},
colors = 0xffffffff
local w = 0xffffffff
local g = 0xffee41ff
local s = 0xddddddff
local b = 0xff9000ff
meshes={
vertexes={
colors={
w,w,w,w,w,w,w,w,w,w,
s,s,s,s,s,s,
g,g,g,g,
b,b,b,b,b,b
segments={
meshes = {
vertexes={{-14,0},{8,-50},{14,-50},{2,0},{14,50},{8,50}},
segments={{5,4,3,2,1,0,5}},
local a=0xffaa30ff
local b=0x10ff10ff
local c=0xffffffff
meshes = {
vertexes={{10,15},{10,10},{-10,10},{-10,15},{16,-20},{16,16},{4,16},{4,20},{0,21},{-4,20},{-4,16},{-16,16},{-16,-20},{10,7},{5,1},{2,4},{-12,2},{-2,2},{-12,-6},{-2,-6},{-12,-14},{-2,-14},{2,-12},{5,-15},{10,-9},{10,-1},{5,-7},{2,-4}},
segments={{16,17},{18,19},{20,21},{22,23,24},{25,26,27},{13,14,15},{12,11,10,9,8,7,6,5,4,12},{3,2,1,0}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,c,c,c,c,c,c,b,b,b,b,b,b}
local a=0xffffffff
local b=0xff3500ff
meshes = {
vertexes={{-33,-48},{-46,-35},{-56,-18},{-60,0},{-58,19},{-51,35},{-38,49},{-19,61},{0,63},{0,-56},{15,-55},{33,-48},{46,-35},{56,-18},{60,0},{58,19},{51,35},{38,49},{19,61},{-15,-55},{-8,-25},{-16,-22},{-18,-21},{0,-26},{2,-26},{8,-25},{16,-22},{18,-21},{-2,-26},{18,2},{22,-2},{20,-9},{15,-12},{11,-9},{8,-4},{13,2},{-18,2},{-22,-2},{-20,-9},{-15,-12},{-11,-9},{-8,-4},{-13,2},{-6,-36},{-17,-34},{-27,-29},{-34,-22},{-38,-14},{-38,-7},{-43,-4},{-44,4},{-40,10},{-34,11},{-27,8},{-19,13},{-11,16},{-2,16},{3,42},{22,39},{24,42},{29,42},{34,38},{33,32},{27,29},{22,31},{21,35},{6,38},{1,18},{3,16},{11,15},{19,13},{28,8},{33,11},{39,10},{43,5},{43,-1},{38,-6},{39,-10},{37,-19},{28,-28},{18,-33},{8,-36},{0,-36},{-27,-29},{-39,-41},{-45,-37},{-32,-24},{-38,-10},{-52,-24},{-56,-18},{-42,-4},{-36,-18},{-48,-30},{4,62},{-59,-1},{-59,9},{-6,62},{-13,-35},{-28,-50},{-35,-47},{-20,-32},{-4,-36},{-21,-53},{-13,-55},{6,-36},{14,62},{-58,-10},{59,-3},{7,-55},{-4,-56},{19,-33},{57,-15},{19,-53},{43,1},{58,16},{-17,61},{-57,21},{2,20},{18,36},{38,-14},{59,7},{41,9},{56,24},{32,10},{53,31},{40,48},{32,40},{28,56},{12,40},{7,15},{23,31},{23,11},{49,37},{16,14},{45,43},{-29,9},{22,60},{21,39},{34,52},{-13,15},{1,29}},
segments={{82,81,80,79,78,77,76,75,74,73,72,71,70,69,68,67,66,65,64,63,62,61,60,59,58,57,56,55,54,53,52,51,50,49,48,47,46,45,44,43,82},{42,41,40,39,38,37,36,42},{35,29,30,31,32,33,34,35},{27,26,25,24,23,28,20,21,22},{19,0,1,2,3,4,5,6,7,8,18,17,16,15,14,13,12,11,10,9,19},{114,113},{112,111},{108,107},{110,109},{104,103},{102,101},{98,97},{100,99},{116,115},{84,83},{86,85},{92,91},{88,87},{90,89},{106,105},{94,93},{96,95},{120,119},{122,121},{124,123},{130,129},{132,131},{134,133},{136,135},{138,137},{140,139},{126,125},{128,127},{118,117}},
colors={a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b,b}
meshes={{vertexes={{-0.277,0.525},{-0.588,0.214},{-0.588,-0.225},{-0.277,-0.536},{0.162,-0.536},{0.162,0.525},{-0.423,0.878},{-0.941,0.36},{-0.941,-0.372},{-0.423,-0.89},{0.309,-0.89},{0.827,-0.372},{0.327,-0.372},{0.309,0.878},{0.193,-0.006},{0.943,-0.006},{0.943,0.744},{0.443,0.244},{0.693,0.494}},segments={{1,0,5,17,14,15,16,18,13,6,7,8,9,10,11,12,4,3,2,1}}}}
for _, point in ipairs(meshes[1].vertexes) do
point[1], point[2] = point[1] * 18, point[2] * 18
end
local a=0xffffffff
local b=0x00ff00ff
meshes = {
vertexes={{3,18},{3,6},{8,6},{0,-3},{-8,6},{-3,6},{-3,18},{9,-9},{-9,-9},{13,-7},{13,-15},{-13,-15},{-13,-7}},
segments={{12,11,10,9},{8,7},{6,5,4,3,2,1,0,6}},
colors={a,a,a,a,a,a,a,b,b,a,a,a,a}
vertexes={{3,-7},{3,5},{8,5},{0,14},{-8,5},{-3,5},{-3,-7},{9,18},{-9,18},{13,-7},{13,-15},{-13,-15},{-13,-7}},
segments={{12,11,10,9},{8,7},{0,1,2,3,4,5,6,0}},
colors={a,a,a,a,a,a,a,b,b,a,a,a,a}
meshes = {
vertexes={{5,-5},{-5,0},{5,5}},
segments={{0,1,2,0}},
vertexes={{-5,-5},{5,0},{-5,5}},
segments={{0,1,2,0}},
local c0 = 0xffffffff
meshes = {
vertexes = {{8,-7},{2,-15},{2,15},{-11,5},{-18,5},{-18,-5},{-11,-5},{8,7},{22,-7},{22,7}},
segments = {{6,5,4,3,2,1,6},{7,8},{9,0}},
colors = 0xffffffff
local c0 = 0xffffffff
meshes = {
vertexes = {{6,-6},{2,-15},{2,15},{-11,5},{-18,5},{-18,-5},{-11,-5},{16,13},{20,4},{20,-4},{16,-13},{11,10},{14,3},{14,-3},{11,-10},{6,6},{8,3},{8,-3}},
segments = {{6,5,4,3,2,1,6},{7,8,9,10},{11,12,13,14},{15,16,17,0}},
colors = 0xffffffff
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
vertexes = {},
segments = {},
colors = {}
function AddGearToMesh(mesh, center, inner_radius, outer_radius, number_of_teeth, teeth_base_width, teeth_top_width, color)
local number_of_points = 4 * number_of_teeth
local angle_between_teeth = 2 * math.pi / number_of_teeth
local inner_perimeter = 2 * math.pi * inner_radius
local outer_perimeter = 2 * math.pi * outer_radius
local base_angle = 2 * math.pi * teeth_base_width / inner_perimeter
local top_angle = 2 * math.pi * teeth_top_width / outer_perimeter
local compute_vertex = function(i)
local teeth_number = math.floor(i / 4)
local index_in_teeth = i % 4
local angle = teeth_number * angle_between_teeth
local radius = inner_radius
if index_in_teeth == 0 then
angle = angle - (base_angle / 2)
end
if index_in_teeth == 1 then
angle = angle - (top_angle / 2)
radius = outer_radius
end
if index_in_teeth == 2 then
angle = angle + (top_angle / 2)
radius = outer_radius
end
if index_in_teeth == 3 then
angle = angle + (base_angle / 2)
end
return {center[1] + math.cos(angle) * radius, center[2] + math.sin(angle) * radius, center[3]}, color
end
mh.add_computed_segments_to_mesh(mesh, number_of_points, compute_vertex, true)
mh.add_horizontal_regular_polygon_to_mesh(mesh, center, inner_radius / 2, number_of_teeth, 0xffffffaa, 0)
end
local number_of_teeth = 7
AddGearToMesh(meshes[1], {0, 0, 0}, 16, 20, number_of_teeth, 9, 7, 0xffffffff)
meshes={{vertexes={{-18,10.392},{-18,-10.392},{-3,10.392},{-3,-10.392},{12,-10.392},{18,-10.392},{12,10.392},{18,10.392},{-3,-1.732},{12,1.732},{12,-1.732},{-3,1.732}},segments={{1,0,11,2,9,6,7,5,4,10,3,8,1}}}}meshes = require("/static/graphics/ui/speed_template.lua")
local c = 0xffffffff
meshes[1].colors = {c,c,c,c,c,c,c}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {0,0,0}, 11, 8, 0xffffff30, 0)
return {
vertexes={{-5,-3},{-1,-3},{-1,-11},{6,3},{1,3},{4,12},{-1,12}},
segments={{6,5,4,3,2,1,0,6}},
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local radius = 30
function AddCircleAtLattitude(mesh, angle, color)
local sin, cos = math.sincos(angle)
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0, 0, cos * radius}, sin * radius, 6, color, 0)
end
function MakeMesh(i)
local mesh = mh.new_mesh()
i = i - 1
AddCircleAtLattitude(mesh, 3.141 * i / 13, 0xffffff60)
i = i + 1;
AddCircleAtLattitude(mesh, 3.141 * i / 13, 0xffffffff)
i = i + 1;
AddCircleAtLattitude(mesh, 3.141 * i / 13, 0xffffff60)
for k = 0, 3.1415, 3.1415 / 6 do
mh.add_vertical_regular_polygon_to_mesh(mesh, {0, 0, 0}, radius, 10, 0xffffff10, k)
end
return mesh
end
meshes = {
for i=1,11 do
table.insert(meshes, MakeMesh(i))
endfunction addRectangle(v, x, h)
local x1 = x - 4
local y1 = -16
local x2 = x + 4
local y2 = y1 + h
table.insert(v, {x1, y1})
table.insert(v, {x1, y2})
table.insert(v, {x2, y2})
table.insert(v, {x2, y1})
end
local v = {}
local heights = {13,22,30}
local i0 = math.random(0,2)
if math.random(0,1) == 0 then
i1 = (i0+1) % 3
i2 = (i0+2) % 3
else
i1 = (i0+2) % 3
i2 = (i0+1) % 3
end
addRectangle(v, -13, heights[1+i0])
addRectangle(v, 0, heights[1+i1])
addRectangle(v, 13, heights[1+i2])
meshes = {
vertexes = v,
segments = {{0,1,2,3,0},{4,5,6,7,4},{8,9,10,11,8}}
}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local cross = mh.new_mesh()
local check = mh.new_mesh()
local c = 0xff0000ff
local c2 = 0x00ff00ff
mh.add_line_to_mesh(cross, {{-10,10,0},{10,-10,0}}, {c,c}, false)
mh.add_line_to_mesh(cross, {{-10,-10,0},{10,10,0}}, {c,c}, false)
mh.add_line_to_mesh(check, {{-6,1,0},{0,-6,0},{10,10,0}}, {c2,c2,c2}, false)
meshes = {
cross, check
local c0 = 0xffffff46
local c1 = 0xffffff9b
local c2 = 0xffffffff
meshes = {
vertexes = {{-13,-11},{-17,-15},{-13,-19},{-9,-15},{-8,-7},{-1,-14},{6,-7},{-1,0},{12,13},{16,9},{20,13},{16,17},{-23,-21},{-23,-25},{-19,-25},{-19,-21},{6,3},{11,3},{11,8},{6,8},},
segments = {{0,1,2,3,0,},{7,4,5,6,7,},{11,8,9,10,11,},{12,13,14,15,12,},{19,16,17,18,19,},},
colors = {c0,c0,c0,c0,c1,c1,c1,c1,c2,c2,c2,c2,c0,c0,c0,c0,c2,c2,c2,c2,},
local a=0xffffff9b
local b=0xffffff37
local c=0xffffff64
local d=0xffffff00
local e=0xffffffc8
local f=0xffffffff
meshes = {
vertexes={{2,-3},{-6,-17},{-11,-19},{-2,-12},{1,-7},{-15,-21},{3,1},{4,6},{6,11},{9,15},{15,18},{-4,4},{-13,-10},{-17,-13},{-8,-6},{-5,-1},{-22,-14},{-3,8},{-2,13},{0,17},{3,21},{8,24}},
segments={{0,4,3,1,2,5},{0,6,7,8,9,10},{21,20,19,18,17,11,15,14,12,13,16}},
colors={a,b,b,c,c,d,a,e,e,f,f,a,b,b,c,c,d,a,e,e,f,f}
local a=0xffffff9b
local b=0xffffffff
local c=0xffffffc8
local d=0xffffff37
local e=0xffffff64
local f=0xffffff00
meshes = {
vertexes={{3,-4},{5,14},{5,19},{4,3},{-1,8},{12,26},{6,10},{-4,-22},{-14,-11},{-5,-10},{-8,-4},{-18,-25}},
segments={{5,2,1,6,4,3,0,10,9,8,7,11}},
colors={a,b,b,a,c,b,c,d,e,e,e,f}
local a=0xffffff9b
local b=0xffffff37
local c=0xffffff64
local d=0xffffff00
local e=0xffffffc8
local f=0xffffffff
meshes = {
vertexes={{-2,-1},{-12,-18},{-18,-22},{-6,-13},{-3,-6},{-23,-23},{-1,4},{1,10},{3,16},{7,21},{14,25}},
segments={{0,4,3,1,2,5},{0,6,7,8,9,10}},
colors={a,b,b,c,c,d,a,e,e,f,f}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
require("/static/graphics/player_ships/trails/radioactive.lua")
radioactive = meshes[1]
require("/static/graphics/player_ships/trails/smiley.lua")
smiley = meshes[1]
require("/static/graphics/player_ships/trails/heart.lua")
heart = meshes[1]
local gh = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local scale = 0.75
heart.vertexes = gh.apply_matrix_transformation_to_vertexes({{0, scale, 0}, {-scale, 0, 0}, {0, 0, 1}}, heart.vertexes)
require("/static/graphics/player_ships/trails/peace.lua")
peace = meshes[1]
require("/static/graphics/player_ships/trails/star.lua")
star = meshes[1]
require("/static/graphics/player_ships/trails/cool_s.lua")
local cool_s = meshes[1]
function makeDNAMesh()
local m = mh.new_mesh()
local angle = 0
local v = {}
local v2 = {}
local c = {}
local r = 1
for x = -20,20,5 do
local sin,cos = math.sincos(angle)
local y = cos * 10
table.insert(v, {x,y})
table.insert(v2, {x,-y})
table.insert(c, 0xffffffff)
angle = angle + 0.8
end
mh.add_line_to_mesh(m, v, c, false)
mh.add_line_to_mesh(m, v2, c, false)
m.vertexes = gh.rotate_vertexes_around_z(m.vertexes, math.tau / 8)
return m
end
local dna = makeDNAMesh()
function makeGrid(n)
local m = mh.new_mesh()
local r = 6
mh.add_horizontal_regular_polygon_to_mesh(m, {-12,-12,0}, r - 2, n, 0xffffffff, 3.1415 / 4)
mh.add_horizontal_regular_polygon_to_mesh(m, {12,12,0}, r + 2, n, 0xffffffff, 3.1415 / 4)
mh.add_horizontal_regular_polygon_to_mesh(m, {-12,12,0}, r, n, 0xffffffff, 3.1415 / 4)
return m
end
function makeDivergence()
local m = mh.new_mesh()
local angle = 0
local v = {}
local c = {}
local alpha = 255
for x = 30,-25,-1.1 do
local sin = -math.cos(angle)
local y = sin * (30 - x) * 0.3
table.insert(v, {x,y})
table.insert(c, 0xffffff00 + alpha)
alpha = alpha - 5
angle = angle + 0.3
end
mh.add_line_to_mesh(m, v, c, false)
m.vertexes = gh.rotate_vertexes_around_z(m.vertexes, math.tau / 8)
return m
end
function makeZigZapPattern()
local m = mh.new_mesh()
local v = {}
local v2 = {}
local c = {}
local alpha = 255
local xx = 0
local amplitude = 2
for x = 25,-25,-10 do
xx = xx + 1
local y = amplitude
amplitude = amplitude + 1
if xx % 2 == 0 then
y = - y
end
table.insert(v, {x,7 + y})
table.insert(v2, {x,-7 +y})
table.insert(c, 0xffffff00 + alpha)
alpha = alpha - 50
end
mh.add_line_to_mesh(m, v, c, false)
mh.add_line_to_mesh(m, v2, c, false)
m.vertexes = gh.rotate_vertexes_around_z(m.vertexes, math.tau / 8)
return m
end
function makeWovenPattern()
local m = mh.new_mesh()
local v = {}
local v2 = {}
local c = {}
local alpha = 255
local xx = 0
local amplitude = 2
local factor = {1,1,-1, 1, 1, 1, -1, 1,}
for x = 25,-30,-6 do
local y = amplitude * factor[1 + (xx % #factor)]
xx = xx + 1
amplitude = amplitude + 1
table.insert(v, {x, y})
table.insert(v2, {x, -y})
table.insert(c, 0xffffff00 + alpha)
alpha = alpha - 25
end
mh.add_line_to_mesh(m, v, c, false)
mh.add_line_to_mesh(m, v2, c, false)
m.vertexes = gh.rotate_vertexes_around_z(m.vertexes, math.tau / 8)
return m
end
meshes = {heart, star, peace, radioactive, smiley, cool_s, dna, makeGrid(4), makeGrid(12), makeDivergence(), makeZigZapPattern(), makeWovenPattern() }
local a=0xffffff9b
local b=0xffffffff
local c=0xffffff1e
local d=0xffffff46
meshes = {
vertexes={{13,10},{11,20},{7,14},{17,16},{-18,-29},{-24,-19},{-26,-27},{-16,-21},{17,21},{27,31},{27,21},{17,31},{-6,6},{8,-2},{-3,-5},{5,9},{-4,-11},{-18,-11},{-11,-18},{-11,-4}},
segments={{19,18},{17,16},{12,13},{14,15},{11,10},{9,8},{7,6},{5,4},{3,2},{1,0}},
colors={a,b,a,b,c,d,c,d,b,b,b,b,a,a,a,a,d,d,d,d}
meshes = {
vertexes={{4,25,10},{4,-5,10},{-19,-5,10},{-26,25,10},{26,25,10},{-16,5,10},{-16,25,10},{-40,30},{-40,-30},{-30,-40},{30,-40},{-30,40},{30,40},{40,30},{40,-30},{-6,5,10},{16,-5,10},{26,-5,10},{-6,25,10},{16,25,10},{-23,-15,5},{-30,-15,5},{-30,-25,5},{-23,-25,5},{-17,-25,5},{-17,-15,5},{-10,-15,5},{-10,-25,5},{-4,-14,5},{-4,-25,5},{4,-25,5},{9,-25,5},{9,-15,5},{16,-15,5},{16,-25,5},{23,-26,5},{23,-15,5},{30,-15,5},{30,-19,5},{24,-19,5},{-26,2,10},{23,-19,5},{30,-23,5},{30,-26,5}},
segments={{10,14,13,12,11,7,8,9,10},{4,19,16,17,4},{23,22,21,20},{24,25,26,27,24},{30,29,28},{31,32,33,34,31},{35,36,37,38,39},{3,6,5,15,18,0,1,2,40,3},{41,42,43}},
vertexes={{32,4},{32,-3},{-41,-10},{-30,-25,5},{30,-15,5},{16,25,10},{41,25},{24,-19,5},{30,39},{-41,-3},{-23,-25,5},{23,-19,5},{-26,2,10},{38,32},{32,-38},{-38,32},{41,-3},{16,-25,5},{-30,39},{-4,-25,5},{30,-19,5},{26,25,10},{-41,-17},{35,-24},{-32,-38},{4,25,10},{32,25},{-32,25},{-23,-15,5},{41,-10},{23,-15,5},{41,-24},{16,-15,5},{4,-5,10},{-35,-24},{9,-15,5},{-17,-25,5},{-17,-15,5},{41,11},{9,-25,5},{-30,-15,5},{41,18},{-6,5,10},{-10,-25,5},{-41,11},{-32,11},{-41,4},{-32,4},{41,4},{4,-25,5},{30,-26,5},{30,-23,5},{-39,-31},{26,-5,10},{-16,25,10},{-19,-5,10},{-32,18},{35,-17},{39,-31},{-35,-17},{41,-17},{23,-26,5},{-16,5,10},{16,-5,10},{-41,25},{-4,-14,5},{-32,-3},{32,11},{-41,18},{-10,-15,5},{-6,25,10},{32,18},{-26,25,10},{-41,-24}},
segments={{45,44},{47,46},{61,30,4,20,7},{11,51,50},{64,27},{68,56},{39,35,32,17,39},{21,5,63,53,21},{66,9},{52,58},{57,60},{23,31},{2,29},{36,37,69,43,36},{65,19,49},{67,38},{0,48},{28,40,3,10},{26,6},{71,41},{1,16},{24,14},{73,34},{59,22},{15,13},{18,8},{72,12,55,33,25,70,42,62,54,72}},
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
mh.new_mesh(), mh.new_mesh(), mh.new_mesh()
local colors = {0xffffff10, 0xffffff10, 0xffffff10}
local r = 180
local r2 = 188
for i=0,19 do
local vertexes = {}
local angle = 3.1415 * 2 * i / 6
local sin_angle, cos_angle = math.sincos(angle)
local sin_angle2, cos_angle2 = math.sincos(angle+0.1)
local sin_angle3, cos_angle3 = math.sincos(angle-0.1)
table.insert(vertexes, {sin_angle2 * r, cos_angle2 * r, 0})
table.insert(vertexes, {sin_angle * r2, cos_angle * r2, 0})
table.insert(vertexes, {sin_angle3 * r, cos_angle3 * r, 0})
mh.add_line_to_mesh(meshes[1], vertexes, colors, false)
end
local vertexes = {}
local colors = {}
local r = 150
for i=0,19 do
local angle = 3.1415 * 2 * i / 20
local sin_angle, cos_angle = math.sincos(angle)
local sin_angle2, cos_angle2 = math.sincos(angle+0.04)
table.insert(vertexes, {sin_angle * r, cos_angle * r, 0})
table.insert(vertexes, {sin_angle2 * r, cos_angle2 * r, 0})
table.insert(colors, 0xffffff40)
table.insert(colors, 0xffffff40)
end
mh.add_segments_to_mesh(meshes[2], vertexes, colors)
mh.add_horizontal_regular_polygon_to_mesh(meshes[3], {0, 0, 0}, 200, 8, 0xffffff80, 0)
meshes = {
vertexes={{0,10},{-6,4},{0,10},{0,-3},{6,4},{9,-3},{9,-8},{-9,-8},{-9,-3}},
segments={{8,7,6,5},{3,2},{1,0,4}},
meshes={{vertexes={{-10,-10},{10,-10},{-10,10},{-1.6,10},{10,-1.6},{9.8,2.4,0.5},{9.8,9.9,0.5},{-2,-2},{2.4,9.9,0.5}},segments={{3,2,0,1,4},{8,6,5},{7,6}},colors={'0xffffff88','0xffffff88','0xffffff88','0xffffff88','0xffffff88','0xffffffff','0xffffffff','0xffffffff','0xffffffff'}}}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local mesh = mh.new_mesh()
local factor = 0.8
local radius = 30*factor
local color = 0xaaccffff
local sides = 16
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1,0,0}, radius, sides, color, 0)
local mat = geometry.get_rotation_matrix(3.1415 / 3, 0, 1, 0)
mesh.vertexes = geometry.apply_matrix_transformation_to_vertexes(mat, mesh.vertexes)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1,0,0}, radius, sides, color, 0)
local mat = geometry.get_rotation_matrix(3.1415 / 3, 0, 1, 0)
mesh.vertexes = geometry.apply_matrix_transformation_to_vertexes(mat, mesh.vertexes)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {0,1,0}, radius, sides, color, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, 0, 0}, {1,0,0}, radius, sides, color, 0)
local dy = 16*factor
local r2 = 24*factor
mh.add_regular_polygon_to_mesh(mesh, {0, dy, 0}, {0,1,0}, r2, sides, color, 0)
mh.add_regular_polygon_to_mesh(mesh, {0, -dy, 0}, {0,1,0}, r2, sides, color, 0)
meshes = {
mesh
local a=0xff0050ff
local b=0xffffffff
local c=0xffaa00ff
local d=0xffffff64
meshes = {
vertexes={{22,14},{20,11},{16,15},{19,17},{11,18},{-13,18},{-13,-15},{14,13},{2,1},{0,-5},{6,-3},{18,9},{11,-2},{11,-15},{-9,11},{7,11},{-9,3},{0,3},{-3,-6},{-9,-6},{11,14}},
segments={{11,10,9,8,7,11},{3,2,1,0,3},{12,13,6,5,4,20},{14,15},{16,17},{18,19}},
colors={a,a,a,a,b,b,b,c,c,c,c,c,b,b,d,d,d,d,d,d,b}
local a=0xffffff32
local b=0xffffffff
meshes = {
vertexes={{140,25},{140,30},{120,30},{80,20},{120,22},{40,22},{100,25},{100,30},{60,25},{0,7},{160,14},{60,31},{20,25},{80,30},{40,30},{20,30},{0,14},{0,30},{160,30},{166,7},{166,37},{0,37}},
segments={{17,18,10,16,17},{13,3},{2,4},{14,5},{15,12},{11,8},{7,6},{1,0},{9,19,20,21}},
colors={a,a,a,a,a,a,a,a,a,a,b,a,a,a,a,a,b,b,b,a,a,a}
vertexes={{0,26},{159,26},{159,22},{0,22},{0,18},{159,18}},
segments={{0,1},{2,3},{4,5}},
local a=0xff0000ff
local b=0xffffffff
meshes = {
vertexes={{-23,11},{-24,0},{-20,15},{-14,16},{23,-11},{-23,-11},{-20,-15},{-14,-16},{24,0},{-6,9},{-6,-7},{9,0},{0,17},{14,16},{20,15},{23,11},{0,-17},{14,-16},{20,-15},{-17,15},{-6,4},{5,3},{-8,16},{-6,-1},{-21,14},{-13,16},{-4,7},{-24,2},{-6,-16},{-11,-16},{-24,-3},{-16,-16},{-23,-9},{12,16},{24,4},{18,15},{23,10},{9,-16},{-1,-6},{-4,17},{23,-10},{1,17},{24,-6},{6,17},{24,-1},{2,-4},{14,-16},{5,-2},{18,-15},{8,0},{22,-14},{-23,6},{-1,-16},{-23,11},{4,-16}},
segments={{9,10,11,9},{18,4,8,15,14,13,12,3,2,0,1,5,6,7,16,17,18},{32,31},{30,29},{27,28},{51,52},{53,54},{38,37},{45,46},{47,48},{49,50},{39,40},{41,42},{43,44},{33,34},{35,36},{21,22},{26,25},{20,19},{24,23}},
colors={a,a,a,a,a,a,a,a,a,b,b,b,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local fmh = require("/static/graphics/helpers/filled_mesh_helpers.lua")
meshes = {mh.new_mesh()}
local number_of_points = 30
local radius = 110
fmh.add_filled_circle_to_mesh(
meshes[1], {0, 0, 0}, 100, 80, number_of_points, 0x000000ff, 0x00000055)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
require("/static/levels/helpers/vec3.lua")
function AddTriangle(mesh, a, b, c, percentage)
local center = (a + b + c) / 3
local dA = a - center
local dB = b - center
local dC = c - center
if false then
local loop = {}
table.insert(loop, #mesh.vertexes)
table.insert(loop, #mesh.vertexes + 1)
table.insert(loop, #mesh.vertexes + 2)
table.insert(loop, #mesh.vertexes)
table.insert(mesh.segments, loop)
else
local segment1 = {#mesh.vertexes, #mesh.vertexes + 1}
local segment2 = {#mesh.vertexes + 1, #mesh.vertexes + 2}
local segment3 = {#mesh.vertexes + 2, #mesh.vertexes}
table.insert(mesh.segments, segment1)
table.insert(mesh.segments, segment2)
table.insert(mesh.segments, segment3)
end
table.insert(mesh.vertexes, center + (dA * percentage))
table.insert(mesh.vertexes, center + (dB * percentage))
table.insert(mesh.vertexes, center + (dC * percentage))
end
function AddDiamond(mesh, percentage)
local w = 18
local a = vec3.new(w, -w)
local b = vec3.new(a[1], -a[2])
local c = vec3.new(0, 0, w * 1.4142)
AddTriangle(mesh, a, b, c, percentage)
a[1] = -a[1]
b[1] = -b[1]
AddTriangle(mesh, a, b, c, percentage)
b[1] = -a[1]
b[2] = a[2]
c[3] = -c[3]
AddTriangle(mesh, a, b, c, percentage)
a[2] = -a[2]
b[2] = -b[2]
AddTriangle(mesh, a, b, c, percentage)
for i = 1,12 do
table.insert(mesh.colors, 0xffffffff)
end
end
meshes = {}
for i=1, 40 do
local mesh = mh.new_mesh()
local f = 0.2 + 0.6 * math.cos(i * (3.1415 / 80))
AddDiamond(mesh, f)
table.insert(meshes, mesh)
end
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local fmh = require("/static/graphics/helpers/filled_mesh_helpers.lua")
meshes = {mh.new_mesh(), mh.new_mesh()}
local number_of_points = 30
local radius = 100
fmh.add_filled_circle_to_mesh(
meshes[1], {0, 0, 0}, 100, 80, number_of_points, 0x00ffff66, 0x00ffff00)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 100, number_of_points, 0x00ffffff, 0)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function makeMesh(y1, y2)
local m = mh.new_mesh()
local i = 0
for a = y1,y2,2 do
table.insert(m.vertexes, {10,a})
table.insert(m.vertexes, {40,a})
table.insert(m.vertexes, {20000,a})
table.insert(m.colors, 0xffffff00)
table.insert(m.colors, 0xffffffff)
table.insert(m.colors, 0xffffff00)
table.insert(m.segments, {i, i+1, i+2})
i = i + 3
end
return m
end
function makeSpiralMesh()
local m = mh.new_mesh()
local angle = 0
local v = {}
local c = {}
local r = 1
for x = 0,2000,5 do
local sin,cos = math.sincos(angle)
if r < 10 then
r = r + 1
end
table.insert(v, {x,sin*r, cos*r})
table.insert(c, 0xffffffff)
angle = angle + 0.8
end
mh.add_line_to_mesh(m, v, c, false)
return m
end
function makeStraightMesh()
local m = mh.new_mesh()
local angle = 0
local v = {{0,0,0}}
local c = {0xffffff00}
for x = 20,2000,6 do
table.insert(v, {x,0,0})
table.insert(c, 0xffffffff)
end
mh.add_line_to_mesh(m, v, c, false)
return m
end
function makeRegPolygonMesh(n, r)
local m = mh.new_mesh()
for x = 20,2000,40 do
mh.add_regular_polygon_to_mesh(m, {x,0,0}, {1,0,0}, r, n, 0xffffffff, 0)
end
return m
end
function makeAngularWaveMesh()
local m = mh.new_mesh()
local y = 0
local dy = 10
local v = {}
local c = {}
for x = 0,2000,10 do
table.insert(v, {x,y})
table.insert(c, 0xffffffff)
y = y + dy
if y == 10 or y == -10 then
dy = -dy
end
end
mh.add_line_to_mesh(m, v, c, false)
return m
end
function makeSquares()
local m = mh.new_mesh()
for x = 20,2000,20 do
mh.add_regular_polygon_to_mesh(m, {x,0,0}, {0,0,1}, 6, 4, 0xffffffff, math.pi / 4)
end
return m
end
function makeChevrons()
local m = mh.new_mesh()
for x = 20,2000,20 do
mh.add_line_to_mesh(m, {{x,5},{x+10,0},{x,-5}}, nil, false)
end
return m
end
function makeViceLaser()
local m = mh.new_mesh()
local x = 0
while x < 2000 do
local y = 15*math.sin(x * 0.025)
mh.add_line_to_mesh(m, {{x,y,0},{x,-y,0}}, nil, false)
x = x + 5
end
return m
end
meshes = {
makeMesh(-1,1),
makeMesh(-4,4),
vertexes = {{10,0}, {40,0}, {200,0}},
segments = {{0,1,2}},
colors = {0xFFFFFF00, 0xFFFFFFaa, 0xFFFFFF00}
makeStraightMesh(),
makeChevrons(),
makeAngularWaveMesh(),
makeSquares(),
makeSpiralMesh(),
makeRegPolygonMesh(8, 10),
makeViceLaser(),
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local mace = require("/static/graphics/weapon/mace_helpers.lua")
function createSawMesh()
local mesh = mh.new_mesh()
local number_of_teeth = 10
local vertex_count, compute = mace.getCircularBladeComputeFunction(20, number_of_teeth, 7, 0.2)
mh.add_computed_segments_to_mesh(mesh, vertex_count, compute, true)
mesh.colors = nil
return mesh
end
function createMowerMesh()
local mesh = mh.new_mesh()
local number_of_teeth = 20 - 5
local vertex_count, compute = mace.getCircularBladeComputeFunction(22, number_of_teeth, 2, 0.3)
local vertex_count2, compute2 = mace.getCircularBladeComputeFunction(15, number_of_teeth, 2, 0.3)
local vertex_count3, compute3 = mace.getCircularBladeComputeFunction(7, number_of_teeth, 2, 0.3)
mh.add_computed_segments_to_mesh(mesh, vertex_count, compute, true)
mh.add_computed_segments_to_mesh(mesh, vertex_count2, compute2, true)
mh.add_computed_segments_to_mesh(mesh, vertex_count3, compute3, true)
mesh.colors = nil
return mesh
end
function createApertureMesh()
local m = mh.new_mesh()
local r = 25
local c = 0xffffffff
local colors = {0xffffffff,0xffffff80,0xffffffff}
local v = {{r, 0,0}, {r-10,0,0}, {r-1,8,0}}
for a = 1,10 do
local angle = math.tau / 10 * a
local v2 = geometry.rotate_vertexes_around_z(v, angle)
mh.add_line_to_mesh(m, v2, colors, true)
end
return m
end
function createMillMesh()
local m = mh.new_mesh()
local r = 10
local c = 0xffffffff
local colors = {0xffffff00,0xffffff00,0xffffffff,0xffffffff}
local v = {{r, 0,0}, {r+10,0,0}, {r+16,8,0}, {r,8,0}}
local n = 10
for a = 1,n do
local angle = math.tau / n * a
local v2 = geometry.rotate_vertexes_around_z(v, angle)
mh.add_line_to_mesh(m, v2, colors, true)
end
return m
end
function ComputeTrianglesMesh()
local m = mh.new_mesh()
local r = 2
local sides = 4
local c = {0xffffffff, 0xffffff50, 0xffffff20}
for j = 0, 2 do
sides = 3
local r2 = 22 - 8 * j
local n = 15 - j * 4
for i = 1, n do
local angle = i * math.tau / n
local dy,dx = math.sincos(angle)
mh.add_regular_polygon_to_mesh(m, {dx * r2,dy * r2,0}, {0,0,1}, r, sides, c[j + 1], -angle)
end
end
return m
end
function CreateSolarMesh()
local m = mh.new_mesh()
local r = 13
local sides = 20
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, r, sides, 0xffffffff, 0)
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, r+1, sides, 0xffffffff, 0)
local count = 12
r = 21
for i = 1,count do
local angle = math.tau * i / count
local dx,dy = math.sincos(angle)
local angle = math.random() * math.tau
local r2 = math.random(2, 4)
local z = math.random(-10, 10)
local c = 0xffffff00 + math.random(0x20, 0xff)
local width = math.random(0,3)
for j=0,width do
mh.add_regular_polygon_to_mesh(m, {dx*r,dy*r,z}, {0,0,1}, r2 + j, 3, c, angle)
end
end
return m
end
function createArmMesh(l)
local m = mh.new_mesh()
mh.add_cube_to_mesh(m, {0,0,0}, 10, 0xffffffaa)
mh.add_segments_to_mesh(m, {{0,0,0}, {-l,0,0}}, {0xffffffff, 0xffffff00})
return m
end
function createSabers()
local m = mh.new_mesh()
local n = 8
for j = 1,n do
local angle = j * math.tau / n
local x = 0
local y = 0
local vertexes = {}
local vertexes2 = {}
local r = 8
for i = 1,20 do
x = x + math.cos(angle) * r
y = y + math.sin(angle) * r
r = 1.2
table.insert(vertexes, {x,y,2})
table.insert(vertexes2, {x,-y,-2})
angle = angle + 0.09
end
mh.add_line_to_mesh(m, vertexes, 0xffffffff, false)
mh.add_line_to_mesh(m, vertexes2, 0xffffffff, false)
end
return m
end
meshes = {createArmMesh(60), createArmMesh(120), createSawMesh(), createApertureMesh(), createMowerMesh(),  createMillMesh(), ComputeTrianglesMesh(), CreateSolarMesh(), createSabers()}
local o = {}
o.getCircularBladeComputeFunction = function(r_base, number_of_teeth, r_delta, angle_delta)
number_of_teeth = number_of_teeth * 2
local f = function(i)
local angle = (i - 1) * 2 * math.pi / number_of_teeth
local r = r_base
if i % 2 == 0 then
r = r + r_delta
angle = angle + angle_delta
end
local sin_angle, cos_angle = math.sincos(angle)
return {cos_angle * r, sin_angle * r}, 0
end
return number_of_teeth, f
end
return olocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
function RandomY(previous_y)
local y = math.random(1,10)
if previous_y == nil then
previous_y = math.random(0,1) - 1
end
if previous_y < 0 then
return y
else
return -y
end
end
function CreatePlasma()
local mesh = mh.new_mesh()
local vertexes = {}
local colors = {}
local x = -100
local y = RandomY()
while x < 100 do
table.insert(vertexes, {x, y})
table.insert(colors, 0xffffffff)
x = x + math.random(10, 30)
if x < 100 - 5 then
table.insert(vertexes, {x, y})
table.insert(colors, 0xffffffff)
y = RandomY(y)
x = x + 5
end
end
table.insert(vertexes, {100, y})
table.insert(colors, 0xffffffff)
mh.add_line_to_mesh(mesh, vertexes, colors)
return mesh
end
meshes = {}
for i=0, 19 do
table.insert(meshes, CreatePlasma())
end
meshes = {
vertexes = {{-10,-10}, {10,10}, {-10,10}, {10, -10}},
segments = {{0,1},{2,3}},
colors = {0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF}
}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local fmh = require("/static/graphics/helpers/filled_mesh_helpers.lua")
meshes = {mh.new_mesh(), mh.new_mesh()}
local number_of_points = 30
local radius = 100
fmh.add_filled_circle_to_mesh(
meshes[1], {0, 0, 0}, 100, 80, number_of_points, 0xff000066, 0xff000000)
mh.add_horizontal_regular_polygon_to_mesh(meshes[2], {0, 0, 0}, 100, number_of_points, 0xff0000ff, 0)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local fmh = require("/static/graphics/helpers/filled_mesh_helpers.lua")
meshes = {mh.new_mesh()}
local number_of_points = 30
local radius = 110
fmh.add_filled_circle_to_mesh(
meshes[1], {0, 0, 0}, 100, 80, number_of_points, 0x8000ffff, 0x00ffff00)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local ch = require("/static/graphics/helpers/color_helpers.lua")
meshes = {mh.new_mesh(), mh.new_mesh()}
local width = 1300
local height = 900
local dx_between_instance = width + 200
local dy_between_instance = height + 200
for x = -1, 1 do
for y = -1, 1 do
for z = -6, 6 do
local color = 0x0000ffff
if z < 0 then
color = ch.make_color_with_alpha(color, 255 / 7 * (7 - math.abs(z)))
end
local center = {
x * dx_between_instance + (width / 2), y * dy_between_instance + (height / 2), z * 30,
mh.add_horizontal_rectangle(meshes[1], center, width, height, color)
end
end
end
local w = 4
local color = ch.make_color(0, 55, 255, 40)
for x = 100, width - 100, 100 do
for y = 100, height - 100, 100 do
if (x + y) % 200 == 0 then
local center = {x, y, -10}
mh.add_horizontal_rectangle(meshes[2], center, 30, 10, color)
mh.add_horizontal_rectangle(meshes[2], center, 10, 30, color)
else
mh.add_line_to_mesh(meshes[2], {{x - w, y, 30}, {x + w, y, 30}}, {color, color}, false)
mh.add_line_to_mesh(meshes[2], {{x, y - w, 30}, {x, y + w, 30}}, {color, color}, false)
end
end
end
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local width = 1300fx
local height = 900fx
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.TRIPLE}
function random_x()
return fmath.random_fixedpoint(10fx, width - 10fx)
end
function random_y()
return fmath.random_fixedpoint(10fx, height - 10fx)
end
function random_spawn()
return player_helpers.spawn_away_from_players(
function()
return random_x(), random_y()
end)
end
function random_corner()
local r = fmath.random_int(0, 3)
if r == 0 then
return 10fx, 10fx
end
if r == 1 then
return width - 10fx, 10fx
end
if r == 2 then
return 10fx, height - 10fx
end
return width - 10fx, height - 10fx
end
multi_helpers.configure_reinstantiation(1, random_spawn, function(ship) pewpew.configure_player_ship_weapon(ship, weapon_config) end)
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/amalgam/graphics.lua", 0)
pewpew.customizable_entity_start_spawning(id, 70)
time = 0
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 2fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player(i, {camera_distance = 0, shield = 3})
pewpew.configure_player_ship_weapon(ship, weapon_config)
end
function spawnDodgers()
local x,y = random_spawn()
for i=0,3 do
pewpewinternal.new_dodger(x,y)
end
end
function spawnKamikaze()
local x,y = random_spawn()
for i=0,0 do
pewpew.new_kamikaze(x,y,0fx)
end
end
function spawnBrownians()
local x,y = random_corner()
for i=0,5 do
pewpew.new_brownian(x,y)
end
end
function spawnInertiac()
local x,y = random_spawn()
pewpew.new_inertiac(x,y,1fx,1fx,1fx)
end
function spawnBomb()
local x,y = random_spawn()
pewpew.new_bomb(x,y,pewpew.BombType.SMALL_ATOMIZE)
end
function spawnCrowders()
local x,y = random_spawn()
local x,y = random_corner()
for i=0,5 do
pewpew.new_crowder(x,y)
end
end
function spawnCubes()
local x,y = random_spawn()
pewpew.new_rolling_cube(x,y)
end
function spawnMotherships()
local x,y = random_spawn()
pewpew.new_mothership(x,y, pewpew.MothershipType.SEVEN_CORNERS, angle_helpers.random_angle())
end
function spawnUFO()
local x,y = random_spawn()
local ufo = pewpew.new_ufo(x,y, -2fx)
pewpew.ufo_set_enable_collisions_with_walls(ufo, true)
end
pewpew.add_update_callback(
function()
player_helpers.stop_level_if_players_lost()
multi_helpers.reinstantiation_update()
if time % 20 == 0 then
local r = fmath.random_int(0, 8)
if r == 0 then
spawnDodgers()
end
if r == 1 then
spawnKamikaze()
end
if r == 2 then
spawnBrownians()
end
if r == 3 then
spawnInertiac()
end
if r == 4 then
spawnBomb()
end
if r == 5 then
spawnCrowders()
end
if r == 6 then
spawnCubes()
end
if r == 7 then
spawnMotherships()
end
if r == 8 then
spawnUFO()
end
end
time = time + 1
end)local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local constants = require("/static/levels/endless/asteroids/constants.lua")
local width = fmath.to_int(constants.width)
local height = fmath.to_int(constants.height)
local margin = fmath.to_int(constants.margin)
function AddWall(mesh, rands, frame, x_start, y_start, dx, dy, n)
local segments = mesh.segments
local vertexes = mesh.vertexes
local colors = mesh.colors
local segments_colors = {
0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff
for i = 0, n do
local x = x_start + i * dx
local y = y_start + i * dy
local n2 = (frame + rands[i + 1]) % 60
local n1 = n2 - 2
if n1 < 0 then n1 = 0 end
local z1 = (n1 * n1)
local z2 = (n2 * n2)
n1 = n1 * 3
n2 = n2 * 3
segments[#segments + 1] = {#vertexes, #vertexes + 1}
vertexes[#vertexes + 1] = {x - n1 * dy, y + n1 * dx, -z1}
vertexes[#vertexes + 1] = {x - n2 * dy, y + n2 * dx, -z2}
local index2 = 1 + i
local color_index_1 = math.floor((frame + rands[index2]) / 4)
local color_index_2 = math.floor((frame + rands[index2] + 2) / 4)
colors[#colors + 1] = segments_colors[1 + (color_index_1 % 7)]
colors[#colors + 1] = segments_colors[1 + (color_index_2 % 7)]
end
end
local d = 4
local precalculated_sins = {}
local precalculated_coses = {}
for i = 1, 29 do
local angle = i * (math.pi / 2) / 30
precalculated_coses[i] = d * math.cos(angle)
precalculated_sins[i] = d * math.sin(angle)
end
function CreateMesh(frame, rands)
local mesh = mh.new_mesh()
local vertexes = {}
local colors = {}
local border_width = width - 100
local border_height = height - 100
return mesh
end
local rands = {}
for i = 0, 600 do table.insert(rands, math.random(0, 60)) end
meshes = {}
for frame = 0, 59 do table.insert(meshes, CreateMesh(frame, rands)) end
constants = {}
constants.width = 1100fx
constants.height = 750fx
constants.margin = 50fx
return constantslocal constants = require("/static/levels/endless/asteroids/constants.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local width = constants.width
local height = constants.height
local margin = constants.margin
function random_corner()
return margin + 1fx + fmath.random_int(0, 1) * (width - margin * 2 - 2), margin + 1 + fmath.random_int(0, 1) * (height - margin * 2 - 2)
end
function random_position()
return fmath.random_fixedpoint(margin + 100fx, width - margin - 100), fmath.random_fixedpoint(margin + 100fx, height - margin - 100fx)
end
function new_inertiac(round_number)
local x, y = random_corner()
local acceleration
if round_number > 10 then
acceleration = fmath.random_fixedpoint(90fx, 110fx)/100fx
else
acceleration = fmath.random_fixedpoint(70fx, 100fx)/100fx
end
pewpew.new_inertiac(x, y, acceleration, angle_helpers.random_angle())
end
function asteroids_new_cannon_box(round)
local x, y = random_position()
local config = {}
if round > 8 then
local t = fmath.random_int(0, 2)
if t == 0 then
config = {cannon = pewpew.CannonType.TRIPLE, frequency = pewpew.CannonFrequency.FREQ_15}
elseif t == 1 then
config = {cannon = pewpew.CannonType.DOUBLE_SWIPE, frequency = pewpew.CannonFrequency.FREQ_30}
elseif t == 2 then
config = {cannon = pewpew.CannonType.HEMISPHERE, frequency = pewpew.CannonFrequency.FREQ_3}
end
else
config = {cannon = pewpew.CannonType.TRIPLE, frequency = pewpew.CannonFrequency.FREQ_15}
end
config.weapon_duration = 100
pewpew.new_bonus(x, y, pewpew.BonusType.WEAPON, config)
end
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.DOUBLE}
multi_helpers.configure_reinstantiation(0, random_position, function(ship, player_id)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(player_id, {shield = 1})
end)
function asteroids_new_shield_box()
local x, y = random_position()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {})
end
local stars = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(stars, "/static/levels/endless/asteroids/stars_graphics.lua", 0)
stars = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(stars, "/static/levels/endless/asteroids/stars_graphics.lua", 1)
pewpew.customizable_entity_configure_music_response(stars, {color_start = 0xffffff40, color_end = 0xffffffff})
pewpew.set_level_size(width, height)
pewpew.add_teleporter_zone(margin, margin, width - margin, height - margin)
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2, height / 2}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(i, {camera_distance = 120fx, shield = 3, move_joystick_color = 0xffffffaa, shoot_joystick_color = 0xffffffaa})
end
local time = 0
local round_number = 0
local round_time = 0
local round_bonus = 0
local round_text = pewpew.new_customizable_entity(width / 2fx, height / 2fx + 30fx)
local round_color = 0xffffff00
pewpew.customizable_entity_set_mesh_scale(round_text, 4fx)
local bonus_text = pewpew.new_customizable_entity(width / 2fx, height / 2fx - 60fx)
local previous_round_bonus = 0
local round_functions = {
function()
for i = 0, (round_number // 2) do
local x, y = random_corner()
pewpew.new_asteroid(x, y)
end
asteroids_new_cannon_box(round_number)
return 0xffffff00
end, function()
for i = 0, round_number // 2 do
local x, y = random_corner()
pewpew.new_mothership(x, y, pewpew.MothershipType.SIX_CORNERS, angle_helpers.random_angle())
end
return 0x00ff0000
end, function()
local number_of_cubes = 4 + round_number
if number_of_cubes > 20 then
number_of_cubes = 20
end
local y = height / 2 - 150
local x = (width - (40 * number_of_cubes)) // 2
for i = 0, number_of_cubes do
pewpew.new_rolling_cube(x, y)
x = x + 40
end
return 0xffff0000
end,
pewpew.add_update_callback(
function()
player_helpers.stop_level_if_players_lost()
round_time = round_time + 1
round_bonus = round_bonus - 1
if round_time < 200 then
local text_alpha = 255 - round_time * 2
if text_alpha <= 0 then
pewpew.customizable_entity_set_string(round_text, "")
pewpew.customizable_entity_set_string(bonus_text, "")
else
pewpew.customizable_entity_set_i18n_string(round_text, "Round %s", round_color + text_alpha, {tostring(round_number)})
if round_number > 1 then
pewpew.customizable_entity_set_i18n_string(bonus_text, "Bonus: %s", 0xffffff00 + text_alpha, {tostring(previous_round_bonus)})
end
end
if round_time == 30 then
if pewpew.get_number_of_players() == 1 and (round_number % 2) == 1 then
asteroids_new_shield_box()
end
end
if round_time == 199 and round_number > 7 and fmath.random_int(0, 2) == 0 then
asteroids_new_cannon_box(round_number)
end
else
if round_time % 64 == 0 and (round_time - 200) // 64 < round_number then
local r = fmath.random_int(0, 7)
if r == 0 then
local x, y = random_corner()
pewpew.new_ufo(x, y, fmath.random_int(0,1) * 10fx - 5fx)
end
if r == 1 then
new_inertiac(round_number)
end
end
end
if pewpew.get_entity_count(pewpew.EntityType.ASTEROID) == 0 then
local round_id = round_number % (#round_functions)
for i = 0, 2 + (round_number // 2) do
local x, y = random_corner()
pewpew.new_asteroid(x, y)
end
round_color = round_functions[round_id + 1]()
round_number = round_number + 1
if round_bonus < 0 then
round_bonus = 0
end
previous_round_bonus = round_bonus
round_bonus = round_number * 600
for i = 0, pewpew.get_number_of_players() - 1 do
pewpew.increase_score_of_player(i, previous_round_bonus)
end
multi_helpers.spawn_reinstantiation_boxes_if_necessary()
round_time = 0
end
end)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local constants = require("/static/levels/endless/asteroids/constants.lua")
local width = fmath.to_int(constants.width)
local height = fmath.to_int(constants.height)
local margin = fmath.to_int(constants.margin)
meshes = {mh.new_mesh(), mh.new_mesh()}
local vertexes = {}
local colors = {}
for mesh_index = 1,2 do
for i = 0, 200 do
local x = math.random(margin, width - margin)
local y = math.random(margin, height - margin)
local z = math.random(-400, -30)
table.insert(vertexes, {x, y, z})
table.insert(vertexes, {x + 2, y, z})
table.insert(colors, 0xffffff80)
table.insert(colors, 0xffffff80)
end
mh.add_segments_to_mesh(meshes[mesh_index], vertexes, colors)
end
require("/static/levels/endless/ceasefire/constants.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local spacing = 40
local c = 0x0000ff40
local mesh = mh.new_mesh()
local vertexes = {}
local colors = {}
local list2 = {}
local previousZ = -1.234
table.insert(list2, {-1000,-400})
for xx = -800,width+800,spacing do
table.insert(colors, c)
table.insert(colors, c)
local x = xx
local z = 0
if x < 0 then
local a = -x * 3.1415 / 400
local sin,cos = math.sincos(a)
z = (1 - cos) * -200
if x <= -400 then
z = -400
end
end
if x > width then
local x2 = width - x
local a = x2 * 3.1415 / 400
local sin,cos = math.sincos(a)
z = (1 - cos) * -200
if x >= width + 400 then
z = -400
end
end
if previousZ == z then
table.remove(list2)
end
table.insert(list2, {x,z})
previousZ = z
table.insert(vertexes, {x,-2000,z})
table.insert(vertexes, {x, height+2000,z})
end
mh.add_segments_to_mesh(mesh, vertexes, colors)
local vertexes = {}
local colors = {}
for yy = -40*5, height+40*5, spacing do
for i = 1,#list2-1 do
table.insert(vertexes, {list2[i][1],yy,list2[i][2]})
table.insert(vertexes, {list2[i+1][1],yy,list2[i+1][2]})
table.insert(colors, c)
table.insert(colors, c)
end
end
mh.add_segments_to_mesh(mesh, vertexes, colors)
local c = 0xffaa00a0
local n = 10
for i=1,n*2 do
local angle = i  * 3.1415 / n
local sin,cos = math.sincos(angle)
sin = 30 + sin * 30
cos = 30 + cos * 30
mh.add_horizontal_rectangle(mesh, {width/2,height/2,40}, width + sin, height + cos, c)
end
meshes = {
vertexes = {{0,0}, {width,0}, {width,height}, {0,height}},
colors = {0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff},
segments = {{0,1,2,3,0}}
mesh,
BB = {}
BB.count = 0
local function updateDxForWeapon(entity_id, dx, dy, weapon_type, wx, wy)
if weapon_type == pewpew.WeaponType.BULLET then
wx = wx / 10fx
wy = wy / 10fx
dx = wx + dx
dy = wy + dy
end
if weapon_type == pewpew.WeaponType.ATOMIZE_EXPLOSION then
local x,y = pewpew.entity_get_position(entity_id)
local tmp_dx = x - wx
local tmp_dy = y - wy
tmp_dx = tmp_dx / 200fx
tmp_dy = tmp_dy / 200fx
dx = tmp_dx + dx
dy = tmp_dy + dx
end
return dx, dy
end
function BB.new_explosion(x, y, player_index)
local id = pewpew.new_customizable_entity(x, y)
local scale = 1fx
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/ceasefire/bouncing_bombs_graphics.lua", 0)
pewpew.customizable_entity_start_spawning(id, 0)
pewpew.customizable_entity_set_position_interpolation(id, true)
pewpew.entity_set_update_callback(id, function(entity_id)
scale = scale + 1fx
pewpew.customizable_entity_set_mesh_scale(id, scale)
local entities = pewpew.get_entities_colliding_with_disk(x, y, scale * 25fx)
local weapon = {
type = pewpew.WeaponType.ATOMIZE_EXPLOSION,
x = x,
y = y,
player_index = player_index
for i=1,#entities do
pewpew.entity_react_to_weapon(entities[i], weapon)
end
if scale == 11fx then
pewpew.entity_destroy(id)
end
end)
end
function BB.new(x, y, other)
BB.count = BB.count + 1
local id1 = pewpew.new_customizable_entity(x,y)
local id2 = pewpew.new_customizable_entity(x+200fx,y)
local id3 = pewpew.new_customizable_entity(x+100fx,y)
pewpew.customizable_entity_set_position_interpolation(id1, true)
pewpew.customizable_entity_set_position_interpolation(id2, true)
pewpew.customizable_entity_set_position_interpolation(id3, true)
pewpew.customizable_entity_set_mesh(id1, "/static/levels/endless/ceasefire/bouncing_bombs_graphics.lua", 0)
pewpew.customizable_entity_set_mesh(id2, "/static/levels/endless/ceasefire/bouncing_bombs_graphics.lua", 0)
pewpew.customizable_entity_set_mesh(id3, "/static/levels/endless/ceasefire/bouncing_bombs_graphics.lua", 1)
local dx1 = fmath.random_fixedpoint(-1fx,1fx)
local dy1 = fmath.random_fixedpoint(-1fx,1fx)
local dx2 = fmath.random_fixedpoint(-1fx,1fx)
local dy2 = fmath.random_fixedpoint(-1fx,1fx)
pewpew.entity_set_update_callback(id1, function(entity_id)
local x1,y1 = pewpew.entity_get_position(id1)
local x2,y2 = pewpew.entity_get_position(id2)
local dx = x2 - x1
local dy = y2 - y1
local a = fmath.atan2(dy, dx)
local len = (fmath.sqrt(dx * dx + dy * dy))
local scale = len / 200fx
len = len - 200fx
dx = dx * len
dy = dy * len
dx = dx * 0.1fx
dy = dy * 0.1fx
dx1 = dx1 + dx
dy1 = dy1 + dy
dx2 = dx2 - dx
dy2 = dy2 - dy
dx = dx * 0.1000fx
dy = dy * 0.1000fx
x1 = x1 + dx1 + dx
y1 = y1 + dy1 + dy
x2 = x2 + dx2 - dx
y2 = y2 + dy2 - dy
pewpew.entity_set_position(id1, x1, y1)
pewpew.entity_set_position(id2, x2, y2)
pewpew.entity_set_position(id3, (x1 + x2) * 0.2048fx, (y1 + y2) * 0.2048fx)
pewpew.customizable_entity_set_mesh_angle(id3, a, 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_mesh_xyz_scale(id3, scale, 1fx, 1fx)
end)
pewpew.customizable_entity_configure_wall_collision(id1, true, function(entity_id, wall_normal_x, wall_normal_y)
local dot_product_x2 = ((wall_normal_x * dx1) + (wall_normal_y * dy1)) * 2fx;
dx1 = dx1 - (wall_normal_x * dot_product_x2)
dy1 = dy1 - (wall_normal_y * dot_product_x2)
end)
pewpew.customizable_entity_configure_wall_collision(id2, true, function(entity_id, wall_normal_x, wall_normal_y)
local dot_product_x2 = ((wall_normal_x * dx2) + (wall_normal_y * dy2)) * 2fx;
dx2 = dx2 - (wall_normal_x * dot_product_x2)
dy2 = dy2 - (wall_normal_y * dot_product_x2)
end)
pewpew.entity_set_radius(id1, 15fx)
pewpew.entity_set_radius(id2, 15fx)
pewpew.entity_set_radius(id3, 80fx)
pewpew.customizable_entity_set_weapon_collision_callback(id1, function(entity_id, player_index, weapon_type, wx, wy)
dx1, dy1 = updateDxForWeapon(entity_id, dx1, dy1, weapon_type, wx, wy)
return true
end)
pewpew.customizable_entity_set_weapon_collision_callback(id2, function(entity_id, player_index, weapon_type, wx, wy)
dx2, dy2 = updateDxForWeapon(entity_id, dx2, dy2, weapon_type, wx, wy)
return true
end)
pewpew.customizable_entity_set_player_collision_callback(id1, function(entity_id, player_index, ship_entity_id)
pewpew.customizable_entity_start_exploding(id1, 30)
pewpew.customizable_entity_start_exploding(id2, 30)
pewpew.customizable_entity_start_exploding(id3, 30)
pewpew.add_damage_to_player_ship(ship_entity_id , 1)
pewpew.entity_set_update_callback(id1, nil)
end)
pewpew.customizable_entity_set_player_collision_callback(id2, function(entity_id, player_index, ship_entity_id)
pewpew.customizable_entity_start_exploding(id1, 30)
pewpew.customizable_entity_start_exploding(id2, 30)
pewpew.customizable_entity_start_exploding(id3, 30)
pewpew.add_damage_to_player_ship(ship_entity_id , 1)
pewpew.entity_set_update_callback(id1, nil)
end)
pewpew.customizable_entity_set_player_collision_callback(id3, function(entity_id, player_index, ship_entity_id)
local x1,y1 = pewpew.entity_get_position(id1)
local x2,y2 = pewpew.entity_get_position(id2)
local dx = x2 - x1
local dy = y2 - y1
local segment_len = fmath.sqrt(dx*dx + dy*dy)
local normalized_dx = dx / segment_len
local normalized_dy = dy / segment_len
local normal_dx = normalized_dy
local normal_dy = -normalized_dx
local ship_x, ship_y = pewpew.entity_get_position(ship_entity_id)
local ship_dx = x1 - ship_x
local ship_dy = y1 - ship_y
local dot_product_normal = (ship_dx * normal_dx) + (ship_dy * normal_dy);
if dot_product_normal < -10fx or dot_product_normal > 10fx then
return
end
pewpew.customizable_entity_start_exploding(id1, 30)
pewpew.customizable_entity_start_exploding(id2, 30)
pewpew.customizable_entity_start_exploding(id3, 30)
BB.new_explosion(x1, y1, player_index)
BB.new_explosion(x2, y2, player_index)
pewpew.entity_set_update_callback(id1, nil)
BB.count = BB.count - 1
end)
end
return BBlocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
local radius = 25
local mesh = mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0, 0, 0}, radius  , 6, 0x8000ffff, 0)
local c = 0xaa80ffff
local y = 3
local mesh2 = {
vertexes = {{-75,y},{-40,y},{0,y},{40,y},{75,y}, {-75,-y},{-40,-y},{0,-y},{40,-y},{75,-y}},
segments = {{0,1,2,3,4},{5,6,7,8,9}},
colors = {0, c, c, c, 0, 0, c, c, c, 0}
meshes = {mesh, mesh2}
width = 1200
height = 900require("/static/levels/endless/ceasefire/constants.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local psh = require("/static/levels/helpers/player_score_helpers.lua")
local bb = require("/static/levels/endless/ceasefire/bouncing_bombs.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local width = fmath.to_fixedpoint(width)
local height = fmath.to_fixedpoint(height)
pewpew.set_level_size(width, height)
local background = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(background, "/static/levels/endless/ceasefire/background.lua", 1)
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 2fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player(i, {shield = 3, camera_distance = 100fx, move_joystick_color = 0xffff0080, shoot_joystick_color = 0xffff0080})
end
local t = 0
local number_of_shields = 1
function getRandomCorner()
local v = fmath.random_int(0, 3)
local x = 10fx
local y = 10fx
if v > 1 then
x = width - 10fx
end
if v % 2 == 0 then
y = height - 10fx
end
return x, y
end
function random_spawn()
return fmath.random_fixedpoint(50fx, width-50fx), fmath.random_fixedpoint(50fx, height-50fx)
end
function random_spawn_away_from_players()
return player_helpers.spawn_away_from_players(
random_spawn)
end
multi_helpers.configure_reinstantiation(0, random_spawn_away_from_players, function(ship) end)
function newBomb(x,y)
local b = pewpew.new_bomb(x, y, pewpew.BombType.SMALL_ATOMIZE)
if b == nil then
return
end
local d = fmath.random_fixedpoint(70fx, 110fx)
local rot = fmath.random_fixedpoint(-0.150fx, 0.150fx)
local a = fmath.random_fixedpoint(0fx, fmath.tau())
local type = fmath.random_int(0, 101)
if type < 50 then
local n = fmath.random_int(1, 3)
for i=1,n do
local a2 = a + i * (fmath.tau() / n)
pewpew.entity_add_mace(b, {distance = d, angle = a2, rotation_speed = rot})
end
return
end
if type < 100 then
pewpew.entity_add_mace(b, {distance = d, angle = a, rotation_speed = rot})
pewpew.entity_add_mace(b, {distance = d, angle = a, rotation_speed = -rot})
return
end
local n = fmath.random_int(4, 6)
for i=1,n do
local a2 = a + i * (fmath.tau() / 10)
pewpew.entity_add_mace(b, {distance = d, angle = a2, rotation_speed = rot})
end
end
local time_between_bombs = 100
local time_for_next_bomb = time_between_bombs
local number_of_crowders = 50
pewpew.add_update_callback(function()
player_helpers.stop_level_if_players_lost()
multi_helpers.reinstantiation_update()
if t % 10 == 5 then
if psh.get_total_score() > number_of_shields * 10000 then
number_of_shields = number_of_shields + 1
local x,y = random_spawn()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {})
end
end
if t % 30 == 0 then
local x,y = getRandomCorner()
for i = 0, number_of_crowders / 10 do
pewpew.new_crowder(x + fmath.to_fixedpoint(i), y)
end
number_of_crowders = number_of_crowders + 1
end
if t % 300 == 15 then
local x,y = random_spawn()
local config = {speed_factor = 1.1500fx, speed_duration = 200}
pewpew.new_bonus(x, y, pewpew.BonusType.SPEED, config)
end
time_for_next_bomb = time_for_next_bomb - 1
if time_for_next_bomb == 0 then
local x,y = getRandomCorner()
newBomb(x,y)
time_between_bombs = time_between_bombs + 1
time_for_next_bomb = time_between_bombs
end
t = t + 1
end)local box_template = require("/static/levels/entities/box_template.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local new_goal_box = function(x, y, callback)
local score_label_handle = pewpew.new_customizable_entity(x, y - 34fx)
pewpew.customizable_entity_set_mesh_scale(score_label_handle, 6fx / 10fx)
local o = box_template:new(
x, y, {"/static/graphics/boxes.lua", 0},
{"/static/levels/endless/eskiv/goal_inner_graphic.lua", 0})
player_helpers.add_arrow(o.handle, 0x00ff00ff)
o.age = 0
o.callback = function(box, player_id, entity_id)
if callback ~= nil then callback() end
local score_delta = box:get_score()
pewpew.increase_score_of_player(player_id, score_delta)
pewpew.entity_destroy(score_label_handle)
o.score_label_handle = nil
pewpew.play_sound("/static/sounds/bonus_goal_pickup.lua", 0, x, y)
pewpew.create_explosion(x, y, 0x00ff00ff, 8fx/10fx, 30)
pewpew.new_floating_message(x, y - 34, "#00ff00ff" .. score_delta, {scale = 6fx/10fx})
end
o.score_label_handle = score_label_handle
o.get_score = function(self)
return 100 - fmath.to_int(fmath.sqrt(fmath.to_fixedpoint(self.age)))
end
o.update = function(self)
box_template.update(self)
self.age = self.age + 2
if o.score_label_handle == nil then
return
end
local v = self:get_score()
pewpew.customizable_entity_set_string(self.score_label_handle, "#00ff00ff" .. v)
end
return o
end
return new_goal_boxlocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {mh.new_mesh()}
local side_length = 12
mh.add_cube_to_mesh(meshes[1], {0, 0, 0}, side_length, 0x00ff00ff)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local ch = require("/static/graphics/helpers/color_helpers.lua")
meshes = {mh.new_mesh(), mh.new_mesh()}
local width = 1000
local height = 700
local dx_between_instance = width + 200
local dy_between_instance = height + 200
for x = -1, 1 do
for y = -1, 1 do
for z = -6, 6 do
local color = 0x00ff00ff
if z < 0 then
color = ch.make_color_with_alpha(color, 255 / 7 * (7 - math.abs(z)))
end
local center = {
x * dx_between_instance + (width / 2), y * dy_between_instance + (height / 2), z * 30,
mh.add_horizontal_rectangle(meshes[1], center, width, height, color)
end
end
end
local w = 4
local color = ch.make_color(0, 255, 0, 40)
for x = 100, width - 100, 100 do
for y = 100, height - 100, 100 do
if (x + y) % 200 == 0 then
local center = {x, y, -10}
mh.add_horizontal_rectangle(meshes[2], center, 30, 10, color)
mh.add_horizontal_rectangle(meshes[2], center, 10, 30, color)
else
mh.add_line_to_mesh(meshes[2], {{x - w, y, 30}, {x + w, y, 30}}, {color, color}, false)
mh.add_line_to_mesh(meshes[2], {{x, y - w, 30}, {x, y + w, 30}}, {color, color}, false)
end
end
end
local new_goal_box = require("/static/levels/endless/eskiv/goal_box.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local width = 1000fx
local height = 700fx
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.TIC_TOC}
function random_x()
return fmath.random_fixedpoint(10fx, width - 10fx)
end
function random_y()
return fmath.random_fixedpoint(10fx, height - 10fx)
end
function random_spawn()
return player_helpers.spawn_away_from_players(
function()
return random_x(), random_y()
end)
end
multi_helpers.configure_reinstantiation(1, random_spawn, function(ship) pewpew.configure_player_ship_weapon(ship, weapon_config) end)
function new_rolling_sphere()
pewpew.new_rolling_sphere(random_x(), random_y(), angle_helpers.random_angle(), 4fx)
end
function new_mothership()
pewpew.new_mothership(random_x(), random_y(), pewpew.MothershipType.THREE_CORNERS, angle_helpers.random_angle())
end
function new_freeze_bomb()
local x,y = random_spawn()
pewpew.new_bomb(x, y, pewpew.BombType.FREEZE)
end
local goals_caught = 0
local goals_present = 0
function new_goal_box2(replaced_with_new_goal_box)
goals_present = goals_present + 1
local x, y = random_spawn()
local goal_box = new_goal_box(
x, y, function()
goals_present = goals_present - 1
new_rolling_sphere()
if goals_caught < 20 then
new_rolling_sphere()
end
if goals_caught < 10 then
new_rolling_sphere()
end
if replaced_with_new_goal_box then
new_goal_box2(replaced_with_new_goal_box)
end
goals_caught = goals_caught + 1
if goals_caught % 17 == 0 then
pewpew.new_bonus(random_x(), random_y(), pewpew.BonusType.SHIELD, {})
end
if (goals_caught < 20 and goals_caught % 5 == 0) or (goals_caught >= 20 and goals_caught % 3 == 0) then
multi_helpers.enable_reinstantiation_box()
end
if goals_caught % 8 == 0 then
new_freeze_bomb()
end
if goals_caught % 5 == 4 then
new_mothership()
end
if goals_caught % 10 == 0 then
for i = 0, 5 do
new_goal_box2(false)
end
end
if goals_caught % 100 == 0 then
for i = 0, 10 do
new_goal_box2(false)
end
end
end)
end
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/eskiv/graphics.lua", 0)
pewpew.customizable_entity_start_spawning(id, 70)
id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/eskiv/graphics.lua", 1)
pewpew.customizable_entity_start_spawning(id, 70)
pewpew.customizable_entity_configure_music_response(id, {scale_z_start = 0fx, scale_z_end = 1fx})
time = 0
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 2fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player(i, {camera_distance = 0, shield = 3, move_joystick_color = 0x00ff00aa, shoot_joystick_color = 0x00ff00aa})
pewpew.configure_player_ship_weapon(ship, weapon_config)
end
local n = 11
for i = 1, n do
local angle = angle_helpers.angle_from_ratio_of_tau(i, n) + 100fx
local y, x = fmath.sincos(angle)
x = x * 150
y = y * 150
pewpew.new_rolling_sphere(width / 2fx + x, height / 2fx + y, angle, 4fx)
end
new_goal_box2(true)
if pewpew.get_number_of_players() > 1 then
new_goal_box2(true)
end
if pewpew.get_number_of_players() > 3 then
new_goal_box2(true)
end
pewpew.add_update_callback(
function()
player_helpers.stop_level_if_players_lost()
multi_helpers.reinstantiation_update()
end)local ch = require("/static/graphics/helpers/color_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {mh.new_mesh(), mh.new_mesh()}
local w = 700
local h = 500
local q = 50
local startColor = 0xff0000ff
local endColor = 0xffff00ff
local minX = -300
local minY = -300
local minZ = 0
local maxX = w + 300
local maxY = h + 300
local maxZ = 3 * q
for z = minZ, maxZ, q do
local percentage = (z - minZ) / (maxZ - minZ)
local color = ch.interpolate(startColor, endColor, percentage)
local lightColor = ch.make_color_with_alpha(color, 50)
for x = minX, maxX, q do
if x <= 0 or x >= w then
mh.add_line_to_mesh(meshes[1], {{x, minY, z}, {x, maxY, z}}, {color, color}, false)
else
mh.add_line_to_mesh(meshes[1], {{x, minY, z}, {x, 0, z}}, {color, color}, false)
mh.add_line_to_mesh(meshes[1], {{x, h, z}, {x, maxY, z}}, {color, color}, false)
if z == 0 then
mh.add_line_to_mesh(meshes[1], {{x, 0, z}, {x, h, z}}, {lightColor, lightColor}, false)
end
end
end
for y = minY, maxY, q do
if y <= 0 or y >= h then
mh.add_line_to_mesh(meshes[1], {{minX, y, z}, {maxX, y, z}}, {color, color}, false)
else
mh.add_line_to_mesh(meshes[1], {{minX, y, z}, {0, y, z}}, {color, color}, false)
mh.add_line_to_mesh(meshes[1], {{w, y, z}, {maxX, y, z}}, {color, color}, false)
if z == 0 then
mh.add_line_to_mesh(meshes[1], {{0, y, z}, {w, y, z}}, {lightColor, lightColor}, false)
end
end
end
end
for x = minX, maxX, q do
for y = minY, maxY, q do
if x <= 0 or x >= w or y <= 0 or y >= h then
mh.add_line_to_mesh(meshes[2], {{x, y, minZ}, {x, y, maxZ}}, {startColor, endColor}, false)
end
end
end
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local width = 700fx
local height = 500fx
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.TIC_TOC}
multi_helpers.configure_reinstantiation(0, function() return width/2fx - 40fx, height/2fx end, function(ship, player_id)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(player_id, {shield = 1})
end)
function new_motherships()
local types = {pewpew.MothershipType.THREE_CORNERS, pewpew.MothershipType.FOUR_CORNERS, pewpew.MothershipType.FIVE_CORNERS, pewpew.MothershipType.SIX_CORNERS, pewpew.MothershipType.SEVEN_CORNERS}
for i = 0, 10 do
local e = pewpew.new_mothership(1fx, 50fx * i, types[1 + (i % 5)], 0fx)
end
end
local goals_caught = 0
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/fury/graphics.lua", 0)
pewpew.customizable_entity_start_spawning(id, 400)
id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/fury/graphics.lua", 1)
pewpew.customizable_entity_start_spawning(id, 400)
pewpew.customizable_entity_configure_music_response(id, {scale_z_start = 1fx, scale_z_end = 2fx, color_start = 0xffffffff, color_end = 0xff8000ff})
local time_entity = pewpew.new_customizable_entity(width / 2fx, height / 2fx)
pewpew.customizable_entity_set_mesh_scale(time_entity, 4fx)
pewpew.customizable_entity_set_mesh_z(time_entity, 0fx)
local ships = {}
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 2fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(i, {shield = 2, move_joystick_color = 0xff6000aa, shoot_joystick_color = 0xff6000aa})
ships[#ships + 1] = ship
end
new_motherships()
local time = 0
local sec = 32
local level_completed = false
local level_completed_time = 0
pewpew.add_update_callback(
function()
time = time + 1
player_helpers.stop_level_if_players_lost()
if time <= 60 then
local camera_angle = (time - 60fx) / 40fx
camera_angle = -camera_angle * camera_angle
pewpew.configure_player(0, {camera_rotation_x_axis = camera_angle})
end
if time % 30 == 0 then
local time_colors = {"#ffff00ff", "#ff8000ff", "#ff0080ff", "#ff0000ff"}
local index = (sec // 8) + 1
if index > 4 then
index = 4
end
if sec >= 0 then
pewpew.customizable_entity_set_string(time_entity, time_colors[index] .. sec)
else
pewpew.customizable_entity_set_string(time_entity, "")
end
sec = sec - 1
if sec == -2 then
local total_score = 0
for i = 1, pewpew.get_number_of_players() do
total_score = total_score + pewpew.get_score_of_player(i - 1)
if pewpew.entity_get_is_alive(ships[i]) == true then
local x, y = pewpew.entity_get_position(ships[i])
pewpew.new_bomb_explosion(x, y, pewpew.ExplosionType.ATOMIZE, -1)
end
end
end
end
if sec < 0 then
if sec < -3 and pewpew.get_entity_count(pewpew.EntityType.MOTHERSHIP_BULLET) == 0 and player_helpers.all_players_have_lost() == false and level_completed == false then
level_completed = true
level_completed_time = 0
end
if level_completed == true then
level_completed_time = level_completed_time + 1
if level_completed_time == 30 then
amazing_msg = pewpew.new_customizable_entity(width / 2fx, height / 2fx + 50fx)
pewpew.customizable_entity_set_mesh_scale(amazing_msg, 3fx)
pewpew.customizable_entity_set_string(amazing_msg, "#ffff00ffA#00000000MAZING")
pewpew.customizable_entity_set_mesh_z(amazing_msg, 140fx)
end
if level_completed_time == 50 then
amazing_msg = pewpew.new_customizable_entity(width / 2fx, height / 2fx + 50fx)
pewpew.customizable_entity_set_mesh_scale(amazing_msg, 3fx)
pewpew.customizable_entity_set_string(amazing_msg, "#00000000A#ffff00ffMA#00000000ZING")
pewpew.customizable_entity_set_mesh_z(amazing_msg, 140fx)
end
if level_completed_time == 70 then
amazing_msg = pewpew.new_customizable_entity(width / 2fx, height / 2fx + 50fx)
pewpew.customizable_entity_set_mesh_scale(amazing_msg, 3fx)
pewpew.customizable_entity_set_string(amazing_msg, "#00000000AMA#ffff00ffZING")
pewpew.customizable_entity_set_mesh_z(amazing_msg, 140fx)
end
if level_completed_time == 110 then
local msg = pewpew.new_customizable_entity(width / 2fx, height / 2fx - 50fx)
pewpew.customizable_entity_set_string(msg, "#10ff10ffSurvival bonus: 300*".. player_helpers.number_of_players_alive())
pewpew.customizable_entity_set_mesh_z(msg, 140fx)
end
if level_completed_time == 140 then
local msg = pewpew.new_customizable_entity(width / 2fx, height / 2fx - 90fx)
pewpew.customizable_entity_set_string(msg, "#10ff10ffShields bonus: 301*" .. player_helpers.all_player_shields())
pewpew.customizable_entity_set_mesh_z(msg, 140fx)
end
if level_completed_time == 170 then
local bonus_msg = pewpew.new_customizable_entity(width / 2fx, height / 2fx - 130fx)
pewpew.customizable_entity_set_mesh_z(bonus_msg, 140fx)
local total_bonus_value = player_helpers.all_player_shields() * 301 + player_helpers.number_of_players_alive() * 300
pewpew.customizable_entity_set_string(bonus_msg, "#10ff10ffTotal bonus: " ..total_bonus_value)
for i = 0, pewpew.get_number_of_players() - 1 do
local conf = pewpew.get_player_configuration(i)
local bonus = conf["shield"] * 301
if conf["has_lost"] == false then
bonus = bonus + 300
end
pewpew.increase_score_of_player(i, bonus)
end
end
if level_completed_time == 210 then
pewpew.stop_game()
end
end
return
end
if time % 200 == 0 then
new_motherships()
end
if time % 300 == 200 then
pewpew.new_bonus(width / 2fx, height / 2fx, pewpew.BonusType.SHIELD, {})
multi_helpers.spawn_reinstantiation_boxes_if_necessary()
end
end)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function interp(a, b, t)
local delta = b - a
return a + ((100 * delta * t) // 100)
end
function getColor(t)
local r = interp(0, 0x6b, t) * 256 * 256 * 256
local g = interp(0x88, 0xfc, t) * 256 * 256
local b = interp(0xff, 0xe4, t) * 256
return 0xff + r + g + b
end
local center = 500
meshes = {mh.new_mesh()}
local coords = {}
for i = 0, 5 do
local angle = i * 2 * math.pi / 6
local radius = 50
coords[i + 1] = {radius * math.cos(angle), radius * math.sin(angle)}
end
function AddThingy(x, y)
mh.add_computed_segments_to_mesh(
meshes[1], 6, function(i)
local v = {}
v[1] = coords[i][1] * 1.5 + x
v[2] = coords[i][2] * 1.5 + y
v[3] = 0
return v, 0x5bfce420
end, true)
end
for i = 0, 5 do
local angle = i * 2 * math.pi / 6
local radius = 200
AddThingy(center + radius * math.cos(angle), center + radius * math.sin(angle))
end
for i = 0, 5 do
local angle = i * 2 * math.pi / 6
local radius = 400
AddThingy(center + radius * math.cos(angle), center + radius * math.sin(angle))
end
local t = 1
for z = 0, 40 * 5, 40 do
local c = getColor(t)
t = t - 0.2
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {center, center, z}, 500, 6, c, 0)
end
local z = 0
local t = 0
for r = 60, 20, -10 do
local c = getColor(1.0-t)
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {center, center, z}, r, 6, c, 0)
t = t + 0.25
z = z + 10
end
t = 0
local dt = 0.2
for r = 500, 1100, 20 do
local c = getColor(t)
t = t + dt
if t > 1 then
t = 1
dt = -dt
end
if t < 0 then
t = 0
dt = -dt
end
mh.add_horizontal_regular_polygon_to_mesh(meshes[1], {center, center, 40 * 6}, r, 6, c, 0)
end
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local vector_helpers = require("/static/levels/helpers/vector_helpers.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
require("/static/levels/endless/hexagon/next_round_gate.lua")
local width = 1000fx
local height = 1000fx
local center = 500fx
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.DOUBLE}
function random_inner_position()
return player_helpers.spawn_away_from_players(function()
local angle = angle_helpers.random_angle()
local r =  fmath.random_fixedpoint(150fx, 290fx)
local x,y = vector_helpers.vector_from_angle_and_norm(angle, r)
x = x + center
y = y + center
return x, y
end)
end
function random_outer_position()
return player_helpers.spawn_away_from_players(function()
local angle = angle_helpers.random_angle()
local r =  fmath.random_fixedpoint(290fx, 400fx)
local x,y = vector_helpers.vector_from_angle_and_norm(angle, r)
x = x + center
y = y + center
return x, y
end)
end
pewpew.set_level_size(width, height)
for i = 1, 6 do
local angle1 = angle_helpers.angle_from_ratio_of_tau(i, 6)
local angle2 = angle_helpers.angle_from_ratio_of_tau(i + 1, 6)
local x1, y1 = vector_helpers.vector_from_angle_and_norm(angle1, 500fx)
local x2, y2 = vector_helpers.vector_from_angle_and_norm(angle2, 500fx)
pewpew.add_wall(center + x1, center + y1, center + x2, center + y2)
x1, y1 = vector_helpers.vector_from_angle_and_norm(angle1, 60fx)
x2, y2 = vector_helpers.vector_from_angle_and_norm(angle2, 60fx)
pewpew.add_wall(center + x1, center + y1, center + x2, center + y2)
end
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/hexagon/graphics.lua", 0)
pewpew.customizable_entity_start_spawning(id, 70)
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 10fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player(i, {camera_distance = 50, shield = 3, move_joystick_color = 0x0080ffaa, shoot_joystick_color = 0x0080ffaa})
pewpew.configure_player_ship_weapon(ship, weapon_config)
end
local round_descriptions = {
{mothership_4 = 2, sniper = 1},
{mothership_7 = 2, sniper = 2, cannon_box = true},
{mothership_4 = 1,  mothership_7 = 1, bomb = true},
{mothership_7 = 2, inertiac = 1},
{mothership_4 = 2, mothership_7 = 2, shield_box = true, cannon_box = true},
{mothership_4 = 2, inertiac = 1, cannon_box = true},
{mothership_4 = 1, sniper = 1, inertiac = 3, bomb = true},
{mothership_4 = 3, mothership_7 = 3, sniper = 3, cannon_box = true},
{mothership_4 = 3, mothership_7 = 3, inertiac = 2, shield_box = true, cannon_box = true},
function CreateEntitiesForRound(round_index, iteration)
local round_description = round_descriptions[round_index]
if round_description.mothership_4 ~= nil then
for i = 1, round_description.mothership_4 + iteration do
local x, y = random_inner_position()
pewpew.new_mothership(x, y, pewpew.MothershipType.FOUR_CORNERS, angle_helpers.random_angle())
end
end
if round_description.mothership_7 ~= nil then
for i = 1, round_description.mothership_7 + iteration do
local x, y = random_inner_position()
pewpew.new_mothership(x, y, pewpew.MothershipType.SEVEN_CORNERS, angle_helpers.random_angle())
end
end
if round_description.inertiac ~= nil then
for i = 1, round_description.inertiac + iteration do
local x, y = random_inner_position()
pewpew.new_inertiac(x, y, fmath.random_fixedpoint(80fx/100fx, 1fx), angle_helpers.random_angle())
end
end
if round_description.sniper ~= nil then
for i = 1, round_description.sniper + iteration do
local x, y = random_inner_position()
pewpew.new_wary(x, y)
end
end
if round_description.cannon_box ~= nil then
local x, y = random_outer_position()
pewpew.new_bonus(x, y, pewpew.BonusType.WEAPON, {cannon = pewpew.CannonType.TRIPLE, frequency = pewpew.CannonFrequency.FREQ_15, weapon_duration = 100})
end
local number_of_shield_boxes = 0
if round_description.shield_box ~= nil then
number_of_shield_boxes = 1
end
for i = 1, number_of_shield_boxes do
local x, y = random_outer_position()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {})
end
if round_description.bomb ~= nil then
local x, y = random_inner_position()
pewpew.new_bomb(x, y, pewpew.BombType.FREEZE)
end
end
local round_count = -1
local round_time = 1
local gate = nil
gate = NextRoundGate:new(width / 2fx, (height / 2fx) - 150fx, function()
round_time = 0
round_count = round_count + 1
end, 0)
multi_helpers.configure_reinstantiation(0, random_outer_position, function(ship, player_id)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(player_id, {shield = 1})
end)
pewpew.add_update_callback(
function()
player_helpers.stop_level_if_players_lost()
round_time = round_time + 1
if round_time == 1 then
local x, y = random_inner_position()
gate = NextRoundGate:new(
x, y, function()
if player_helpers.all_players_have_lost() then
return
end
round_time = 0
round_count = round_count + 1
end, round_count)
local iterations = round_count // #round_descriptions
local round_index = 1 + (round_count % #round_descriptions)
CreateEntitiesForRound(round_index, iterations * 2)
multi_helpers.spawn_reinstantiation_boxes_if_necessary()
end
if gate.enabled == false then
gate.enabled = true
player_helpers.add_arrow(gate.handle, 0x50ff40ff)
end
end)
require("/static/levels/entities/entity.lua")
NextRoundGate = {}
function NextRoundGate:new(x, y, callback, round_count)
local o = Entity:new()
o.update = NextRoundGate.update
pewpew.entity_set_position(o.handle, x, y)
pewpew.customizable_entity_set_mesh(
o.handle, "/static/levels/endless/hexagon/next_round_gate_graphics.lua", 0)
pewpew.customizable_entity_configure_music_response(o.handle, {scale_x_start = 1fx, scale_x_end = 3fx, scale_y_start = 1fx, scale_y_end = 2fx})
pewpew.customizable_entity_start_spawning(o.handle, 0)
pewpew.entity_set_radius(o.handle, 30fx)
pewpew.customizable_entity_set_mesh_scale(o.handle, 1fx/10fx)
o.callback = callback
o.frame = 0
o.time = 0
o.enabled = false
o.bonus = 3000 + 110 * round_count
o.score_x = x
o.score_y = y - 34fx
o.score_scale = 6fx/10fx
local score_label_handle = pewpew.new_customizable_entity(o.score_x, o.score_y)
o.score_label_handle = score_label_handle
pewpew.customizable_entity_set_mesh_scale(o.score_label_handle, o.score_scale)
o.getScore = function(self)
return self.bonus
end
pewpew.customizable_entity_set_player_collision_callback(
o.handle, function(sdfsdf, player_id, entity_id)
if o.enabled == false or o.must_be_destroyed == true then
return
end
o.callback()
o:destroy(30)
pewpew.play_sound("/static/sounds/hexagon_gate.lua", 0, x, y)
pewpew.create_explosion(x, y, 0x5beeffff, 1fx, 80)
pewpew.customizable_entity_start_exploding(o.score_label_handle, 1)
pewpew.entity_destroy(o.score_label_handle)
local score_delta = o:getScore()
pewpew.increase_score_of_player(player_id, score_delta)
pewpew.new_floating_message(o.score_x, o.score_y, "#5beeffff" .. score_delta, {scale = o.score_scale * (11fx/10fx)})
end)
return o
end
function NextRoundGate:update()
self.bonus = self.bonus - 10
local v = self:getScore()
if self.must_be_destroyed then
return
end
if v <= 0 then
self.callback()
self:destroy(30)
pewpew.customizable_entity_start_exploding(self.score_label_handle, 1)
pewpew.entity_destroy(self.score_label_handle)
return
end
pewpew.customizable_entity_set_string(self.score_label_handle, "#5beeffff" .. v)
if self.enabled and self.time < 30 then
pewpew.customizable_entity_set_mesh_scale(self.handle, (3fx + self.time) / 30fx)
self.time = self.time + 1
self.score_y = self.score_y - 1
self.score_scale = self.score_scale + 1fx/60fx
pewpew.entity_set_position(self.score_label_handle, self.score_x, self.score_y)
pewpew.customizable_entity_set_mesh_scale(self.score_label_handle, self.score_scale)
end
pewpew.customizable_entity_set_flipping_meshes(
self.handle, "/static/levels/endless/hexagon/next_round_gate_graphics.lua", self.frame,
self.frame + 1)
self.frame = (self.frame + 2) % 10
end
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local ch = require("/static/graphics/helpers/color_helpers.lua")
meshes = {}
local radius = 30
local c = 0x0088ffff
for frame = 1, 10 do
local mesh = mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0, 0, 0}, radius  , 6, c, 0)
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0, 0, 0}, radius + 2  , 6, c, 0)
for z = 0, 100, 50 do
local final_z = z + frame * 5
local color = ch.make_color_with_alpha(c, 150 - final_z)
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0, 0, final_z * 3}, radius, 6, color, 0)
mh.add_horizontal_regular_polygon_to_mesh(mesh, {0, 0, -final_z * 3}, radius, 6, color, 0)
end
table.insert(meshes, mesh)
end
local c = {}
c.width = 1200fx
c.height = 900fx
return clocal constants = require("/static/levels/endless/oasis/constants.lua")
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local w = fmath.to_int(constants.width)
local h = fmath.to_int(constants.height)
local f = helpers.add_line_to_mesh
local nx = w // 6
local ny = h // 6
local xf = w / nx
local yf = h / ny
local colors1 = {{0xff80ff30,0xff80ff30}, {0x00ff8030, 0x00ff8030}, {0x0080ff30, 0x0080ff30}}
local colors2 = {{0xff80ff90,0xff80ff90}, {0x00ff8090, 0x00ff8090}, {0x0080ff90, 0x0080ff90}}
function create_mesh(x_start, y_start, width, height, z2)
local colors
if z2 == 0 then
colors = colors1
else
colors = colors2
end
local m = helpers.new_mesh()
for y = y_start, y_start + height, 1 do
for x = x_start, x_start + width, 1 do
local r = (x ~ y) % 13
if r > 2 then
goto continue
end
local c = colors[r + 1]
local x2 = x * xf
local y2 = y * yf
local z = -r * 30
f(m, {{x2,y2,z},{x2+2,y2+2,z + z2}}, c, false)
::continue::
end
end
return m
end
local margin = 100
local margin_z = 60
meshes = {
create_mesh(0, 0, nx, ny, 0),
create_mesh(nx, -margin, margin, ny + margin * 2, margin_z),
create_mesh(-margin, -margin, margin, ny + margin * 2, margin_z),
create_mesh(0, ny, nx, margin, margin_z),
create_mesh(0, -margin, nx, margin, margin_z),
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local zone = require("/static/levels/endless/oasis/zone.lua")
local constants = require("/static/levels/endless/oasis/constants.lua")
local width = constants.width
local height = constants.height
function random_zone_x()
return fmath.random_fixedpoint(120fx, width - 120fx)
end
function random_zone_y()
return fmath.random_fixedpoint(120fx, height - 120fx)
end
function random_small_enemy_spawn()
return zone.spawn_outside_zones(width, height, 10fx, 100fx)
end
function random_large_enemy_spawn()
return zone.spawn_outside_zones(width, height, 10fx, 130fx)
end
function get_exploder_kind()
local n = zone.zone_counter
local r = fmath.random_int(0, 10)
if n < 10 or r < 5 then
return pewpew.ExploderType.SMALL
elseif n < 20 or r < 8  then
return pewpew.ExploderType.MEDIUM
else
return pewpew.ExploderType.LARGE
end
end
function new_baf(t)
local x,y = random_small_enemy_spawn()
local angle = angle_helpers.random_angle()
local r = fmath.random_int(0, 10)
if t < 1800 / 10 or r < 5 then
pewpew.new_baf(x,y,angle,2fx,-1)
elseif t < 3600 / 10 or r < 8  then
pewpew.new_baf_blue(x,y,angle,2fx,-1)
else
pewpew.new_baf_red(x,y,angle,2fx,-1)
end
end
local weapon_config = {}
pewpew.set_level_size(width, height)
local main_background = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(main_background, "/static/levels/endless/oasis/graphics.lua", 0)
pewpew.customizable_entity_start_spawning(main_background, 85)
for i = 1,4 do
local border_mesh = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(border_mesh, "/static/levels/endless/oasis/graphics.lua", i)
pewpew.customizable_entity_start_spawning(border_mesh, 255)
pewpew.customizable_entity_configure_music_response(border_mesh, {scale_z_start = 1fx, scale_z_end = 3fx/2fx})
end
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 2fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player(i, {camera_distance = 0fx, shield = 3, zoom = 300fx, move_joystick_color = 0x2040ffff, shoot_joystick_color = 0x2040ffff})
pewpew.configure_player_ship_weapon(ship, weapon_config)
end
multi_helpers.configure_reinstantiation(0, random_small_enemy_spawn, function(ship, player_id)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(player_id, {shield = 1})
end)
local t = 0
local baf_per_minute = 30
local exploder_time = fmath.random_int(1350, 1500)
local crowder_time = fmath.random_int(100, 400)
local rolling_cube_time = 300
local baf_time = 10
local shield_bonus_time = 100
pewpew.add_update_callback(
function()
player_helpers.stop_level_if_players_lost()
t = t + 1
if t % 300 == 299 then
baf_per_minute = baf_per_minute + 5
multi_helpers.spawn_reinstantiation_boxes_if_necessary()
end
if t % 100 == 10 then
local number_of_zones = 5 - t // 3000
if zone.zones_active < number_of_zones or zone.zones_active < 2 then
local x,y = zone.spawn_outside_zones(width,height,80fx,165fx)
zone.new(x, y)
end
end
if t == shield_bonus_time then
shield_bonus_time = t + 300
local x,y = random_small_enemy_spawn()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {number_of_shields = 1})
end
if t == baf_time then
baf_time = t + (1800 // baf_per_minute)
for i = 0,1 do
new_baf(t)
end
end
if t == rolling_cube_time then
rolling_cube_time = rolling_cube_time + 300
local x,y = random_small_enemy_spawn()
pewpew.new_rolling_cube(x, y)
end
if t == crowder_time then
crowder_time = crowder_time + fmath.random_int(200,900)
local n = 10 - pewpew.get_entity_count(pewpew.EntityType.CROWDER)
while n > 0 do
local x,y = random_small_enemy_spawn()
pewpew.new_crowder(x,y)
n = n - 1
end
end
if t == exploder_time then
exploder_time = exploder_time + fmath.random_int(200,900)
local n = 10 - pewpew.get_entity_count(pewpew.EntityType.EXPLODER)
while n > 0 do
local x,y = random_small_enemy_spawn()
pewpewinternal.new_exploder(x,y, get_exploder_kind())
n = n - 1
end
end
if t > 30 * 6 and t % 300 == 1 then
local x,y = random_small_enemy_spawn()
pewpew.new_inertiac(x, y, 1fx, angle_helpers.random_angle())
end
if t > 30 * 15 and t % 100 == 1 then
local x,y = random_large_enemy_spawn()
local r = fmath.random_int(0, 18000)
if t > r then
pewpew.new_super_mothership(x, y, pewpew.MothershipType.FOUR_CORNERS, angle_helpers.random_angle())
else
pewpew.new_mothership(x, y, pewpew.MothershipType.FOUR_CORNERS, angle_helpers.random_angle())
end
end
zone.update()
end)local o = {}
o.zones = {}
o.zone_counter = 0
o.zones_active = 0
o.new = function(x, y)
o.zones_active = o.zones_active + 1
o.zone_counter = o.zone_counter + 1
local id
if o.zone_counter > 10 and o.zone_counter % 6 == 5 then
id = pewpew.new_weapon_zone(x, y, pewpew.CannonType.LASER, pewpew.CannonFrequency.FREQ_5, { number_of_sides = 6 })
else
id = pewpew.new_weapon_zone(x, y, pewpew.CannonType.DOUBLE, pewpew.CannonFrequency.FREQ_30)
end
o.zones[id] = { x, y }
end
o.update = function()
for k, v in pairs(o.zones) do
if not pewpew.entity_get_is_alive(k) then
o.zones_active = o.zones_active - 1
o.zones[k] = nil
end
end
end
o.spawn_outside_zones = function(w, h, margin, distance)
local square_min_distance = distance * distance
local best_square_length = -1fx
local best_x = 0fx
local best_y = 0fx
for j = 1, 20 do
local current_x = fmath.random_fixedpoint(margin, w - margin)
local current_y = fmath.random_fixedpoint(margin, h - margin)
local current_square_length = 999999fx
for k, v in pairs(o.zones) do
local pos = v
local dx = current_x - pos[1]
local dy = current_y - pos[2]
local square_length = dx * dx + dy * dy
if square_length < current_square_length then
current_square_length = square_length
end
end
if current_square_length > best_square_length then
if current_square_length > square_min_distance then
return current_x, current_y
end
best_x = current_x
best_y = current_y
best_square_length = current_square_length
end
end
return best_x, best_y
end
return o
local o = {}
o.level_width = 1200fx
o.level_height = 1200fx
o.level_disks = {
return olocal constants = require("/static/levels/endless/pandemonium/constants.lua")
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local colors_helpers = require("/static/graphics/helpers/color_helpers.lua")
local w = fmath.to_int(constants.level_width)
local h = fmath.to_int(constants.level_height)
local radius = w / 2
local mesh = helpers.new_mesh()
local mesh_animated = helpers.new_mesh()
function add_circle_to_meshes(x, y, radius, number_of_points)
local border_color = 0xff003080
helpers.add_horizontal_regular_polygon_to_mesh(mesh, {x, y, 0}, radius, number_of_points, border_color, 0)
helpers.add_horizontal_regular_polygon_to_mesh(mesh_animated,  {x, y, 10}, radius, number_of_points, 0xff003040, 0)
helpers.add_horizontal_regular_polygon_to_mesh(mesh_animated,  {x, y, -10}, radius, number_of_points, 0xff003040, 0)
helpers.add_horizontal_regular_polygon_to_mesh(mesh_animated,  {x, y, 20}, radius, number_of_points, 0xff003020, 0)
helpers.add_horizontal_regular_polygon_to_mesh(mesh_animated,  {x, y, -20}, radius, number_of_points, 0xff003020, 0)
end
for i =1,#constants.level_disks do
constants.level_disks[i][1] = constants.level_disks[i][1] - radius
constants.level_disks[i][2] = constants.level_disks[i][2] - radius
end
add_circle_to_meshes(0,0, radius, 100)
for i =1,#constants.level_disks do
local radius = constants.level_disks[i][3]
local number_of_points = constants.level_disks[i][4]
add_circle_to_meshes(constants.level_disks[i][1], constants.level_disks[i][2], radius, number_of_points)
end
function GetZAndColor(x, y)
local d = math.sqrt(x*x + y*y) - radius
local z = math.atan(d / 40)
for i =1,#constants.level_disks do
local dx = constants.level_disks[i][1]-x
local dy = constants.level_disks[i][2]-y
local d2 = math.sqrt(dx*dx + dy*dy) - constants.level_disks[i][3]
z = z - math.atan(d2 / 40) + 1.45
end
color = colors_helpers.make_color_with_hsv(z * 100 + 700, 1, 1, 255)
local alpha = 0xff
if z < 0 then
alpha = z * 180
end
return z, alpha
end
for x = -radius * 1.5, radius * 1.5, 30 do
local vertexes = {}
local colors = {}
local previous_z = 99999
for y = -radius * 1.5, radius * 1.5, 10 do
local z, alpha = GetZAndColor(x, y)
if math.abs(previous_z - z) > 0.01 or y >= radius * 1.5 - 10 then
table.insert(vertexes, {x, y, z * 300})
table.insert(colors, colors_helpers.make_color_with_alpha(color, alpha))
previous_z = z
end
end
helpers.add_line_to_mesh(mesh, vertexes, colors, false)
end
meshes = {mesh, mesh_animated}
local constants = require("/static/levels/endless/pandemonium/constants.lua")
local collisions = require("/static/levels/helpers/collision_helpers.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
pewpew.set_level_size(constants.level_width, constants.level_height)
local level_radius = constants.level_width / 2fx
collisions.add_colision_polygon({level_radius, level_radius}, level_radius, 80)
for i =1,#constants.level_disks do
local center = {fmath.to_fixedpoint(constants.level_disks[i][1]), fmath.to_fixedpoint(constants.level_disks[i][2])}
local radius = fmath.to_fixedpoint(constants.level_disks[i][3])
local number_of_points = constants.level_disks[i][4]
collisions.add_colision_polygon(center, radius, number_of_points)
end
local corners = {{10fx,10fx}, {constants.level_width - 10fx, 10fx}, {constants.level_width - 10fx, constants.level_height - 10fx}, {10fx, constants.level_height - 10fx}}
local spawn_locations = {}
local disks_square_radiuses = {}
for i = 1, #constants.level_disks do
local r = fmath.to_fixedpoint(constants.level_disks[i][3] + 10)
disks_square_radiuses[i] = r * r
end
local level_radius_with_margin = level_radius - 40fx
local square_level_radius_with_margin = level_radius_with_margin * level_radius_with_margin
while #spawn_locations < 100 do
local x = fmath.random_fixedpoint(10fx, constants.level_width - 10fx)
local y = fmath.random_fixedpoint(10fx, constants.level_height - 10fx)
local in_disk = false
local dx = level_radius - x
local dy = level_radius - y
if dx*dx + dy*dy < square_level_radius_with_margin then
for i = 1, #disks_square_radiuses do
local dx = fmath.to_fixedpoint(constants.level_disks[i][1]) - x
local dy = fmath.to_fixedpoint(constants.level_disks[i][2]) - y
local d = dx * dx + dy * dy
if d < disks_square_radiuses[i] then
in_disk = true
break
end
end
if in_disk == false then
table.insert(spawn_locations, table.pack(x, y))
end
end
end
function get_random_spawn_location_on_periphery()
local r = level_radius - 10fx
local angle = fmath.random_fixedpoint(0fx, 100fx)
local si,co = fmath.sincos(angle)
local x = level_radius + co * r
local y = level_radius + si * r
return x ,y
end
function get_random_spawn_location()
return player_helpers.spawn_away_from_players(
function()
return table.unpack(spawn_locations[fmath.random_int(1, #spawn_locations)])
end
end
function get_random_bonus_spawn()
local x,y = get_random_spawn_location()
x = x + fmath.random_fixedpoint(-20fx, 20fx)
y = y + fmath.random_fixedpoint(-20fx, 20fx)
return x,y
end
function new_shield_bonus()
local x,y = get_random_bonus_spawn()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {})
end
function new_weapon_bonus(freq_can_be_higher)
local x,y = get_random_spawn_location()
local config
local r = fmath.random_int(0, 2)
if r == 0 then
config = {cannon = pewpew.CannonType.TRIPLE, frequency = pewpew.CannonFrequency.FREQ_10, weapon_duration = 150}
elseif r == 1 then
config = {cannon = pewpew.CannonType.LASER, frequency = pewpew.CannonFrequency.FREQ_3, weapon_duration = 150}
elseif r == 2 then
config = {cannon = pewpew.CannonType.SHOTGUN, frequency = pewpew.CannonFrequency.FREQ_3, weapon_duration = 300}
end
if freq_can_be_higher == true then
config.frequency = config.frequency - fmath.random_int(0, 2)
end
pewpew.new_bonus(x, y, pewpew.BonusType.WEAPON, config)
end
function new_speed_bonus()
local config = {speed_factor = 1.1500fx, speed_duration = 200}
local x,y = get_random_bonus_spawn()
pewpew.new_bonus(x, y, pewpew.BonusType.SPEED, config)
end
local background = pewpew.new_customizable_entity(level_radius, level_radius)
pewpew.customizable_entity_set_mesh(background, "/static/levels/endless/pandemonium/graphics.lua", 0)
pewpew.customizable_entity_start_spawning(background, 0)
local animated_background = pewpew.new_customizable_entity(level_radius, level_radius)
pewpew.customizable_entity_set_mesh(animated_background, "/static/levels/endless/pandemonium/graphics.lua", 1)
pewpew.customizable_entity_start_spawning(animated_background, 0)
pewpew.customizable_entity_configure_music_response(animated_background, {scale_z_start = 1fx, scale_z_end = 10fx})
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_7_5, cannon = pewpew.CannonType.SINGLE}
multi_helpers.configure_reinstantiation(0, get_random_bonus_spawn, function(ship, player_id)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(player_id, {shield = 1})
end)
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({constants.level_width / 2fx, constants.level_height / 2fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player(0, {camera_distance = 100fx, shield = 3, move_joystick_color = 0xff104080, shoot_joystick_color = 0xff104080})
pewpew.configure_player_ship_weapon(ship, weapon_config)
end
function new_spinies_on_periphery(n)
for i=1,n do
local x,y = get_random_spawn_location_on_periphery()
pewpew.new_spiny(x, y, 0fx, 3fx)
end
end
function new_spinies(n)
for i=1,n do
local x,y = get_random_spawn_location()
pewpew.new_spiny(x, y, 0fx, 3fx)
end
end
function new_motherships(n)
for i=1,n do
local x,y = get_random_spawn_location()
local angle = fmath.random_fixedpoint(0fx, 100fx)
local types = {pewpew.MothershipType.THREE_CORNERS, pewpew.MothershipType.FOUR_CORNERS, pewpew.MothershipType.FIVE_CORNERS, pewpew.MothershipType.SIX_CORNERS, pewpew.MothershipType.SEVEN_CORNERS}
local type = types[fmath.random_int(1, #types)]
pewpew.new_mothership(x, y, type, angle)
end
end
function new_super_motherships(n)
for i=1,n do
local x,y = get_random_spawn_location()
local angle = fmath.random_fixedpoint(0fx, 100fx)
local types = {pewpew.MothershipType.THREE_CORNERS, pewpew.MothershipType.THREE_CORNERS, pewpew.MothershipType.FOUR_CORNERS, pewpew.MothershipType.FIVE_CORNERS, pewpew.MothershipType.FIVE_CORNERS, pewpew.MothershipType.SEVEN_CORNERS, pewpew.MothershipType.SEVEN_CORNERS}
local type = types[fmath.random_int(1, #types)]
pewpew.new_super_mothership(x, y, type, angle)
end
end
function maintain_spiny_count_on_periphery(n)
local count = pewpew.get_entity_count(pewpew.EntityType.SPINY)
local delta = n - count
if delta > 0 then
new_spinies_on_periphery(delta)
end
end
function maintain_spiny_count(n)
local count = pewpew.get_entity_count(pewpew.EntityType.SPINY)
local delta = n - count
if delta > 0 then
new_spinies(delta)
end
end
function maintain_mothership_count(n)
local count = pewpew.get_entity_count(pewpew.EntityType.MOTHERSHIP)
local delta = n - count
if delta > 0 then
new_motherships(delta)
end
end
function maintain_super_mothership_count(n)
local count = pewpew.get_entity_count(pewpew.EntityType.SUPER_MOTHERSHIP)
local delta = n - count
if delta > 0 then
new_super_motherships(delta)
end
end
local waves_time = 0
local waves = {}
local current_waves = 7 - 6
new_spinies_on_periphery(15)
waves[1] = function()
maintain_spiny_count(10)
maintain_mothership_count(4)
if waves_time == 300 then
new_shield_bonus()
go_to_next_wave()
end
end
waves[2] = function()
if waves_time == 0 then
maintain_spiny_count(10)
end
maintain_mothership_count(10)
if waves_time == 300 then
new_shield_bonus()
go_to_next_wave()
new_spinies_on_periphery(20)
end
end
waves[3] = function()
maintain_spiny_count(15)
maintain_mothership_count(15)
if waves_time == 600 then
new_shield_bonus()
go_to_next_wave()
end
if waves_time % 200 == 10 then
new_weapon_bonus(false)
end
if waves_time % 400 == 110 then
new_shield_bonus()
end
end
waves[4] = function()
if waves_time < 30 then
new_spinies(1)
end
if waves_time == 100 then
new_weapon_bonus(false)
go_to_next_wave()
new_shield_bonus()
end
end
waves[5] = function()
maintain_mothership_count(13)
maintain_super_mothership_count(1)
if waves_time % 200 == 110 then
new_weapon_bonus(false)
end
if waves_time == 400 then
go_to_next_wave()
new_shield_bonus()
end
end
waves[6] = function()
maintain_super_mothership_count(4)
if waves_time == 400 then
go_to_next_wave()
new_shield_bonus()
end
end
waves[7] = function()
local extra_mother_ships = waves_time // 300
local extra_super_mother_ships = waves_time // 500
maintain_super_mothership_count(1 + extra_super_mother_ships)
maintain_mothership_count(6 + extra_mother_ships)
local remainder = waves_time % 180
if remainder == 90 then
new_weapon_bonus(true)
new_shield_bonus()
maintain_spiny_count_on_periphery(30)
end
if remainder == 30 then
new_speed_bonus()
end
if waves_time % 1300 == 179 then
local x,y = get_random_spawn_location()
pewpew.new_bomb(x, y, pewpew.ExplosionType.FREEZE)
end
end
function go_to_next_wave()
current_waves = current_waves + 1
waves_time = -1
end
pewpew.add_update_callback(
function()
player_helpers.stop_level_if_players_lost()
multi_helpers.reinstantiation_update()
waves[current_waves]()
waves_time  = waves_time + 1
end)local constants = require("/static/levels/endless/partition/constants.lua")
local c = 0x00ff80ff
meshes = {
vertexes = {{0,0}, {constants.width,0}, {constants.width,constants.height}, {0,constants.height}},
colors = {c, c, c, c},
segments = {{0,1,2,3,0}}
local voronoi = require("/static/levels/endless/partition/voronoi.lua")
local m = {}
m.vertexes = {}
m.segments = {}
m.colors = {}
local points_list = {}
X0 = -500
X1 = 500
Y0 = -500
Y1 = 500
local NUMPOINT = 200
for i = 1,NUMPOINT do
points_list[i] = {x = math.random(X0,X1) + math.random(),y = math.random(Y0,Y1) + math.random(), dx = 0, dy=0}
end
vertex, segments = voronoi(points_list)
function randomColor(x,y)
local x = math.floor(x)
local y = math.floor(y)
local b = (x * 6113 + y * 9679) % 256
local g = (x * 8863 + y * 11173) % 256
return 0x0000001f + b*256 +  g*65536
end
local index = 0
for i = 1,#segments do
if segments[i].done then
table.insert(m.vertexes, {segments[i].startPoint.x,segments[i].startPoint.y})
table.insert(m.vertexes, {segments[i].endPoint.x,segments[i].endPoint.y})
table.insert(m.colors, randomColor(segments[i].startPoint.x,segments[i].startPoint.y))
table.insert(m.colors, randomColor(segments[i].endPoint.x,segments[i].endPoint.y))
table.insert(m.segments, {index, index + 1})
index = index + 2
end
end
meshes = {
m
local voronoi = require("/static/levels/endless/partition/voronoi.lua")
local constants = require("/static/levels/endless/partition/constants.lua")
local m = {}
m.vertexes = {}
m.segments = {}
m.colors = {}
local m2 = {}
m2.vertexes = {}
m2.segments = {}
m2.colors = {}
local points_list = {}
X0 = -350
X1 = constants.width + 350
Y0 = -250
Y1 = constants.height + 250
local NUMPOINT = 300
local i = 1
while i < NUMPOINT do
local xx = math.random(X0,X1)
local yy = math.random(Y0,Y1)
if xx > 0 and xx < constants.width and yy > 0 and yy < constants.height then
i = i - 1
else
points_list[i] = {x = xx + math.random(), y = yy + math.random(), dx = 0, dy=0}
end
i = i + 1
end
vertex, segments = voronoi(points_list)
function findIntersect(ax, ay, bx, by, cx, cy, dx, dy)
local d = (ax-bx)*(cy-dy)-(ay-by)*(cx-dx)
if d == 0 then
return false
end
local a, b = ax*by-ay*bx, cx*dy-cy*dx
local x = (a*(cx-dx) - b*(ax-bx))/d
local y = (a*(cy-dy) - b*(ay-by))/d
if x - 0.1 <= math.max(ax, bx) and x + 0.1 >= math.min(ax, bx) and
x - 0.1 <= math.max(cx, dx) and x + 0.1 >= math.min(cx, dx) then
return x, y
end
return false
end
local centerX = constants.width / 2
local centerY = constants.height / 2
function computeZ(x,y)
local dx = math.abs(centerX - x) - centerX
local dy = math.abs(centerY - y) - centerY
local d = math.max(dx, dy) / 15
return d * d
end
local c1 = 0x00ff80ff
local c2 = 0xffffffff
local index = 0
for i = 1,#segments do
if segments[i].done then
local x1 = segments[i].startPoint.x
local x2 = segments[i].endPoint.x
local y1 = segments[i].startPoint.y
local y2 = segments[i].endPoint.y
local z1 = computeZ(x1,y1)
local z2 = computeZ(x2,y2)
local p1_inside = x1 > 0 and x1 < constants.width and y1 > 0 and y1 < constants.height
local p2_inside = x2 > 0 and x2 < constants.width and y2 > 0 and y2 < constants.height
if not p1_inside or not p2_inside then
if p1_inside or p2_inside then
local x_intersec, y_intersec
local x_tmp, y_tmp = findIntersect(x1, y1, x2, y2, 0,0,constants.width,0)
if x_tmp == false then
x_tmp, y_tmp = findIntersect(x1, y1, x2, y2, 0,constants.height,constants.width,constants.height)
if x_tmp == false then
x_tmp, y_tmp = findIntersect(x1, y1, x2, y2, 0,0,0,constants.height)
if x_tmp == false then
x_tmp, y_tmp = findIntersect(x1, y1, x2, y2, constants.width,0,constants.width,constants.height)
end
end
end
if x_tmp ~= false then
x_intersec = x_tmp
y_intersec = y_tmp
if p1_inside then
x1 = x_intersec
y1 = y_intersec
z1 = 0
else
x2 = x_intersec
y2 = y_intersec
z2 = 0
end
end
end
table.insert(m.vertexes, {x1, y1, z1})
table.insert(m.vertexes, {x2, y2, z2})
table.insert(m.colors, c1)
table.insert(m.colors, c1)
table.insert(m.segments, {index, index + 1})
index = index + 2
end
end
end
for i = 1,#points_list do
table.insert(m2.segments, {#m2.vertexes, #m2.vertexes + 1})
local x = points_list[i].x
local y = points_list[i].y
local z = computeZ(x, y)
table.insert(m2.vertexes, {x-1, y-1, z})
table.insert(m2.vertexes, {x+1, y+1, z})
table.insert(m2.colors, c2)
table.insert(m2.colors, c2)
end
meshes = {
m,
m2,
return {width = 1000, height = 900}local constants = require("/static/levels/endless/partition/constants.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local width = fmath.to_fixedpoint(constants.width)
local height = fmath.to_fixedpoint(constants.height)
pewpew.set_level_size(width, height)
do
local z = -500fx
local angle = 0fx
for i = 0, 4 do
local background = pewpew.new_customizable_entity(width/2fx, height/2fx)
pewpew.customizable_entity_set_mesh(background, "/static/levels/endless/partition/background2.lua", 0)
pewpew.customizable_entity_set_mesh_z(background, z)
pewpew.customizable_entity_set_mesh_angle(background , angle , 0.1000fx , 0fx , 1fx)
pewpew.customizable_entity_set_mesh_scale(background, 2fx)
z = z - 500fx
angle = angle + 10fx
end
end
local bar = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(bar, "/static/levels/endless/partition/background3.lua", 0)
pewpew.customizable_entity_configure_music_response(bar, {color_start = 0xffffff66, color_end = 0xffffffff})
local dots = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(dots, "/static/levels/endless/partition/background3.lua", 1)
pewpew.customizable_entity_configure_music_response(dots, {color_start = 0xff0000ff, color_end = 0x00ffffff, scale_z_start = 1fx, scale_z_end = 1.100fx})
local background = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(background, "/static/levels/endless/partition/background.lua", 0)
local ship_init = function(ship)
pewpew.configure_player_ship_wall_trail(ship, {wall_length = 2000})
end
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 2fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player(i, {camera_distance = 100fx, shield = 3, move_joystick_color = 0x80ff8080, shoot_joystick_color = 0x80ff8080})
ship_init(ship)
end
multi_helpers.configure_reinstantiation(0,
function()
return width/2fx - 40fx, height/2fx
end,
ship_init)
local function getRandomCorner()
local v = fmath.random_int(0, 3)
local x = 10fx
local y = 10fx
if v > 1 then
x = width - 10fx
end
if v % 2 == 0 then
y = height - 10fx
end
return x, y
end
local function getRandomPosition()
return fmath.random_fixedpoint(50fx, width-50fx), fmath.random_fixedpoint(50fx, height-50fx)
end
local function spawnPacer(spawn_per_min)
return {fmath.random_int(1, 1800 / spawn_per_min), spawn_per_min}
end
local function mustSpawn(pacer, t)
if t > pacer[1] then
local thirty_sec_count = t // 900
local adjustedSpawnPerMinute = (pacer[2] * (10 + thirty_sec_count)) // 10
pacer[1] = t + (1800 // adjustedSpawnPerMinute)
return true
end
return false
end
local cube_pacer = spawnPacer(10)
local sphere_pacer = spawnPacer(2)
local crowder_pacer = spawnPacer(10)
local inertiac_pacer = spawnPacer(10)
local speed_bonus_pacer = spawnPacer(10)
local shield_bonus_pacer = spawnPacer(2)
shield_bonus_pacer[1] = 1000
local bomb_pacer = spawnPacer(1)
local t = 0
pewpew.add_update_callback(function()
if pewpew.get_time() % 8 == 0 and player_helpers.all_players_have_lost() then
pewpew.stop_game()
t = -1
end
if t % 150 == 42 then
multi_helpers.spawn_reinstantiation_boxes_if_necessary()
end
if mustSpawn(cube_pacer, t) then
local x,y = getRandomCorner()
pewpew.new_rolling_cube(x,y)
end
if mustSpawn(sphere_pacer, t) then
for i=0,10 do
local x,y = getRandomPosition()
pewpew.new_rolling_sphere(x, y, fmath.random_fixedpoint(0fx, 10fx), 1fx)
end
end
if mustSpawn(crowder_pacer, t) then
local x,y = getRandomCorner()
for i=0,4+t//300 do
pewpew.new_crowder(x,y)
end
end
if mustSpawn(inertiac_pacer, t) then
local x,y = getRandomPosition()
pewpew.new_inertiac(x,y,1fx,1fx)
end
if mustSpawn(speed_bonus_pacer, t) then
local config = {speed_factor = 1.1500fx, speed_duration = 200}
local x,y = getRandomPosition()
pewpew.new_bonus(x, y, pewpew.BonusType.SPEED, config)
pewpew.new_wary(x,y)
end
if mustSpawn(shield_bonus_pacer, t) then
local x,y = getRandomPosition()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {})
end
if mustSpawn(bomb_pacer, t) then
local x,y = getRandomPosition()
pewpew.new_bomb(x, y, pewpew.BombType.SMALL_ATOMIZE)
end
if t >= 0 then
t = t + 1
end
end)
local Heap = {}
function Heap:new()
o = {heap = {}, nodes = {}}
setmetatable(o, self)
self.__index = self
return o
end
function Heap:push(k, v)
assert(v ~= nil, "cannot push nil")
local t = self.nodes
local h = self.heap
local n = #h + 1
local p = (n - n % 2) / 2
h[n] = k
t[k] = v
while n > 1 and t[h[p]] > v do
h[p], h[n] = h[n], h[p]
n = p
p = (n - n % 2) / 2
end
end
function Heap:pop()
local t = self.nodes
local h = self.heap
local s = #h
assert(s > 0, "cannot pop from empty heap")
local e = h[1]
local r = t[e]
local v = t[h[s]]
h[1] = h[s]
h[s] = nil
t[e] = nil
s = s - 1
local n = 1
local p = 2 * n
if s > p and t[h[p]] > t[h[p + 1]] then
p = 2 * n + 1
end
while s >= p and t[h[p]] < v do
h[p], h[n] = h[n], h[p]
n = p
p = 2 * n
if s > p and t[h[p]] > t[h[p + 1]] then
p = 2 * n + 1
end
end
return e, r
end
function Heap:isEmpty()
return self.heap[1] == nil
end
local DoubleLinkedList = {}
function DoubleLinkedList:new()
o = {first = nil, last = nil}
setmetatable(o, self)
self.__index = self
return o
end
function DoubleLinkedList:insertAfter(node, data)
local new = {prev = node, next = node.next, x = data.x, y = data.y }
node.next = new
if node == self.last then
self.last = new
else
new.next.prev = new
end
return new
end
function DoubleLinkedList:insertAtStart(data)
local new = {prev = nil, next = self.first, x = data.x, y = data.y}
if not self.first then
self.first = new
self.last = new
else
self.first.prev = new
self.first = new
end
return new
end
function DoubleLinkedList:delete(node)
if node == self.first then
self.first = node.next
else
node.prev.next = node.next
end
if node == self.last then
self.last = node.prev
else
node.next.prev = node.prev
end
end
function DoubleLinkedList:nextNode(node)
return (not node and self.first) or node.next
end
local voronoi = {}
function voronoi.processEvent(event)
if event.valid then
segment = {startPoint = {x = event.x, y = event.y}, endPoint = {x = 0, y = 0}, done = false, type = 1}
table.insert(segments, segment)
beachline:delete(event.arc)
if event.arc.prev then
event.arc.prev.seg1 = segment
end
if event.arc.next then
event.arc.next.seg0 = segment
end
if event.arc.seg0 then
event.arc.seg0.endPoint = {x = event.x, y = event.y}
event.arc.seg0.done = true
end
if event.arc.seg1 then
event.arc.seg1.endPoint = {x = event.x, y = event.y}
event.arc.seg1.done = true
end
table.insert(vertex, {x = event.x, y = event.y})
if (event.arc.prev) then
voronoi.check_circle_event(event.arc.prev, event.x)
end
if (event.arc.next) then
voronoi.check_circle_event(event.arc.next, event.x)
end
event.arc = nil
end
event = nil
end
function voronoi.processPoint(point)
local intersect = voronoi.intersect
if (not beachline.first) then
beachline:insertAtStart(point)
return
end
for arc in beachline.nextNode, beachline do
z = (intersect(point,arc))
if z then
if not (arc.next and (intersect(point,arc.next))) then
beachline:insertAfter(arc, arc)
else
return
end
arc.next.seg1 = arc.seg1
beachline:insertAfter(arc, point)
segment = {startPoint = {x = z.x, y = z.y}, endPoint = {x = 0, y = 0}, done = false, type = 2}
segment2 = {startPoint = {x = z.x, y = z.y}, endPoint = {x = 0, y = 0}, done = false, type = 2}
table.insert(segments, segment)
table.insert(segments, segment2)
arc.next.seg0 = segment
arc.seg1 = segment
arc.next.seg1 = segment2
arc.next.next.seg0 = segment2
voronoi.check_circle_event(arc, point.x)
voronoi.check_circle_event(arc.next, point.x)
voronoi.check_circle_event(arc.next.next, point.x)
return
end
end
beachline:insertAtStart(point)
segment = {startPoint = {x = X0, y = (beachline.last.y + beachline.last.prev.y) / 2}, endPoint = {x = 0, y = 0}, done = false, type = 3}
table.insert(segments, segment)
beachline.last.seg0 = segment
beachline.last.prev.seg1 = segment
end
function voronoi.check_circle_event(arc, x0)
if (arc.event and arc.event.x ~= x0) then
arc.event.valid = false
end
arc.event = nil
if ( not arc.prev or not arc.next) then
return
end
local a = arc.prev
local b = arc
local c = arc.next
if ((b.x-a.x)*(c.y-a.y) - (c.x-a.x)*(b.y-a.y) >= 0) then
return false
end
local A = b.x - a.x
local B = b.y - a.y
local C = c.x - a.x
local D = c.y - a.y
local E = A*(a.x+b.x) + B*(a.y+b.y)
local F = C*(a.x+c.x) + D*(a.y+c.y)
local G = 2*(A*(c.y-b.y) - B*(c.x-b.x))
if (G == 0) then
print("g is 0")
end
local o = {}
o.x = (D*E-B*F)/G
o.y = (A*F-C*E)/G
local dx = a.x - o.x
local dy = a.y - o.y
local x = o.x + math.sqrt( dx*dx + dy*dy )
if x and x > x0 then
arc.event = {x = o.x, y = o.y, arc = arc, valid = true, event = true}
events:push(arc.event, x)
end
end
function voronoi.intersect(point, arc)
local res = {}
if (arc.x == point.x) then
return false
end
if (arc.prev) then
a = voronoi.intersection(arc.prev, arc, point.x).y
end
if (arc.next) then
b = voronoi.intersection(arc, arc.next, point.x).y
end
if (( not arc.prev or a <= point.y) and (not arc.next or point.y <= b)) then
res.y = point.y
res.x = (arc.x*arc.x + (arc.y-res.y)*(arc.y-res.y) - point.x*point.x) / (2*arc.x - 2*point.x)
return res
end
return false
end
function voronoi.intersection(p0, p1, l)
local res = {}
local p = {x = p0.x, y = p0.y}
if (p0.x == p1.x) then
res.y = (p0.y + p1.y) / 2
elseif (p1.x == l) then
res.y = p1.y
elseif (p0.x == l) then
res.y = p0.y
p = p1
else
local z0 = 2*(p0.x - l);
local z1 = 2*(p1.x - l);
local a = 1/z0 - 1/z1;
local b = -2*(p0.y/z0 - p1.y/z1);
local c = (p0.y*p0.y + p0.x*p0.x - l*l)/z0 - (p1.y*p1.y + p1.x*p1.x - l*l)/z1
res.y = ( -b - math.sqrt(b*b - 4*a*c) ) / (2*a)
end
res.x = (p.x*p.x + (p.y-res.y)*(p.y-res.y) - l*l)/(2*p.x-2*l)
return res
end
function finishEdges()
l = X1 + (X1-X0) + (Y1-Y0)
for arc in beachline.nextNode, beachline do
if arc.seg1 then
p = voronoi.intersection(arc, arc.next, l*2)
arc.seg1.endPoint = {x = p.x, y = p.y}
arc.seg1.done = true
end
end
end
function voronoi.run(points_list)
beachline = DoubleLinkedList:new()
events = Heap:new()
vertex = {}
segments = {}
for i = 1,#points_list do
points_list[i].x =  points_list[i].x + points_list[i].dx
if points_list[i].x < X0 then
points_list[i].x = X0
points_list[i].dx = -1*points_list[i].dx
end
if points_list[i].x > X1 then
points_list[i].x = X1
points_list[i].dx = -1*points_list[i].dx
end
points_list[i].y =  points_list[i].y + points_list[i].dy
if points_list[i].y < Y0 then
points_list[i].y = Y0
points_list[i].dy = -1*points_list[i].dy
end
if points_list[i].y > Y1 then
points_list[i].y = Y1
points_list[i].dy = -1*points_list[i].dy
end
events:push(points_list[i], points_list[i].x)
end
while not events:isEmpty() do
e, x = events:pop()
if e.event then
voronoi.processEvent(e)
else
voronoi.processPoint(e)
end
end
finishEdges()
return vertex, segments
end
return voronoi.run
local constants = require("/static/levels/endless/rave1/constants.lua")
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {
helpers.new_mesh(),
for a = 1,20 do
local angle = (a * 3.1415) / 21
local sin, cos = math.sincos(angle)
local vertexes = {}
local colors = {}
local colors2 = {}
local c = 0xffffffff
for i=0,1000,500 do
table.insert(vertexes, {i*cos, 0, i*sin})
if i > 500 then c = c - 255  end
table.insert(colors, c)
end
helpers.add_line_to_mesh(meshes[1], vertexes, colors, false)
end
return {width = 1000, height = 800}local constants = require("/static/levels/endless/rave1/constants.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local width = fmath.to_fixedpoint(constants.width)
local height = fmath.to_fixedpoint(constants.height)
pewpew.set_level_size(width, height)
pewpew.configure_player(0, {shield = 30, camera_distance = -100fx})
function newLaserShow(x,y, a)
local show = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(show, "/static/levels/endless/rave1/background.lua", 0)
pewpew.customizable_entity_start_spawning(show, 0)
local back_t = 0fx
local n = 21fx
local steps = 10fx
pewpew.entity_set_update_callback(show, function(entity_id)
back_t = back_t + 1fx
if back_t == steps then
back_t = 0fx
local _angle = (-1fx) * (fmath.tau() / 2fx) / n
local _angle2 = _angle / steps
pewpew.customizable_entity_set_mesh_angle(entity_id, _angle2, 0fx, 1fx, 0fx)
pewpew.customizable_entity_add_rotation_to_mesh(entity_id, a, 0fx, 0fx, 1fx)
pewpew.customizable_entity_skip_mesh_attributes_interpolation(entity_id)
local colors = {0xff0000ff, 0x00ff00ff, 0x0000ffff, 0x00ffffff, 0xff00ffff, 0xffff00ff, 0xffffffff,
0xff4040ff, 0x40ff40ff, 0x4040ffff, 0x80ffffff, 0xff80ffff, 0xffff80ff}
local i = fmath.random_int(1, #colors)
pewpew.customizable_entity_configure_music_response(show, {color_start  = colors[i], color_end = colors[i] - 255})
end
local angle = back_t * (fmath.tau() / 2fx) / n
local angle2 = angle / steps
pewpew.customizable_entity_set_mesh_angle(entity_id, angle2, 0fx, 1fx, 0fx)
pewpew.customizable_entity_add_rotation_to_mesh(entity_id, a, 0fx, 0fx, 1fx)
end)
return show
end
newLaserShow(0fx, 0fx, 0fx)
newLaserShow(width, 0fx, 0fx)
newLaserShow(0fx, 0fx, fmath.tau() / 4fx)
newLaserShow(0fx, height, fmath.tau() / 4fx)
newLaserShow(0fx, height, 0fx)
newLaserShow(width, height, 0fx)
newLaserShow(width, 0fx, fmath.tau() / 4fx)
newLaserShow(width, height, fmath.tau() / 4fx)
local ship_id = pewpew.new_player_ship(width / 2fx, height / 2fx, 0)
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.DOUBLE}
pewpew.configure_player_ship_weapon(ship_id, weapon_config)
local t = 0
function getRandomCorner()
local v = fmath.random_int(0, 3)
local x = 10fx
local y = 10fx
if v > 1 then
x = width - 10fx
end
if v % 2 == 0 then
y = height - 10fx
end
return x, y
end
function getRandomPosition()
return fmath.random_fixedpoint(50fx, width-50fx), fmath.random_fixedpoint(50fx, height-50fx)
end
function newSlightlyRotatingLaser()
local x2,y2 = getRandomPosition()
local angle2 = fmath.random_fixedpoint(0fx, 100fx)
local t2 = 50
local dx = fmath.random_int(0,1) * 8fx - 4fx
pewpewinternal.new_laser(x2, y2, angle2, {with_holes = true}, function()
t2 = t2 - 1
if t2 == 0 then
return {stop=true}
end
angle2 = angle2 + 0.20fx
x2 = x2 + dx
return {x=x2, y=y2, angle=angle2}
end)
end
function newRotatingLaser()
local x_center = width / 2fx
local y_center = height / 2fx
local angle2 = fmath.random_fixedpoint(0fx, 100fx)
local t2 = 150
local dangle = ((fmath.random_int(0,1) * 2) -1) * fmath.random_fixedpoint(0.50fx, 0.150fx) * 1.2000fx
pewpewinternal.new_laser(x_center, y_center, angle2, {with_holes = true}, function()
t2 = t2 - 1
if t2 == 0 then
return {stop=true}
end
angle2 = angle2 + dangle
return {angle=angle2}
end)
end
function newManyLasers(angle2)
local x_center = width / 2fx
local y_center = height / 2fx
local dx, dy = fmath.sincos(angle2)
dx = -dx
local speed = fmath.random_fixedpoint(3fx, 6fx)
local dx2 = dx * speed
local dy2 = dy * speed
local spacing = fmath.random_fixedpoint(200fx, 400fx)
for i = -2,2 do
local x2 = x_center + dx * spacing * i
local y2 = y_center + dy * spacing * i
local t2 = 50
pewpewinternal.new_laser(x2, y2, angle2, {with_holes = true}, function()
t2 = t2 - 1
if t2 == 0 then
return {stop=true}
end
x2 = x2 + dx2
y2 = y2 + dy2
return {x=x2, y=y2}
end)
end
end
function newManyVerticalLasers()
if fmath.random_int(0, 1) == 1 then
newManyLasers(fmath.tau() / 4fx)
else
newManyLasers(fmath.tau() / -4fx)
end
end
local t = 0
local monotonic_time = 0
local spacing = 90
function rotatingLaserWithHolesPhaseUpdate(t)
if t > 30 and t % 60 == 29 then
newRotatingLaser()
end
end
function rotatingLaserPhaseUpdate(t)
if t > 30 and t % 60 == 30 then
newRotatingLaser()
end
end
function gridPhaseUpdate(t)
if t > 30 and t % 40 == 30 then
newManyLasers(fmath.random_fixedpoint(0fx, 1000fx))
end
end
local phaseUpdates = {rotatingLaserPhaseUpdate, rotatingLaserWithHolesPhaseUpdate}
local currentPhase = nil
local phaseLength = 0
function updatePhase()
currentPhase = phaseUpdates[fmath.random_int(1, #phaseUpdates)]
phaseLength = fmath.random_int(50, 300)
t = 0
end
updatePhase()
pewpew.add_update_callback(function()
if pewpew.get_time() % 8 == 0 and player_helpers.all_players_have_lost() then
pewpew.stop_game()
t = -1
end
currentPhase(t)
if t == phaseLength then
updatePhase()
end
if monotonic_time % 500 == 42 then
local t = fmath.random_int(100,300)
pewpewinternal.new_laser(width / 2fx, height / 2fx, 0fx, {with_holes = false}, function()
t = t - 1
if t == 0 then
return {stop=true}
end
return {angle= (t / 40fx)}
end)
end
if monotonic_time % 200 == 20 then
local x,y = getRandomPosition()
pewpew.new_kamikaze(x, y, fmath.random_fixedpoint(0fx, 100fx))
end
if monotonic_time % 50 == 20 then
local x,y = getRandomPosition()
pewpew.new_mothership(x, y, pewpew.MothershipType.THREE_CORNERS, fmath.random_fixedpoint(0fx, 100fx))
end
if monotonic_time % 100 == 10 then
local x,y = getRandomCorner()
for i = 0, 3 do
end
end
if monotonic_time % 300 == 1 and fmath.random_int(0, 4) == 0 then
local x,y = getRandomPosition()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {})
end
if t >= 0 then
t = t + 1
monotonic_time = monotonic_time + 1
end
end)local constants = {}
constants.radius = 460fx
constants.radius_sqr = (constants.radius - 10fx) * (constants.radius - 10fx)
constants.margin = 50fx
return constantslocal h = require("/static/graphics/helpers/mesh_helpers.lua")
local g = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local constants = require("/static/levels/endless/symbiosis1/constants.lua")
local radius = fmath.to_int(constants.radius)
local m0 = h.new_mesh()
local m1 = h.new_mesh()
local m2 = h.new_mesh()
local m3 = h.new_mesh()
local m4 = h.new_mesh()
local m5 = h.new_mesh()
local m6 = h.new_mesh()
local c2 = 0xff0000ff
local c = c2 - 255 + 0x30
local inner_radius = 30
local dr = (radius - inner_radius) / 6
for i=0,8 do
local r = inner_radius + dr * i
local color = c
if i == 6 then
color = c2
end
h.add_horizontal_regular_polygon_to_mesh(m0, {0, 0, 0}, r, 10 + r / 5, color, 0)
end
function AddRays(m, r1, r2, num, c, z)
local z = z or 0
local v = {}
for i=0,num-1 do
local angle = (i * math.tau) / num
local sin,cos = math.sincos(angle)
table.insert(v, {cos*r1, sin*r1, 0})
table.insert(v, {cos*r2, sin*r2, z})
end
h.add_segments_to_mesh(m, v, c)
end
function AddRaysWithRandomZ(m, r1, r2, num, c)
local z = z or 0
local v = {}
for i=0,num-1 do
local angle = (i * math.tau) / num
local sin,cos = math.sincos(angle)
table.insert(v, {cos*r1, sin*r1, 0})
table.insert(v, {cos*r2, sin*r2, math.random(1,20)})
end
h.add_segments_to_mesh(m, v, c)
end
local r1 = inner_radius + 2 * dr
local r2 = r1 + 2 * dr
local r3 = r2 + 2 * dr
local r4 = r3 + 2 * dr
local r5 = r4 + 2 * dr
AddRays(m0, inner_radius, r1, 8, c)
AddRays(m1, r1, r2, 16, c)
AddRays(m2, r2, r3, 32, c)
AddRays(m1, r3, r4, 64, c)
AddRays(m1, r1-10, r1, 64, c)
AddRays(m2, r2-10, r2, 64*2, c)
AddRays(m1, r3+10, r3, 64*3, c2)
AddRays(m0, r4, r5 * 4, 128, c, 500)
AddRaysWithRandomZ(m3, r3+10, r3, 64*3, c2)
AddRaysWithRandomZ(m4, r3+10, r3, 64*3, c2)
AddRaysWithRandomZ(m5, r3+10, r3, 64*3, c2)
AddRaysWithRandomZ(m6, r3+10, r3, 64*3, c2)
meshes = {m0, m1, m2, m3, m4, m5, m6}
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local constants = require("/static/levels/endless/symbiosis1/constants.lua")
local collisions = require("/static/levels/helpers/collision_helpers.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local width = constants.radius * 2fx + constants.margin * 2fx
local height = width
pewpew.set_level_size(width, height)
local center = constants.radius + constants.margin
local mid_radius = constants.radius / 2fx
local id = pewpew.new_customizable_entity(center, center)
local TEXT_GRAPHIC = "/static/levels/endless/symbiosis1/text_graphics.lua"
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/symbiosis1/graphics.lua", 0)
collisions.add_colision_polygon({width / 2fx, width / 2fx}, constants.radius, 60)
local round_text_mesh = pewpew.new_customizable_entity(center, center)
pewpew.customizable_entity_set_mesh(round_text_mesh, TEXT_GRAPHIC, 11)
pewpew.customizable_entity_set_mesh_color(round_text_mesh, 0xff0000ff)
local enemies_alive = {}
local digit_entities = {}
for i=1,3 do
local e = pewpew.new_customizable_entity(center, center)
pewpew.customizable_entity_configure_music_response(e, {color_start = 0xff6060ff, color_end = 0xffffffff})
table.insert(digit_entities, e)
end
local center_mesh1 = pewpew.new_customizable_entity(center, center)
pewpew.customizable_entity_set_mesh(center_mesh1, "/static/levels/endless/symbiosis1/graphics.lua", 1)
local center_mesh2 = pewpew.new_customizable_entity(center, center)
pewpew.customizable_entity_set_mesh(center_mesh2, "/static/levels/endless/symbiosis1/graphics.lua", 2)
local center_mesh3 = pewpew.new_customizable_entity(center, center)
pewpew.customizable_entity_set_mesh(center_mesh3, "/static/levels/endless/symbiosis1/graphics.lua", 3)
pewpew.customizable_entity_configure_music_response(center_mesh3, {scale_z_start = 0fx, scale_z_end = 10fx})
local angle = 0fx
pewpew.add_update_callback(function()
angle = angle + 0.3fx
pewpew.customizable_entity_set_mesh_angle(center_mesh1, angle, 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_mesh_angle(center_mesh2, -angle, 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_mesh_angle(center_mesh3, angle, 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_mesh(center_mesh3, "/static/levels/endless/symbiosis1/graphics.lua", fmath.random_int(3, 6))
local text_angle = angle * 2
pewpew.customizable_entity_set_mesh_angle(round_text_mesh, text_angle, 0fx, 0fx, 1fx)
text_angle = text_angle - 45fx/100fx
for i = 1,3 do
pewpew.customizable_entity_set_mesh_angle(digit_entities[i], text_angle - i / 10fx, 0fx, 0fx, 1fx)
end
end)
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 2fx}, i)
pewpew.configure_player(i, {camera_distance = 0fx, shield = 3})
local ship1 = player_helpers.new_player_ship(position[1] - 10fx, position[2], i)
local ship2 = player_helpers.new_player_ship(position[1] + 10fx, position[2], i)
pewpew.configure_player_ship(ship2, {swap_inputs = true})
pewpew.new_plasma_field(ship1, ship2)
end
local function randomCoordInLevel()
local adjusted_r = constants.radius - 20fx
local r_sqr = fmath.random_fixedpoint(0fx, adjusted_r * adjusted_r)
local r = fmath.sqrt(r_sqr)
local a = angle_helpers.random_angle()
local sin,cos = fmath.sincos(a)
return center + sin * r, center + cos * r
end
local function random_coordinate_far_away_from_players()
return player_helpers.spawn_away_from_players(randomCoordInLevel)
end
function newSlowInertiac(x, y)
local speed = fmath.random_fixedpoint(0.1000fx, 0.4000fx)
table.insert(enemies_alive, pewpew.new_inertiac(x, y, speed, angle_helpers.random_angle()))
end
function newFastInertiac(x, y)
local speed = fmath.random_fixedpoint(0.3000fx, 1.1000fx)
table.insert(enemies_alive, pewpew.new_inertiac(x, y, speed, angle_helpers.random_angle()))
end
function clustersSpawn(cluster_size, cluster_count, spawn_func)
local r1 = fmath.random_fixedpoint(constants.radius * 0.2000fx, constants.radius * 8fx / 10fx)
local r2 = r1 - 30fx
local r3 = r2 - 30fx
local angle_offset = angle_helpers.random_angle()
for angle=1,cluster_count do
local angle = angle_offset + ((angle * fmath.tau()) / cluster_count)
for i=1,cluster_size // 3 do
local dy,dx = fmath.sincos(angle)
spawn_func(center + dx * r1, center + dy * r1, angle)
spawn_func(center + dx * r2, center + dy * r2, angle)
spawn_func(center + dx * r3, center + dy * r3, angle)
angle = angle + 0.300fx
end
end
end
function rowsSpawn(row_size, row_count, spawn_func)
local r = fmath.random_fixedpoint(constants.radius * 0.2000fx, constants.radius * 9fx / 10fx)
local angle_offset = angle_helpers.random_angle()
local row_angle = fmath.tau() / 2fx + (angle_helpers.random_angle() / 30fx)
for row=1,row_count do
local angle = angle_offset + ((row * fmath.tau()) / row_count)
local dy,dx = fmath.sincos(angle)
local x = center + dx * r
local y = center + dy * r
local dy2,dx2 = fmath.sincos(angle + row_angle)
dy2 = dy2 * 30fx
dx2 = dx2 * 30fx
for i = 1, row_size do
spawn_func(x, y, angle + row_angle)
x = x + dx2
y = y + dy2
end
end
end
function axisAlignedLineSpawn(spawn_func)
local d = ((fmath.random_int(0, 9) * 2) - 9) * 50fx
local a = fmath.random_int(0, 1)
local angle = a * fmath.tau() / 4fx
if a == 0 then
for x = 200fx, width - 200fx, 60fx do
spawn_func(x, center + d, angle)
end
else
for y = 200fx, height - 200fx, 60fx do
spawn_func(center + d, y, angle)
end
end
end
function circleSpawn(count, spawn_func)
local r = fmath.random_fixedpoint(constants.radius * 0.2000fx, constants.radius * 9fx / 10fx)
for i=1,count do
local angle = i * fmath.tau() / count
local dx,dy = fmath.sincos(angle)
dx = dx * r + center
dy = dy * r + center
spawn_func(dx, dy, angle)
end
end
function gridSpawn(x_count, y_count, spawn_func)
local a = angle_helpers.random_angle()
x_count = x_count-1
y_count = y_count-1
for xi = 0,x_count do
for yi = 0,y_count do
local x = center - 350fx + (700fx * xi / x_count)
local y = center - 350fx + (700fx * yi / y_count)
spawn_func(x, y, a)
end
end
end
function randomSpawn(count, spawn_func)
for i=1,count do
local x,y = randomCoordInLevel()
spawn_func(x,y)
end
end
function NewSpeedBonus()
local config = {speed_factor = 1.1500fx, speed_duration = 200}
local x,y = random_coordinate_far_away_from_players()
pewpew.new_bonus(x, y, pewpew.BonusType.SPEED, config)
end
function newShieldBonus()
local x,y = random_coordinate_far_away_from_players()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {})
end
function newSpeedBonuses()
local a = angle_helpers.random_angle()
local sin,cos = fmath.sincos(a)
local x = sin * mid_radius + center
local y = cos * mid_radius + center
a = angle_helpers.random_angle()
sin,cos = fmath.sincos(a)
local dx = sin * 85fx
local dy = cos * 85fx
local config = {speed_factor = 1.1500fx, speed_duration = 400}
pewpew.new_bonus(x + dx, y + dy, pewpew.BonusType.SPEED, config)
pewpew.new_bonus(x - dx, y - dy, pewpew.BonusType.SPEED, config)
end
local enemy_pattern = {}
enemy_pattern[1] = function()
clustersSpawn(6, 3, function(x,y) table.insert(enemies_alive, pewpew.new_crowder(x, y)) end)
end
enemy_pattern[2] = function()
rowsSpawn(8, 2, function(x,y) table.insert(enemies_alive, pewpew.new_rolling_cube(x, y)) end)
end
enemy_pattern[3] = function()
clustersSpawn(3, 2, function(x,y) newSlowInertiac(x, y) end)
end
enemy_pattern[4] = function()
rowsSpawn(1,5, function(x,y,a) table.insert(enemies_alive, pewpew.new_mothership(x, y, pewpew.MothershipType.FIVE_CORNERS, a)) end)
end
enemy_pattern[5] = function()
clustersSpawn(3, 3, function(x,y,a) table.insert(enemies_alive, pewpew.new_kamikaze(x, y, a + fmath.tau() / 2fx)) end)
end
enemy_pattern[6] = function()
rowsSpawn(1,3, function(x,y,a) table.insert(enemies_alive, pewpew.new_mothership(x, y, pewpew.MothershipType.THREE_CORNERS, a)) end)
end
enemy_pattern[7] = function()
clustersSpawn(3, 3, function(x,y) newFastInertiac(x, y) end)
end
enemy_pattern[8] = function()
randomSpawn(20, function(x,y) table.insert(enemies_alive, pewpew.new_crowder(x, y)) end)
end
enemy_pattern[9] = function()
randomSpawn(5, function(x,y) table.insert(enemies_alive, pewpew.new_kamikaze(x, y, angle_helpers.random_angle())) end)
end
local rounds = {
function enemies_are_dead()
local a = 0
for i=#enemies_alive,1,-1 do
local e = enemies_alive[i]
if pewpew.entity_get_is_started_to_be_destroyed(e) == true or pewpew.entity_get_is_alive(e) == false then
table.remove(enemies_alive)
else
return false
end
end
if #enemies_alive == 0 then
return true
else
return false
end
end
function set_text_round(n)
local digit = 1
if n >= 100 then
pewpew.customizable_entity_set_mesh(digit_entities[digit], TEXT_GRAPHIC, (n // 100) % 10)
digit = digit + 1
end
if n >= 10 then
pewpew.customizable_entity_set_mesh(digit_entities[digit], TEXT_GRAPHIC, (n // 10) % 10)
digit = digit + 1
end
pewpew.customizable_entity_set_mesh(digit_entities[digit], TEXT_GRAPHIC, n % 10)
end
function create_bonus_text(bonus)
local tm_1 = pewpew.new_customizable_entity(center, center)
pewpew.customizable_entity_set_mesh(tm_1, TEXT_GRAPHIC, 12)
pewpew.customizable_entity_set_mesh_scale(tm_1, 0.2000fx)
pewpew.customizable_entity_set_mesh_color(tm_1, 0xff0000ff)
pewpew.customizable_entity_start_spawning(tm_1, 0)
pewpew.customizable_entity_set_mesh_angle(tm_1, 0.100fx, 0fx, 0fx, 1fx)
local tm_2 = pewpew.new_customizable_entity(center, center)
pewpew.customizable_entity_set_mesh(tm_2, TEXT_GRAPHIC, 13)
pewpew.customizable_entity_set_mesh_scale(tm_2, 0.2000fx)
pewpew.customizable_entity_set_mesh_color(tm_2, 0xff0000ff)
pewpew.customizable_entity_start_spawning(tm_2, 0)
pewpew.customizable_entity_set_mesh_angle(tm_2, -0.100fx, 0fx, 0fx, 1fx)
local digit_frames = {}
local abs_bonus = bonus
if bonus < 0 then
abs_bonus = -bonus
end
while abs_bonus > 0 do
table.insert(digit_frames, abs_bonus % 10)
abs_bonus = abs_bonus // 10
end
if bonus < 0 then
table.insert(digit_frames, 10)
end
if #digit_frames == 0 then
digit_frames = {0}
end
local bonus_meshes = {tm_1, tm_2}
for i=1,#digit_frames do
local m = pewpew.new_customizable_entity(center, center)
pewpew.customizable_entity_set_mesh(m, TEXT_GRAPHIC, digit_frames[i])
pewpew.customizable_entity_set_mesh_color(m, 0xff6060ff)
pewpew.customizable_entity_set_mesh_scale(m, 0.2200fx)
local a = -0.650fx  + 0.400fx * i + #digit_frames * -0.200fx
pewpew.customizable_entity_set_mesh_angle(m, a, 0fx, 0fx, 1fx)
pewpew.customizable_entity_start_spawning(m, 0)
table.insert(bonus_meshes, m)
end
local t = 0
pewpew.entity_set_update_callback(tm_1,
function() t = t + 1
if t == 80 then
for i=1,#bonus_meshes do
pewpew.customizable_entity_start_exploding(bonus_meshes[i], 10)
end
end
end
end
function execute_round(n)
round_duration = 0
local rounds_count = #rounds
local fuck_lua = n - 1
local patterns = rounds[1 + (fuck_lua % rounds_count)]
local iterations = fuck_lua // rounds_count
for k=0,iterations do
for i=1,#patterns do
enemy_pattern[patterns[i]]()
end
end
if n % 2 == 0 then
newShieldBonus()
else
newSpeedBonuses()
end
end
local round = 0
local round_duration = 0
local time_until_next_round = 1
function create_next_round()
round = round +1
round_duration = 0
set_text_round(round)
execute_round(round)
end
multi_helpers.configure_reinstantiation(0, random_coordinate_far_away_from_players, function(ship1, player_id)
local x,y = pewpew.entity_get_position(ship1)
local ship2 = player_helpers.new_player_ship(x + 5fx, y, player_id)
pewpew.make_player_ship_transparent(ship2, multi_helpers.transparency_duration)
pewpew.configure_player_ship(ship2, {swap_inputs = true})
pewpew.new_plasma_field(ship1, ship2)
end)
pewpew.add_update_callback(
function()
player_helpers.stop_level_if_players_lost()
player_helpers.destroy_ships_if_player_lost_deprecated()
multi_helpers.reinstantiation_update()
if enemies_are_dead() and time_until_next_round < 0 then
if round > 0 then
local bonus = (300 - round_duration) * 10
pewpew.increase_score_of_player(0, bonus)
create_bonus_text(bonus)
end
time_until_next_round = 20
end
time_until_next_round = time_until_next_round - 1
if time_until_next_round == 0 then
create_next_round()
end
round_duration = round_duration + 1
end)
local h = require("/static/graphics/helpers/mesh_helpers.lua")
local g = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local constants = require("/static/levels/endless/symbiosis1/constants.lua")
local latin_meshes = require("/static/graphics/characters/latin.lua")
local numbers_meshes = require("/static/graphics/characters/numbers.lua")
local words = {{"0"}, {"1"}, {"2"}, {"3"}, {"4"}, {"5"}, {"6"}, {"7"}, {"8"}, {"9"}, {"-"}, {"R", "O", "U", "N", "D"},{"B","O","N","U","S"},
{"T","I","M","E"}}
meshes = {}
function scale_and_translate_vertexes(vertexes, scale, dx, dy)
for i=1,#vertexes do
vertexes[i][1] = scale * vertexes[i][1] + dx
vertexes[i][2] = scale * vertexes[i][2] + dy
end
end
local angle_between_letters = -0.1
local dy = 545
for k =1,#words do
local indexes = {}
local m = h.new_mesh()
m.colors = 0xffffffff
local letters = words[k]
for i = 1,#letters do
local m_temp
for m_id=1,#latin_meshes do
if string.sub(latin_meshes[m_id].extra, 1, 1) == letters[i] then
m_temp = h.clone_mesh(latin_meshes[m_id])
end
end
for m_id=1,#numbers_meshes do
if numbers_meshes[m_id].extra == letters[i] then
m_temp = h.clone_mesh(numbers_meshes[m_id])
end
end
if letters[i] == "-" then
m_temp = {vertexes = {{0,8}, {2,9}, {10,9}},segments = {{1,2}}}
end
if k == 13 then
angle_between_letters = -0.08
dy = 700
end
if k == 14 then
angle_between_letters = -0.07
dy = 780
end
if m_temp ~= nil then
scale_and_translate_vertexes(m_temp.vertexes, 2.3, -20, dy)
m_temp.vertexes = g.rotate_vertexes_around_z(m_temp.vertexes, angle_between_letters * i)
h.append_mesh(m, m_temp)
end
end
local m2 = h.new_mesh()
m2.colors = 0xffffffff
for i = 1,6 do
local m_temp = h.clone_mesh(m)
m_temp.vertexes = g.rotate_vertexes_around_z(m_temp.vertexes, i * math.tau / 6)
h.append_mesh(m2, m_temp)
end
table.insert(meshes, m2)
end
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local ch = require("/static/graphics/helpers/color_helpers.lua")
local m1 = mh.new_mesh()
local width = 1100
local height = 900
local dx_between_instance = width + 200
local dy_between_instance = height + 200
for x = 0, 0 do
for y = 0, 0 do
for z = -6, 6 do
local color = 0xff4000ff
if z < 0 then
color = ch.make_color_with_alpha(color, 255 / 7 * (7 - math.abs(z)))
end
local center = {
x * dx_between_instance + (width / 2), y * dy_between_instance + (height / 2), z * 30,
mh.add_horizontal_rectangle(m1, center, width, height, color)
end
end
end
local c = 0xffffff80
local m2 = mh.new_mesh()
local sin,cos = math.sincos(math.tau / 6)
local w = 50
local diag_start = -2000
local diag_end = 2000
local diag_delta = w * 2
local dx = sin * 2000
local dy = cos * 2000
for x = diag_start,diag_end,diag_delta do
mh.add_line_to_mesh(m1, {{x, 0, 0}, {x + dx, dy, 0}}, {c, c}, false)
mh.add_line_to_mesh(m1, {{x, 1000, 0}, {x + dx, 1000-dy}}, {c, c}, false)
end
for x = -1034,1000,w do
mh.add_line_to_mesh(m1, {{x, 0, 0}, {x, 1000, 0}}, {c, c}, false)
end
local z = -10
local w1 = 24/2
local w2 = 32/2
local pattern1 = {}
for i = 1, 3 do
local angle = (math.tau / 12) + math.tau / 3 * i
local sin2,cos2 = math.sincos(angle)
table.insert(pattern1, {{-sin2 * w1, -cos2 * w1, z}, {sin2 * w2, cos2 * w2, 0}})
end
local pattern2 = {}
local w3 = 32
for i = 1, 3 do
local angle = (-math.tau / 12) + math.tau / 3 * i
local sin2,cos2 = math.sincos(angle)
table.insert(pattern2, {{0, 0, z}, {sin2 * w3, cos2 * w3, 0}})
end
local pattern3 = {}
local w4 = 20
for i = 1, 3 do
local angle = math.tau / 3 * i
local sin2,cos2 = math.sincos(angle)
sin2 = sin2 * w4
cos2 = cos2 * w4
table.insert(pattern3, {{-sin2, -cos2, 0}, {0, 0, z}})
table.insert(pattern3, {{0, 0, z}, {sin2, cos2, 0}})
end
local pattern4 = {}
local w5 = 18
local w6 = 3.2
for i = 1, 3 do
local angle = math.tau / 3 * i
local sin2,cos2 = math.sincos(angle + math.tau / 4)
local offsetx = sin2 * w6
local offsety = cos2 * w6
local sin2,cos2 = math.sincos(angle)
sin2 = sin2 * w5
cos2 = cos2 * w5
table.insert(pattern4, {{offsetx-sin2, offsety-cos2, 0}, {offsetx+sin2, offsety+cos2, 0}})
end
local w7 = 25
local w8 = -10
local pattern5 = {}
for i = 1, 3 do
local angle = math.tau / 3 * i
local sin2,cos2 = math.sincos(angle + math.tau / 4)
local offsetx = sin2 * w8
local offsety = cos2 * w8
local sin2,cos2 = math.sincos(angle)
sin2 = sin2 * w7
cos2 = cos2 * w7
table.insert(pattern5, {{offsetx-sin2, offsety-cos2, 0}, {offsetx+sin2, offsety+cos2, 0}})
end
local patterns = { pattern3, pattern2, pattern4, pattern5}
local colors = {0xff0000ff, 0xff2000ff, 0xff4000ff, 0xff6000ff, 0xff8000ff, 0xffa000ff, 0xffc000ff, 0xffff00ff}
local colors = {0xffff00ff, 0xffc000ff, 0xffa000ff, 0xff8000ff, 0xff6000ff, 0xff4000ff, 0xff2000ff, 0xff0000ff }
local mul = -1
for x = 0, 1000, w do
for y = -20, 1000, w / sin / 2 do
local dx = 500 -x
local dy = 500 - y
local d = math.sqrt(dx * dx + dy * dy)
local index = 1  + math.floor(d / 120) % #patterns
local pattern = patterns[index]
local dz = 0
for i = 1, #pattern do
local c = colors[1  + math.floor(d / 90) % #colors]
local p = pattern[i]
local dx = 0
if mul == 1 then
dx = -17
end
local x1 = dx + x + mul *p[1][1]
local y1 = y +  p[1][2]
local z1 = p[1][3] + dz
local x2 = dx + x + mul *p[2][1]
local y2 = y +  p[2][2]
local z2 = p[2][3] + dz
mh.add_line_to_mesh(m1, {{x1, y1, z1}, {x2, y2, z2}}, {c, c}, false)
end
mul = mul * -1
end
mul = mul * -1
end
meshes = {m1, m2}
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local width = 1100fx
local height = 900fx
function random_x()
return fmath.random_fixedpoint(10fx, width - 10fx)
end
function random_y()
return fmath.random_fixedpoint(10fx, height - 10fx)
end
function random_spawn()
return player_helpers.spawn_away_from_players(
function()
return random_x(), random_y()
end)
end
function configure_new_ship(ship)
pewpew.entity_add_mace(ship, {distance = 120fx, angle = 0fx, type = pewpew.MaceType.DAMAGE_ENTITIES})
end
multi_helpers.configure_reinstantiation(1, random_spawn, configure_new_ship)
function new_rolling_sphere()
pewpew.new_rolling_sphere(random_x(), random_y(), angle_helpers.random_angle(), 4fx)
end
function new_mothership()
pewpew.new_mothership(random_x(), random_y(), pewpew.MothershipType.THREE_CORNERS, angle_helpers.random_angle())
end
function new_kamikaze()
pewpew.new_kamikaze(random_x(), random_y(), angle_helpers.random_angle())
end
function new_exploders()
pewpew.new_wary(random_x(), random_y())
end
function new_crowders()
local x = random_x()
local y = random_y()
for xx = x-9, x+9, 3fx do
for yy = y-9, y+9, 3fx do
pewpew.new_crowder(xx,yy)
end
end
end
function new_inertiacs()
local x = random_x()
local y = random_y()
pewpew.new_inertiac(x, y, 1fx, angle_helpers.random_angle())
end
function new_freeze_bomb()
local x,y = random_spawn()
pewpew.new_bomb(x, y, pewpew.BombType.FREEZE)
end
function new_mace_bonus()
local x,y = random_spawn()
local r = fmath.random_fixedpoint(50fx, 200fx)
pewpew.new_bonus(x, y, pewpew.BonusType.MACE, { mace_duration = 600, mace_radius = r})
end
function new_speed_bonus()
local x,y = random_spawn()
pewpew.new_bonus(x, y, pewpew.BonusType.SPEED, {speed_factor = 1.2000fx, speed_duration = 200})
end
function spawn_in_pattern(f)
local skull_sphere_pattern = {504, 1020, 2046, 4095, 3315, 2145, 2145, 3283, 1950, 504, 360, 0, 360, 240}
local poop_pattern = {448, 224, 496, 1016, 1092, 1364, 3142, 4094, 7695, 7967, 4094}
local ship1_pattern = {0, 0, 0, 0, 0, 0, 0, 0,
local ship2_pattern = {0, 0, 0, 0, 0, 65536, 65536, 163840,
local ship3_pattern = {0, 0, 0, 0, 0, 0, 0, 0,
local patterns = {skull_sphere_pattern, poop_pattern, ship1_pattern, ship2_pattern, ship3_pattern}
local pattern = patterns[fmath.random_int(1, #patterns)]
local xx = width / 2fx - 400fx
local yy = height / 2fx + 400fx
for y = 1, #pattern do
local mask
for x = 0, 32, 1 do
mask = 1 << x
if (pattern[y] & mask) ~= 0 then
f(xx + x * 30fx, yy - y * 30fx)
end
end
end
end
function new_rolling_sphere_pattern()
spawn_in_pattern(function(x,y)
pewpew.new_rolling_sphere(x, y, 10fx, 1fx)
end)
end
function new_crowder_pattern()
spawn_in_pattern(function(x,y)
pewpew.new_crowder(x, y)
end)
end
function new_bonus_pattern()
spawn_in_pattern(function(x,y)
local r = fmath.random_fixedpoint(50fx, 200fx)
pewpew.new_bonus(x, y, pewpew.BonusType.MACE, { mace_duration = 600, mace_radius = r})
end)
end
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/torque/graphics.lua", 0)
pewpew.customizable_entity_start_spawning(id, 100)
pewpew.customizable_entity_set_mesh_color(id, 0xffffff15)
pewpew.customizable_entity_configure_music_response(id, {scale_z_start = 0fx, scale_z_end = 2fx, color_start = 0xffffffff, color_end = 0xffffffff})
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 20fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player(i, {camera_distance = 0, shield = 3})
configure_new_ship(ship)
end
local t = 0
new_rolling_sphere_pattern()
new_bonus_pattern()
pewpew.add_update_callback(
function()
player_helpers.stop_level_if_players_lost()
multi_helpers.reinstantiation_update()
t = t + 1
if t % 200 == 30 then
new_mace_bonus()
end
if t % 250 == 100 then
new_speed_bonus()
end
local round = (t // 300) % 3
pewpew.print("round:" .. round)
if round == 0 then
if t % 30 == 0 then
new_rolling_sphere()
new_kamikaze()
end
end
if round == 1 then
if t % 140 == 0 then
new_crowder_pattern()
end
end
if round == 3 then
if t % 30 == 0 then
new_inertiacs()
end
end
end)require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20239%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.029466675733027525%2C%22sustain%22%3A0.08330776814388319%2C%22sustainPunch%22%3A10%2C%22decay%22%3A0.7029234435267178%2C%22tremoloDepth%22%3A40%2C%22tremoloFrequency%22%3A381%2C%22frequency%22%3A962.9227057498874%2C%22frequencySweep%22%3A-0.05970953154628189%2C%22frequencyDeltaSweep%22%3A-0.33352559921596137%2C%22repeatFrequency%22%3A6.592700930085325%2C%22frequencyJump1Onset%22%3A20%2C%22frequencyJump1Amount%22%3A90%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.75%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A12.37249275272091%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A7000%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A8600%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
sound
}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local constants = require("/static/levels/endless/waves/shared.lua")
local width = fmath.to_int(constants.width)
local height = fmath.to_int(constants.height)
local mesh = mh.new_mesh()
local Delaunay = require("/static/graphics/helpers/delauney.lua")
local Point = Delaunay.Point
local points = {}
for i = 1, 450*2 do
local x = i
local y = math.random() * height * 0.25
y = y + (height * 0.25) * (i % 4);
local z = (math.sin(y / 50) + math.sin(x / 50)) * 140
if z > 0 then
z = -z
end
local color = 0x00808040
if math.random() < 0.7 then
color = 0xff101040
end
table.insert(mesh.vertexes, {x,y, z})
table.insert(mesh.colors, color)
points[i] = Point(x, y)
end
local triangles = Delaunay.triangulate(table.unpack(points))
local segments_added = {}
function contains(t, e)
return t[e]
end
function getIndex(a, b)
if a > b then
return a + 1000 * b
end
return b + 1000 * a
end
for i, triangle in ipairs(triangles) do
local p1 = triangle.p1.id
local p2 = triangle.p2.id
local p3 = triangle.p3.id
local i1 = getIndex(p1, p2)
local i2 = getIndex(p2, p3)
local i3 = getIndex(p3, p1)
if not contains(segments_added, i1) then
table.insert(mesh.segments, {triangle.p1.id - 1, triangle.p2.id -1})
segments_added[i1] = true
end
if not contains(segments_added, i2) then
table.insert(mesh.segments, {triangle.p2.id - 1, triangle.p3.id -1})
segments_added[i2] = true
end
if not contains(segments_added, i3) then
table.insert(mesh.segments, {triangle.p3.id - 1, triangle.p1.id -1})
segments_added[i3] = true
end
end
meshes = {
mesh
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local multi_helpers = require("/static/levels/helpers/multiplayer_helpers.lua")
local constants = require("/static/levels/endless/waves/shared.lua")
local width = constants.width
local height = constants.height
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_7_5, cannon = pewpew.CannonType.SINGLE}
if pewpew.get_number_of_players() > 1 then
weapon_config.frequency_type = 4
end
local time_between_waves = 90
local time_until_next_wave = 90
local waves_per_minute = 20
local wave_number = 0
local function random_position()
return player_helpers.spawn_away_from_players(function()
local x,y
x = fmath.random_fixedpoint(100fx, width - 100fx)
y = fmath.random_fixedpoint(100fx, height - 100fx)
return x, y
end)
end
multi_helpers.configure_reinstantiation(0, random_position, function(ship, player_id)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(player_id, {shield = 1})
end)
local baf_funcs = {
function(i) return pewpew.new_baf end,
function(i) if fmath.random_int(0, 6) == 2 then return pewpew.new_baf_blue end return pewpew.new_baf end,
function(i) if i % 2 == 0 then return pewpew.new_baf end return pewpew.new_baf_blue end,
function(i) return pewpew.new_baf_blue end,
function(i) if fmath.random_int(0, 10) == 2 then return pewpew.new_baf_red end return pewpew.new_baf end,
function(i) if i % 3 == 0 then return pewpew.new_baf_red end return pewpew.new_baf end,
function(i) if i % 3 == 0 then return pewpew.new_baf_red end return pewpew.new_baf_blue end,
function(i) if i % 6 < 3 then return pewpew.new_baf_red end return pewpew.new_baf_blue end,
function(i) if i % 3 == 0 then return pewpew.new_baf end if i % 3 == 1 then return pewpew.new_baf_blue end return pewpew.new_baf_red end,
local function new_line(v, index)
local dir = v % 2
local offset = v // 2
local n
local spacing = 40fx
local angle = 0fx
local w, h
local margin = 10fx
local margin2x = 20fx
if dir == 0 then
w = 0fx
h = (height - margin2x)
n = fmath.to_int(h / spacing)
angle = 0fx
end
if dir == 1 then
w = (width - margin2x)
h = 0fx
n = fmath.to_int(w / spacing)
angle = angle_helpers.angle_from_ratio_of_tau(1, 4)
end
if offset == 1 then
x = width - margin
y = height - margin
w = -w
h = -h
angle = angle + angle_helpers.angle_from_ratio_of_tau(1, 2)
else
x = margin
y = margin
end
for i = 0, n do
local x2 = x + ((w * i) // n)
local y2 = y + ((h * i) // n)
baf_funcs[index](i)(x2, y2, angle, 10fx, 30 * 25)
end
end
local function new_wave()
wave_number = wave_number + 1
if wave_number % 15 == 10 then
local x2, y2 = random_position()
local count = 1 + wave_number // 100
local type = pewpew.MothershipType.THREE_CORNERS
for count = 1, count do
pewpew.new_mothership(x2, y2, type, angle_helpers.random_angle())
end
end
if wave_number % 30 == 0 then
pewpew.play_ambient_sound("/static/levels/endless/waves/alert_sound.lua", 0)
new_line(0, 1)
new_line(1, 1)
new_line(2, 1)
new_line(3, 1)
else
local index = 1
if wave_number > 10 and fmath.random_int(1, 6) == 6 then
local range = 2 + wave_number // 20
if range > #baf_funcs then
range = #baf_funcs
end
index = fmath.random_int(2, range)
end
new_line(fmath.random_int(0, 4), index)
end
end
local goals_caught = 0
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/endless/waves/graphics.lua.pplmesh", 0)
pewpew.customizable_entity_configure_music_response(id, {scale_z_start = 1fx, scale_z_end = 7fx/6fx, color_start = 0xff8080ff, color_end = 0x80ffffff})
pewpew.customizable_entity_start_spawning(id, 0)
local time_entity = pewpew.new_customizable_entity(width / 2fx, height / 2fx)
pewpew.customizable_entity_set_mesh_scale(time_entity, 4fx)
pewpew.customizable_entity_set_mesh_z(time_entity, 0fx)
local ships = {}
for i = 0, pewpew.get_number_of_players() - 1 do
local position = player_helpers.get_spawn_position({width / 2fx, height / 2fx}, i)
local ship = player_helpers.new_player_ship(position[1], position[2], i)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(i, {shield = 3, cameraDistance = -40, move_joystick_color = 0xffff00aa, shoot_joystick_color = 0xffff00aa})
ships[#ships + 1] = ship
end
new_wave()
local time = 0
local sec = 32
local level_completed = false
local level_completed_time = 0
pewpew.add_update_callback(
function()
time = time + 1
if player_helpers.all_players_have_lost() == true then
player_helpers.stop_level_if_players_lost()
return;
end
if time % (30 * 8) == 0 then
waves_per_minute = waves_per_minute + 1
time_between_waves = 1800 // waves_per_minute
end
time_until_next_wave = time_until_next_wave - 1
if time_until_next_wave <= 0 then
new_wave()
time_until_next_wave = time_between_waves
end
if time % 500 == 499 then
if pewpew.get_entity_count(pewpew.EntityType.INERTIAC) < 2 then
local x, y = random_position()
pewpew.new_inertiac(x, y, fmath.random_fixedpoint(1fx/2fx, 1fx), angle_helpers.random_angle())
end
end
if time % 500 == 250 then
local x, y = random_position()
pewpew.new_bonus(x, y, pewpew.BonusType.WEAPON, {cannon = pewpew.CannonType.SINGLE, frequency = pewpew.CannonFrequency.FREQ_15, weapon_duration = 100})
end
if time % 350 == 300 then
local x, y = random_position()
pewpew.new_bomb(x, y, pewpew.BombType.SMALL_ATOMIZE)
end
if time % 800 == 700 then
local x, y = random_position()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {})
end
if time % 400 == 240 then
multi_helpers.spawn_reinstantiation_boxes_if_necessary()
end
if time % 1800 == 1799 then
local x, y = random_position()
pewpew.new_bonus(x, y, pewpew.BonusType.WEAPON, {cannon = pewpew.CannonType.DOUBLE_SWIPE, frequency = pewpew.CannonFrequency.FREQ_30, weapon_duration = 100})
end
end)
constants = {}
constants.width = 900fx
constants.height = 650fx
return constantsrequire("/static/levels/entities/entity.lua")
local BoxTemplate = {}
function BoxTemplate:new(x, y, outer_mesh, inner_mesh, callback, expiration_callback)
local o = Entity:new()
pewpew.customizable_entity_start_spawning(o.handle, 15)
o.update = BoxTemplate.update
o.setExpirationDuration = BoxTemplate.setExpirationDuration
pewpew.entity_set_position(o.handle, x, y)
pewpew.customizable_entity_set_mesh(o.handle, outer_mesh[1], outer_mesh[2])
pewpew.entity_set_radius(o.handle, 20fx)
o.inner_mesh_handle = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(o.inner_mesh_handle, inner_mesh[1], inner_mesh[2])
pewpew.customizable_entity_set_mesh_z(o.inner_mesh_handle, 10fx)
o.inner_mesh_angle = 0fx
o.animation = 0
o.animation_delta = 5
o.callback = callback
o.expiration_callback = expiration_callback
pewpew.customizable_entity_set_player_collision_callback(
o.handle, function(unused, player_id, entity_id)
pewpew.customizable_entity_start_exploding(o.inner_mesh_handle, 40)
if o.callback ~= nil then
o.callback(o, player_id, entity_id)
o.callback = nil
end
o:destroy(30)
end)
return o
end
function BoxTemplate:setExpirationDuration(date)
self.expiration_date = date
end
function BoxTemplate:update()
self.animation = self.animation + self.animation_delta
if self.animation > 0 then
self.animation_delta = self.animation_delta - 1
else
self.animation_delta = self.animation_delta + 1
end
self.inner_mesh_angle = self.inner_mesh_angle + 1fx/10fx
pewpew.customizable_entity_set_mesh_scale(self.handle, (100 + self.animation_delta)/100fx)
pewpew.customizable_entity_set_mesh_scale(self.inner_mesh_handle, (100 + self.animation_delta)/100fx)
pewpew.customizable_entity_set_mesh_angle(
self.inner_mesh_handle, self.inner_mesh_angle, 1fx, 1fx/2fx, 3fx/10fx)
if self.expiration_date ~= nil then
if self.expiration_date > 0 then
self.expiration_date = self.expiration_date - 1
if self.expiration_date <= 180 then
local alpha = (self.expiration_date * 255) // 180
local color = 0xffffff00 + alpha
pewpew.customizable_entity_set_mesh_color(self.handle, color)
pewpew.customizable_entity_set_mesh_color(self.inner_mesh_handle, color)
end
else
if self.expiration_callback ~= nil then
self.expiration_callback()
end
self:destroy(0)
pewpew.entity_destroy(self.inner_mesh_handle)
end
end
end
return BoxTemplate
entities = {}
Entity = {}
function Entity:new()
local o = {}
setmetatable(o, self)
self.__index = self
o.handle = pewpew.new_customizable_entity(0fx, 0fx)
o.must_be_destroyed = false
entities[o.handle] = o
return o
end
function Entity:update()
end
function Entity:destroy(destruction_duration)
self.must_be_destroyed = true
if destruction_duration == nil then
self.destruction_duration = 20
else
self.destruction_duration = destruction_duration
end
end
function Entity:reallyDestroy()
pewpew.customizable_entity_start_exploding(self.handle, self.destruction_duration)
end
function entityUpdate()
for k, v in pairs(entities) do
v:update()
if v.must_be_destroyed == true then
v:reallyDestroy()
entities[k] = nil
end
end
end
pewpew.add_update_callback(
function()
entityUpdate()
end)
local helpers = {}
function helpers.random_angle()
return fmath.random_fixedpoint(0fx, fmath.tau())
end
function helpers.angle_from_ratio_of_tau(numerator, denominator)
return fmath.tau() * fmath.from_fraction(numerator, denominator)
end
return helpers
local box = {}
function box.new(x, y, outer_mesh_info, inner_mesh_info, collision_callback, expiration)
if expiration == nil then
expiration = -1
end
local id = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_start_spawning(id, 15)
pewpew.customizable_entity_set_mesh(id, outer_mesh_info[1], outer_mesh_info[2])
pewpew.entity_set_radius(id, 20fx)
local inner_mesh_id = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(inner_mesh_id, inner_mesh_info[1], inner_mesh_info[2])
pewpew.customizable_entity_set_mesh_z(inner_mesh_id, 10fx)
local inner_mesh_angle = 0fx
local scale = 0fx
local scale_delta = fmath.from_fraction(1, 20)
local function collision_callback_wrapper(sdflsdf, player_id, ship_id)
pewpew.entity_set_update_callback(id, nil)
pewpew.customizable_entity_start_exploding(inner_mesh_id, 40)
pewpew.customizable_entity_start_exploding(id, 30)
if collision_callback ~= nil then
collision_callback(player_id, ship_id)
collision_callback = nil
end
end
pewpew.customizable_entity_set_player_collision_callback(id, collision_callback_wrapper)
local function update_callback()
scale = scale + scale_delta
if scale > 0fx then
scale_delta = scale_delta - fmath.from_fraction(1, 100)
else
scale_delta= scale_delta + fmath.from_fraction(1, 100)
end
pewpew.customizable_entity_set_mesh_scale(id, 1fx + scale)
pewpew.customizable_entity_set_mesh_scale(inner_mesh_id, 1fx + scale)
inner_mesh_angle = inner_mesh_angle + 0.409fx
pewpew.customizable_entity_set_mesh_angle(inner_mesh_id, inner_mesh_angle, 1fx, 0.2047fx, 0.1365fx)
if expiration > 0 then
expiration = expiration - 1
if expiration < 180 then
local alpha = (expiration * 255) // 180
local color = 0xffffff00 + alpha
pewpew.customizable_entity_set_mesh_color(id, color)
pewpew.customizable_entity_set_mesh_color(inner_mesh_id, color)
if expiration == 0 then
pewpew.customizable_entity_start_exploding(id, 1)
pewpew.entity_destroy(inner_mesh_id)
end
end
end
end
pewpew.entity_set_update_callback(id, update_callback)
return id
end
return box
local o = {}
function o.add_colision_polygon(center, radius, number_of_sides,offset)
local offset = offset or 0fx
for i = 0, number_of_sides - 1 do
local angle1 = fmath.tau() * fmath.from_fraction(i, number_of_sides) + offset
local angle2 = fmath.tau() * fmath.from_fraction(i + 1, number_of_sides) + offset
local y1, x1 = fmath.sincos(angle1)
x1 = x1 * radius
y1 = y1 * radius
local y2, x2 = fmath.sincos(angle2)
x2 = x2 * radius
y2 = y2 * radius
pewpew.add_wall(center[1] + x1, center[2] + y1, center[1] + x2, center[2] + y2)
end
end
return o
local helper = {}
function helper.matrix_vec_multiplication(matrix, vertex)
local new_vertex = {}
for i=1,3 do
local z = vertex[3]
if z == nil then
z = 0
end
new_vertex[i] = vertex[1] * matrix[i][1] + vertex[2] * matrix[i][2] + z * matrix[i][3]
end
return new_vertex
end
function helper.apply_matrix_transformation_to_vertexes(matrix, vertexes)
local new_vertexes = {}
for i=1,#vertexes do
table.insert(new_vertexes, helper.matrix_vec_multiplication(matrix, vertexes[i]))
end
return new_vertexes
end
function helper.rotate_vertexes_around_z(vertexes, angle)
local sin, cos = math.sincos(angle)
local matrix = {{cos, -sin, 0}, {sin, cos, 0}, {0, 0, 1}}
return helper.apply_matrix_transformation_to_vertexes(matrix, vertexes)
end
function helper.scale_and_translate_in_place(vertexes, scale, x, y, z)
for i=1,#vertexes do
vertexes[i][1] = vertexes[i][1] * scale + x
vertexes[i][2] = vertexes[i][2] * scale + y
if vertexes[i][3] then
vertexes[i][3] = vertexes[i][3] * scale + z
end
end
end
function helper.get_rotation_matrix(angle, x, y, z)
local inverseL = x * x + y * y + z * z
inverseL = 1 / math.sqrt(inverseL)
x = x * inverseL
y = y * inverseL
z = z * inverseL
local s,c = math.sincos(angle)
return {{(x * x * (1 - c) + c),
(y * x * (1 - c) + z * s),
(x * z * (1 - c) - y * s)},
{(x * y * (1 - c) - z * s),
(y * y * (1 - c) + c),
(y * z * (1 - c) + x * s)},
{(x * z * (1 - c) + y * s),
(y * z * (1 - c) - x * s),
(z * z * (1 - c) + c)}}
end
function helper.mul_matrix(mat1, mat2)
local result = {}
for i = 1, 3 do
result[i] = {}
for j = 1, 3 do
result[i][j] = 0
for k = 1, 3 do
result[i][j] = result[i][j] + mat1[i][k] * mat2[k][j]
end
end
end
return result
end
return helper
local helper = {}
local player_helper = require("/static/levels/helpers/player_helpers.lua")
helper.boxes = 0
helper.transparency_duration = 120
function helper.new_reinstantiation_box(x, y, init_ship_lambda)
local resurrection_lambda = function(box_id)
local x,y = pewpew.entity_get_position(box_id)
local players_that_lost = {}
for i = 0, pewpew.get_number_of_players() - 1 do
if pewpew.get_player_configuration(i).has_lost then
table.insert(players_that_lost, i)
end
end
if #players_that_lost > 0 then
local index = fmath.random_int(1, #players_that_lost)
local player_id = players_that_lost[index]
local ship_id = player_helper.new_player_ship(x, y, player_id)
pewpew.configure_player(player_id, {has_lost = false})
pewpew.make_player_ship_transparent(ship_id, helper.transparency_duration)
init_ship_lambda(ship_id, player_id)
end
helper.boxes = helper.boxes - 1
end
pewpew.new_bonus(x, y, pewpew.BonusType.REINSTANTIATION, {taken_callback = resurrection_lambda, box_duration = 30*60*60*2})
helper.boxes = helper.boxes + 1
end
function helper.configure_reinstantiation(reinstantiation_strat, position_lambda, init_ship_lambda)
helper.strat = reinstantiation_strat
helper.position_lambda = position_lambda
helper.time = 0
helper.init_ship_lambda = init_ship_lambda
helper.reinstantiation_strat_1_enabled = false
return o
end
function helper.spawn_reinstantiation_boxes_if_necessary()
if helper.strat == 1 then
if helper.reinstantiation_strat_1_enabled == false then
return
end
end
local n = player_helper.number_of_dead_players()
if n == 0 then
return
end
while n > helper.boxes do
local x,y = helper.position_lambda()
helper.new_reinstantiation_box(x, y, helper.init_ship_lambda)
if helper.strat == 1 then
helper.reinstantiation_strat_1_enabled = false
return
end
end
end
function helper.reinstantiation_update()
if helper.time < 150 then
helper.time = helper.time + 1
return
end
if pewpew.get_number_of_players() == 1 then
return
end
helper.time = 0
helper.spawn_reinstantiation_boxes_if_necessary()
end
function helper.enable_reinstantiation_box()
helper.reinstantiation_strat_1_enabled = true
end
return helper
local helper = {}
function helper.get_spawn_position(center, i)
local horizontal_offset = (-(pewpew.get_number_of_players() - 1) * 30) / 2 + (i * 30)
return {center[1] + fmath.to_fixedpoint(horizontal_offset), center[2]}
end
helper.player_ships = {}
function helper.add_arrow(target_id, color)
for i = #helper.player_ships, 1, -1  do
local ship_id = helper.player_ships[i].ship_id
if pewpew.entity_get_is_alive(ship_id) then
pewpew.add_arrow_to_player_ship(ship_id, target_id, color)
else
helper.player_ships[i] = helper.player_ships[#helper.player_ships]
table.remove(helper.player_ships, #helper.player_ships)
end
end
end
function helper.new_player_ship(x, y, i)
local ship = pewpew.new_player_ship(x, y, i)
table.insert(helper.player_ships, {ship_id=ship, player_id=i})
return ship
end
function helper.all_players_have_lost()
for i = 0, pewpew.get_number_of_players() - 1 do
if pewpew.get_player_configuration(i).has_lost == false then
return false
end
end
return true
end
function helper.number_of_dead_players()
local n = 0
for i = 0, pewpew.get_number_of_players() - 1 do
if pewpew.get_player_configuration(i).has_lost == true then
n = n + 1
end
end
return n
end
function helper.number_of_players_alive()
local n = 0
for i = 0, pewpew.get_number_of_players() - 1 do
if pewpew.get_player_configuration(i).has_lost == false then
n = n + 1
end
end
return n
end
function helper.all_player_shields()
local total_shields = 0
for i = 0, pewpew.get_number_of_players() - 1 do
total_shields = total_shields + pewpew.get_player_configuration(i).shield
end
return total_shields
end
function helper.stop_level_if_players_lost()
if pewpew.get_time() % 8 ~= 0 then
return
end
if helper.all_players_have_lost() then
pewpew.stop_game()
end
end
function helper.destroy_ships_if_player_lost_deprecated()
for i = #helper.player_ships,1,-1  do
local player_id = helper.player_ships[i].player_id
if pewpew.get_player_configuration(player_id).has_lost == true then
pewpew.entity_destroy(helper.player_ships[i].ship_id)
helper.player_ships[i] = helper.player_ships[#helper.player_ships]
table.remove(helper.player_ships, #helper.player_ships)
end
end
end
function helper.destroy_ships_if_player_lost()
for i = #helper.player_ships,1,-1  do
local player_id = helper.player_ships[i].player_id
if pewpew.get_player_configuration(player_id).has_lost == true then
local ship_id = helper.player_ships[i].ship_id
if pewpew.entity_get_is_started_to_be_destroyed(ship_id) == false then
if pewpew.entity_get_is_alive(ship_id) == true then
pewpew.configure_player(player_id, {has_lost = false, shield = 0})
pewpew.add_damage_to_player_ship(ship_id, 1)
end
helper.player_ships[i] = helper.player_ships[#helper.player_ships]
table.remove(helper.player_ships, #helper.player_ships)
end
end
end
end
function helper.spawn_away_from_players(position_lambda)
for i = #helper.player_ships,1,-1  do
local ship_id = helper.player_ships[i].ship_id
if pewpew.entity_get_is_alive(ship_id) == false then
helper.player_ships[i] = helper.player_ships[#helper.player_ships]
table.remove(helper.player_ships, #helper.player_ships)
end
end
local best_length = -1fx
local best_x = 0fx
local best_y = 0fx
for j = 1, 3 do
local current_x, current_y = position_lambda()
local current_length = 9999fx
for i = 1,#helper.player_ships do
local ship_id = helper.player_ships[i].ship_id
local x, y = pewpew.entity_get_position(ship_id)
local dx = current_x - x
local dy = current_y - y
if dx < 0fx then
dx = -dx
end
if dy < 0fx then
dy = -dy
end
local manhattan_length = dx + dy
if manhattan_length < current_length then
current_length = manhattan_length
end
end
if current_length > best_length then
if current_length > 150fx then
return current_x, current_y
end
best_x = current_x
best_y = current_y
best_length = current_length
end
end
return best_x, best_y
end
return helper
local helper = {}
function helper.get_total_score()
local total_score = 0
for i = 0, pewpew.get_number_of_players() - 1 do
total_score = total_score + pewpew.get_score_of_player(i)
end
return total_score
end
return helper
function split(str, pat)
local t = {}
local fpat = "(.-)" .. pat
local last_end = 1
local s, e, cap = str:find(fpat, 1)
while s do
if s ~= 1 or cap ~= "" then
table.insert(t,cap)
end
last_end = e+1
s, e, cap = str:find(fpat, last_end)
end
if last_end <= #str then
cap = str:sub(last_end)
table.insert(t, cap)
end
return t
end
function parseSound(link)
local parts = split(link, '%%22')
local sound = {}
for i = 2, #parts,2 do
local value = parts[i + 1]:sub(4, -4)
if parts[i] == 'waveform' then
value = parts[i + 2]
end
if parts[i] == 'amplification' then
value = value / 100.0
end
if value == "true" then
value = true
end
if value == "false" then
value = false
end
sound[parts[i]] = value
end
return sound
end
function EditedSound(sound, new_kvs)
local sound_copy = {}
for k,v in pairs(sound) do
sound_copy[k] = v
end
for k,v in pairs(new_kvs) do
sound_copy[k] = v
end
return sound_copy
end
vec3 = {}
vec3.__index = vec3
function vec3.new(x, y, z)
return setmetatable({ x or 0, y or 0, z or 0 }, vec3)
end
local function isvec3(v)
return type(v) == 'table' and type(v[1]) == 'number' and type(v[2]) == 'number' and type(v[3]) == 'number'
end
function vec3.__unm(v)
return vec3(-v[1], -v[2], -v[3])
end
function vec3.__add(a, b)
assert(isvec3(a) and isvec3(b), "Add: wrong argument types.")
return vec3(a[1]+b[1], a[2]+b[2], a[3]+b[3])
end
function vec3.__sub(a,b)
assert(isvec3(a) and isvec3(b), "Sub: wrong argument types.")
return vec3(a[1]-b[1], a[2]-b[2], a[3]-b[3])
end
function vec3.__mul(a,b)
if type(a) == "number" then
return vec3(a*b[1], a*b[2], a*b[3])
elseif type(b) == "number" then
return vec3(b*a[1], b*a[2], b*a[3])
else
assert(isvec3(a) and isvec3(b), "Mul: wrong argument types.")
return a[1]*b[1] + a[2]*b[2] + a[3]*b[3]
end
end
function vec3.__div(a,b)
assert(isvec3(a) and type(b) == "number", "wrong argument types.")
return vec3(a[1] / b, a[2] / b, a[3] / b)
end
setmetatable(vec3, { __call = function(_, ...) return vec3.new(...) end })
local helpers = {}
function helpers.vector_from_angle_and_norm(angle, norm)
local y,x = fmath.sincos(angle)
y = y * norm
x = x * norm
return x,y
end
return helpers
local w = 1000fx
local h = 1200fx
local center_x = w/2fx
local center_y = h/2fx
local path =  "/static/levels/levels_for_ui/blitz/podium_graphics.lua"
local data = {
players = {},
title = ""
for i=1,3 do
local index_str = "" .. i
local player_name = pewpewinternal.get_key_value("n" .. index_str)
local ship_id = pewpewinternal.get_key_value("s" .. index_str)
local trail_id = pewpewinternal.get_key_value("t" .. index_str)
if player_name ~= nil then
pewpew.print("player_name" .. player_name)
pewpew.print("ship_id" .. ship_id)
pewpew.print("trail_id" .. trail_id)
table.insert(data.players, {player_name, tonumber(ship_id), tonumber(trail_id)})
end
end
data.title = pewpewinternal.get_key_value("title")
local colors = {
0xffff00ff,
0xaaaaaaff,
0xff8000ff,
local spacing = 150fx
local spacings = {
spacing,
-spacing,
function Interpolate(t, halflife, max)
local exponent = -fmath.ln(2fx)  * (t/ halflife)
return (1 - fmath.exp(exponent)) * max
end
pewpew.set_level_size(w, h)
local id = pewpew.new_customizable_entity(center_x, center_y)
pewpew.customizable_entity_set_mesh(id, path, 0)
local id = pewpew.new_customizable_entity(center_x, center_y)
pewpew.customizable_entity_set_mesh(id, path, 0)
function NewPodiumMeshes(x, y, color, rank)
local radius = 75fx
for i = 1, 3-rank do
local id = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(id, path, 1 + i)
pewpew.customizable_entity_set_mesh_color(id, color)
pewpew.customizable_entity_set_mesh_scale(id, (radius + 25fx * i / 2fx) / 100fx)
pewpew.customizable_entity_set_mesh_angle(id, fmath.tau() / 8fx, 0fx, 0fx, 1fx)
pewpew.customizable_entity_start_spawning(id, 80)
end
end
function NewPodiumWithShip(ship_number)
local x = center_x + spacings[ship_number]
local y = center_y
local x2 = x + 400fx
if ship_number == 2 then
x2 = x - 400fx
end
local ship = pewpewinternal.new_fake_ship(x2, h, data.players[ship_number][2], data.players[ship_number][3])
pewpewinternal.fake_ship_set_destination(ship, x, y)
local y_offset = 400fx
local podium = pewpew.new_customizable_entity(x, y)
pewpew.entity_set_update_callback(podium, function()
if y_offset > 0fx then
pewpewinternal.fake_ship_set_destination(ship, x, y + y_offset)
y_offset = y_offset - 3.3000fx
end
local sx, sy = pewpew.entity_get_position(ship)
local dx = fmath.abs_fixedpoint(x - sx)
local dy = fmath.abs_fixedpoint(y - sy)
if dx < 10fx and dy < 10fx then
NewPodiumMeshes(x, y, colors[ship_number], ship_number - 1)
local id = pewpew.new_customizable_entity(x, y - 130fx)
pewpew.customizable_entity_set_mesh_scale(id, 0.2400fx)
pewpew.customizable_entity_set_mesh_z(id, 60fx)
pewpew.customizable_entity_set_mesh_angle(id, 1fx / 2fx, 1fx, 0fx, 0fx)
pewpew.customizable_entity_set_string(id, data.players[ship_number][1])
local t = 0
pewpew.entity_set_update_callback(podium, function()
if t < 100 then
t = t + 1
if fmath.random_int(0,100) < 100-t then
return
end
end
for i=1,1 do
local sin,cos = fmath.sincos(fmath.random_fixedpoint(0fx, fmath.tau()))
local inner_r = fmath.random_fixedpoint(30fx,50fx)
local speed = fmath.random_fixedpoint(0.2000fx, 1.2000fx)
local duration = fmath.random_int(30,40)
pewpew.add_particle(x + sin * inner_r, y + cos * inner_r, 0fx, sin * speed, cos * speed, 0fx, colors[ship_number], duration)
end
end)
end
end)
end
pewpew.configure_player(0, {camera_x_override = w/2fx, camera_y_override = h/2fx, camera_rotation_x_axis = 0fx/100fx, move_joystick_color = 0, shoot_joystick_color = 0})
local time = 0fx
pewpew.add_update_callback(function()
local x_axis = 0.1048fx + Interpolate(time, 200fx, -0.1048fx*2fx)
local y_override = h/2fx + 300fx - Interpolate(time, 100fx, 300fx)
local camera_d = Interpolate(time, 200fx, -200fx)
pewpew.configure_player(0, {camera_rotation_x_axis = x_axis, camera_x_override = w/2fx, camera_y_override = y_override, camera_distance = camera_d})
if time % 30fx == 20fx then
local index = 3 - (fmath.to_int(time) // 30)
if index > 0 and index <= #data.players then
NewPodiumWithShip(index)
end
end
if time == 50fx then
local id = pewpew.new_customizable_entity(center_x, center_y + 110fx)
pewpew.customizable_entity_set_mesh_scale(id, 1fx)
pewpew.customizable_entity_set_string(id, data.title)
pewpew.customizable_entity_set_mesh_z(id, 160fx)
pewpew.customizable_entity_set_position_interpolation(id, false)
end
time = time + 1fx
end)
local ch = require("/static/graphics/helpers/color_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local m = mh.new_mesh()
local c = 0xffffff10
local d = 5
for x = -1000, 1000, 50 do
for y = -1000, 1000, 50 do
mh.add_segments_to_mesh(m, {{x-d,y,0}, {x+d,y,0}, {x,y-d,0}, {x,y+d,0}}, {c,c,c,c})
end
end
meshes = { m }
for i = 1,20 do
local m2 = mh.new_mesh()
local side_length = 100 * math.sqrt(2)
local compute_vertex = function(i)
local x = side_length/2
local y = -side_length  / 2
local j = (i-1) % 10
y = y + (side_length / 10) * j
local rotate_count = (i-1)//10
for r = 0, rotate_count do
local x2 = x
local y2 = y
x = -y2
y = x2
end
return {x, y, 0}, 0xffffffff
end
mh.add_computed_segments_to_mesh(m2, 40, compute_vertex, true)
table.insert(meshes, m2)
end
local path = "/static/levels/levels_for_ui/blitz/waiting_graphics.lua"
local function spawn_disc_spiral(factor, swap, size)
local id = pewpew.new_customizable_entity(size[1] / 2fx, size[2] / 2fx)
pewpew.customizable_entity_set_mesh(id, path, 0)
local time = 0
pewpew.entity_set_update_callback(id, function(entity_id)
time = time + 1
local sin, cos = fmath.sincos(fmath.to_fixedpoint(time) / 30fx)
pewpew.customizable_entity_set_mesh_angle(entity_id, fmath.tau() / 60fx * cos, 0fx, 0fx, swap and -1fx or 1fx)
end)
pewpew.customizable_entity_set_position_interpolation(id, true)
pewpew.customizable_entity_set_mesh_scale(id, factor, factor, 1fx)
pewpew.customizable_entity_start_spawning(id, 70)
end
local function spawn_little_spirals(factor, size)
for i = 1, 32 do
local x = size[1] / 2fx + fmath.random_fixedpoint(-1500fx, 1500fx)
local y = size[2] / 2fx + fmath.random_fixedpoint(-1500fx, 1500fx)
local id = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(id, path, 1)
local random_speed_offset = fmath.random_fixedpoint(640fx, 1280fx)
pewpew.entity_set_update_callback(id, function(entity_id)
local angle = fmath.tau() / (1280fx - random_speed_offset)
pewpew.customizable_entity_add_rotation_to_mesh(entity_id, angle, 0fx, 0fx, -1fx)
end)
pewpew.customizable_entity_set_position_interpolation(id, true)
pewpew.customizable_entity_set_mesh_scale(id, factor / 2fx, factor / 2fx, 1fx)
pewpew.customizable_entity_start_spawning(id, 70)
pewpew.customizable_entity_set_mesh_color(id, 0xff000020)
pewpew.customizable_entity_set_mesh_z(id, fmath.random_fixedpoint(-3000fx, -2000fx))
end
end
local factor = 1fx
local padding = 50fx
local radius = 300fx
local width = (2fx * radius * factor) + padding * 2fx
local height = (2fx * radius * factor) + padding * 2fx
pewpew.set_level_size(width, height)
spawn_disc_spiral(factor, false, { width, height })
spawn_disc_spiral(factor, true, { width, height })
local id = pewpew.new_customizable_entity(width / 2fx, height / 2fx)
pewpew.customizable_entity_set_mesh(id, path, 1)
pewpew.entity_set_update_callback(id, function(entity_id)
pewpew.customizable_entity_add_rotation_to_mesh(entity_id, fmath.tau() / 1280fx, 0fx, 0fx, -1fx)
end)
pewpew.customizable_entity_set_position_interpolation(id, true)
pewpew.customizable_entity_set_mesh_scale(id, factor, factor, 1fx)
pewpew.customizable_entity_start_spawning(id, 70)
pewpew.customizable_entity_set_mesh_color(id, 0xff0000ff)
spawn_little_spirals(factor, { width, height })
local collisions = require("/static/levels/helpers/collision_helpers.lua")
collisions.add_colision_polygon({ width / 2fx, height / 2fx }, radius * factor, 80)
local ship = pewpew.new_player_ship(width / 2fx, height / 2fx, 0)
pewpew.add_update_callback(function()
local x,y = pewpew.entity_get_position(ship)
pewpewinternal.set_key_value("x", "" .. fmath.to_int(x))
pewpewinternal.set_key_value("y", "" .. fmath.to_int(y))
end)local ch = require("/static/graphics/helpers/color_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local radius = 275
meshes = {mh.new_mesh(), mh.new_mesh()}
local count = 12
local offset = math.pi * 2 / count
local mesh_segments = {}
for i = 0, math.pi * 2, offset do
local sin, cos = math.sin(i), math.cos(i)
for j = -math.pi * 2, math.pi * 2, offset do
local x = j / math.pi * 2 * 200
local y = (math.exp(j) + math.exp(-j)) / 2 * 15
local ix, iy = cos * radius, sin * radius
local rx, ry = y * cos - x * sin, x * cos + sin * y
table.insert(mesh_segments, #meshes[1].vertexes)
table.insert(meshes[1].vertexes, { ix + rx, iy + ry, (math.sqrt(y) - 4) * 100 })
table.insert(meshes[1].colors, ch.make_color_with_alpha(0x0000ffff, (math.sqrt(y) - 4) * 100))
end
end
table.insert(mesh_segments, 0)
table.insert(meshes[1].segments, mesh_segments)
count = 10
mesh_segments = {}
local step = math.pi * 2 / 32
for i = 0, count - 1 do
local start = i * math.pi * 2 / count
for j = 0, 32 do
local sin, cos = math.sin(j * step - start), math.cos(j * step - start)
local rt = (radius + 15) * (j / 32)
local rt2 = radius * 2 * j / 32
table.insert(meshes[2].vertexes, { cos * rt, sin * rt, (-2 * radius + rt2) * 10 })
table.insert(mesh_segments, #meshes[2].vertexes - 1)
table.insert(meshes[2].colors, 0xffffff00+ (32-j) * 6)
end
table.insert(meshes[2].segments, mesh_segments)
mesh_segments = {}
end
return {
{"Català", 1.1024fx},
{"#00ff00ffJ0anJosep", 1fx}, {"", 1fx},
{"Nederlands", 1.1024fx},
{"#00dd00ffhcr5", 1fx}, {"", 1fx},
{"Deutsch", 1.1024fx},
{"#00ff00ffLithium#ffffffff, #ff0da7ffAMPW#ffffffff, #00ffffffDoge#ff00ffffWave", 1fx}, {"", 1fx},
{"Ελληνικά", 1.1024fx},
{"#000090ffMutoX", 1fx}, {"", 1fx},
{"Français", 1.1024fx},
{"#00ff00ffLithium#ffffffff, #0080ffffJ#ffff00ffF", 1fx}, {"", 1fx},
{"Hrvatski", 1.1024fx},
{"#800000ffBlankEra", 1fx}, {"", 1fx},
{"Magyar", 1.1024fx},
{"#ff0000ffRA#ffffffffTT#00ff00ffLE#0000ffffR#ffff00ffP#ff0080ffL#00ffffffA#8080ffffY#808080ffE", 1fx}, {"", 1fx},
{"Indonesia", 1.1024fx},
{"#ff7700ffStellarIP#ffffffff, #ffff00ffNo#ffffffffis#ff8000ffia#ffffffff, #00ff00ffS#00ffffffk#0000ffffyn#00ffffffe#00ff00fft#ffffffff, #ff0000ffF#ffffffffl#80ffffffa#00ffffffsher#008080ffø", 1fx}, {"", 1fx},
{"Italiano", 1.1024fx},
{"Simoubuntu", 1fx}, {"", 1fx},
{"Қазақша", 1.1024fx},
{"#0000ffffAli#ffffffff2008#00ff00ffuzb", 1fx}, {"", 1fx},
{"Lietuvių", 1.1024fx},
{"#ff0000ffSKPG#ffffffff-#0000ffffTech#ffffffff, #8080ffffTasty Kiwi", 1fx}, {"", 1fx},
{"Polski", 1.1024fx},
{"#0300faffFracix#ffffffff, #404040ffd#808080ffot#ffffffffs", 1fx}, {"", 1fx},
{"Português", 1.1024fx},
{"#e8c02affMIDNIGHT#ffffffff, MaxXP#ffffffff, #2cff00ffKlgor#f1ff00ff1803#ffffffff, #fbf52affbu#18f212ffbu#197ddfffn#ffffffffo", 1fx}, {"", 1fx},
{"Română", 1.1024fx},
{"#ffff00fftav#ffff80ffitu", 1fx}, {"", 1fx},
{"Русский", 1.1024fx},
{"#8000ffffneon#ff2f00ffcube", 1fx}, {"", 1fx},
{"Español", 1.1024fx},
{"#ff9900ffAngel-24", 1fx}, {"", 1fx},
{"Tagalog", 1.1024fx},
{"#8000ffffnoobie#800000ff213", 1fx}, {"", 1fx},
{"Türkçe", 1.1024fx},
{"kajxqeirscl#ffffffff, #00ffffffEfe Keskin", 1fx}, {"", 1fx},
{"Українська", 1.1024fx},
{"#0080ffffMnHs#ffffffff, #8a2be2ffQuarlify#ffffffff, #7cf113ffFoch#ffffffff, #5050ffffArtemiy#60aaffffKra", 1fx}, {"", 1fx},
{"O'zbek", 1.1024fx},
{"#0000ffffAli2008uzb", 1fx}, {"", 1fx},
{"Tiếng Việt", 1.1024fx},
{"#0000ffffHAPPY#0080ffffTUNE#ffffffff, #ff8000ffT#808000ffe#008000ffm#008080ffV#0080ffff.", 1fx}, {"", 1fx},
{"ქართული", 1.1024fx},
{"geovankun", 1fx}, {"", 1fx},
{"日本語", 1.1024fx},
{"#7636c6ffAMPHASHx2109#ffffffff, #a827ccffRavener", 1fx}, {"", 1fx},
{"中文 (简体)", 1.1024fx},
{"#00fffffflkw1125", 1fx}, {"", 1fx},
{"#80ff80ffCode", 1.1024fx},
{"#aaffaaffHTTP 418", 1fx}, {"", 1fx},
{"#ff80aaffMeme-nglish", 1.1024fx},
{"#00ff00ffFlavour#ffffffff, #800000ffBlankEra#ffffffff, #ff0000ffF#ffffffffl#80ffffffa#00ffffffsher#008080ffø", 1fx}, {"", 1fx},
{"#ffff88ffPirate Speak", 1.1024fx},
{"#ffffff80StellarIP#ffffffff, #0080ffffF#00fffffflash#80ffffffe#ffffffffr#ff8000ffø", 1fx}, {"", 1fx},
{"#f8c8dcffUwU", 1.1024fx},
{"#404040ffd#808080ffot#ffffffffs", 1fx}, {"", 1fx},
{"", 1fx}
local translators = require("/static/levels/levels_for_ui/credits/credit_strings.lua")
local text = {
{"PewPew Live Team", 2.2048fx}, {"", 1fx}, {"", 1fx},
{"Team Leader", 1.2048fx},
{"#0080ffffJ#ffff00ffF", 1fx}, {"", 1fx},
{"Core Team", 1.2048fx},
{"#00ff00ffFLAVOUR#ffffffff, #0000ffffMod#0080ffffEngineer#ffffffff, #ff0000ffSKPG#ffffffff-#0000ffffTech#ffffffff, #8080ffffTasty Kiwi", 1fx}, {"", 1fx},
{"Translators", 1.2048fx}, {"", 1fx},
for i = 1, #translators do
table.insert(text, translators[i])
end
table.insert(text, {"Discord Moderation Team", 1.2048fx})
table.insert(text, {"#00ffffffDoodleDude#ffffffff, #9d78f2ffDerp#ffffffff, #00ffffffDoge#ff00ffffWave#ffffffff, #0080ffffMnHs#ffffffff, K#ff80ffffr#80ffffffi#8080ffffs#00ff80ffp#0080ffffy#ff0000ffø", 1fx})
table.insert(text, {"", 1fx})
table.insert(text, {"", 1fx})
table.insert(text, {"Discord Helpers", 1.2048fx})
table.insert(text, {"#ffff00fftav#ffff80ffitu#ffffffff", 1fx})
local w = 1600fx
local h = 500fx + 45fx * #text
local margin = 100fx
pewpew.set_level_size(w, h)
pewpew.add_teleporter_zone(margin, margin, w - margin, h - margin)
ship = pewpew.new_player_ship(w / 2fx, h - 70fx, 0)
pewpew.set_player_ship_speed(ship, 2fx, 0fx, -1)
local camera_distance = -100fx
pewpew.configure_player(0, {camera_distance = camera_distance, shield = 9999, camera_rotation_x_axis = fmath.tau() / - 16fx})
local function make_text(text)
for i = 0, #text - 1 do
if text[i + 1][1] ~= "" then
local text_size = text[i + 1][2]
local id = pewpew.new_customizable_entity(w / 2fx, (h - (45fx  * fmath.to_fixedpoint(i))))
local z = -10fx
if text_size == 1fx then
z = 20fx
end
pewpew.customizable_entity_set_string(id, text[i + 1][1])
pewpew.customizable_entity_set_mesh_scale(id, text_size)
pewpew.customizable_entity_set_mesh_z(id, z)
end
end
end
make_text(text)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local m = mh.new_mesh()
local c = 0xffffff20
local w = 0.5
local d = 0.1
mh.add_line_to_mesh(m, { { -w + d, -w}, { -w,-w}, {-w, -w+d} }, { c, c, c }, false)
mh.add_line_to_mesh(m, { { w - d, w}, { w,w}, {w, w-d} }, { c, c, c }, false)
mh.add_line_to_mesh(m, { { w - d, -w}, { w,-w}, {w, -w+d} }, { c, c, c }, false)
mh.add_line_to_mesh(m, { { -w + d, w}, { -w,w}, {-w, w-d} }, { c, c, c }, false)
meshes = {m}local size = 100fx
local mesh_index = 1
local size = fmath.to_fixedpoint(tonumber(pewpewinternal.get_key_value("size")))
pewpew.set_level_size(size, size)
pewpew.configure_player(0, {camera_distance = -500fx})
local id = pewpew.new_customizable_entity(size / 2fx, size / 2fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/encyclopedia/graphics.lua", 0)
pewpew.customizable_entity_set_mesh_scale(id, size)
local mesh_helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local color_helpers = require("/static/graphics/helpers/color_helpers.lua")
function CreateDiskInnerMesh()
local mesh = mesh_helpers.new_mesh()
mesh_helpers.add_horizontal_regular_polygon_to_mesh(mesh, {0,0,0}, 12, 6, 0x11aaffff, 0)
mesh_helpers.add_regular_polygon_to_mesh(mesh, {0,0,0}, {1,0,0}, 12, 6, 0x11aaffff, 0)
return mesh
end
function CreateLevelMesh()
local mesh = mesh_helpers.new_mesh()
local color = color_helpers.make_color(255, 255, 255, 255)
local w = 6000
local h = 400
mesh_helpers.add_horizontal_rectangle(mesh, {w / 2, h / 2, 0}, w, h, color)
local color = color_helpers.make_color(255, 255, 255, 40)
local color2 = color_helpers.make_color(0, 255, 255, 255)
local x = 50
local z = 150
while x < 2700 do
mesh_helpers.add_line_to_mesh(mesh, {{x, 0, 0}, {x, h, 0}}, { color, color})
x = x + 50
end
while x < 5950 do
for y = 50, 350, 50 do
if (x + y) % 100 == 0 then
mesh_helpers.add_line_to_mesh(mesh, {{x, y - 5, 0}, {x, y + 5, 0}}, {color, color})
mesh_helpers.add_line_to_mesh(mesh, {{x - 5, y, 0}, {x + 5, y, 0}}, {color, color})
end
end
x = x + 75
mesh_helpers.add_line_to_mesh(mesh, {{x + 20, -20, z}, {x + 75 - 20, -20, z}}, {color, color})
mesh_helpers.add_line_to_mesh(mesh, {{x + 20, h + 20, z}, {x + 75 - 20, h + 20, z}}, {color, color})
mesh_helpers.add_line_to_mesh(mesh, {{x, -200, z},{x, -20, z}, {x, 0, 0}}, {color2, color2, color})
mesh_helpers.add_line_to_mesh(mesh, {{x, h, 0}, {x, h + 20, z}, {x, h + 20 + 200, z}}, {color, color2, color2})
end
return mesh
end
meshes = {CreateLevelMesh(), CreateDiskInnerMesh()}
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local box_template = require("/static/levels/entities/box_template.lua")
function newIntroBox(x, y)
local x = fmath.to_fixedpoint(x)
local y = fmath.to_fixedpoint(y)
local o = box_template:new(
x, y, {"/static/graphics/boxes.lua", 1}, {"/static/levels/levels_for_ui/intro/graphics", 1},
function(box, player_id)
pewpew.play_sound("/static/sounds/bonus_shield_pickup.lua", 0, x, y)
pewpew.create_explosion(x, y, 0xffff00ff, 1fx, 40)
end)
return o
end
pewpew.set_level_size(6000fx, 400fx)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/intro/graphics.lua", 0)
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_6, cannon = pewpew.CannonType.DOUBLE}
local player_config = {camera_distance = -260, shield = 3}
local first_ship = player_helpers.new_player_ship(10fx, 200fx, 0)
pewpew.configure_player_ship_weapon(first_ship, weapon_config)
pewpew.configure_player(0, player_config)
local ship = player_helpers.new_player_ship(400fx, 10fx, 1)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(1, player_config)
local ship = player_helpers.new_player_ship(400fx, 390fx, 2)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(2, player_config)
local ship = player_helpers.new_player_ship(3900fx, 200fx, 3)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(3, player_config)
local box_x = 4600
local box_y = 200
newIntroBox(box_x - 50, box_y)
newIntroBox(box_x, box_y - 50)
newIntroBox(box_x, box_y + 50)
newIntroBox(box_x + 50, box_y)
local angle = angle_helpers.angle_from_ratio_of_tau(1, 4)
for i = 0, 20, 2 do
if (fmath.random_int(0, 1) == 0) then
angle = -angle
end
local y = fmath.random_fixedpoint(10fx, 390fx)
pewpew.new_rolling_sphere(2500fx + i * 50fx, y, angle, 6fx)
end
local time = 0
local camera_distance = 990fx
local brownians_created = false
local inertiac_created = false
pewpew.add_update_callback(
function()
time = time + 1
if time > 220 and time < 340 then
camera_distance = camera_distance - (time / 60fx)
end
if time > 755-18 then
camera_distance = camera_distance + 5
end
local scroll_duration = 380
if time < scroll_duration then
local x, y = pewpew.entity_get_position(first_ship)
local x_offset = (fmath.to_fixedpoint(scroll_duration - time) - 1fx) * (30fx / fmath.to_fixedpoint(scroll_duration))
pewpew.configure_player(0, {camera_x_override = x + x_offset, camera_y_override = y})
end
pewpew.configure_player(0, {camera_distance = camera_distance, shield = 3})
local x, y = pewpew.entity_get_position(first_ship)
if x > 3600fx and brownians_created == false then
brownians_created = true
for i = 0, 30 do
pewpew.new_brownian(4300fx, 200fx)
end
end
if x > 4750fx and inertiac_created == false then
inertiac_created = true
for i = 0, 3 do
pewpew.new_inertiac(5100fx, 200fx, 0fx, angle_helpers.random_angle())
end
pewpew.new_mothership(5100fx, 100fx, pewpew.MothershipType.SEVEN_CORNERS, fmath.tau())
pewpew.new_mothership(5100fx, 300fx, pewpew.MothershipType.SEVEN_CORNERS, fmath.tau())
end
end)
local data = require("/static/levels/levels_for_ui/licenses/licenses.lua")
function split_and_append(dest, to_split)
local from  = 1
local delim_from, delim_to = string.find(to_split, '\n', from)
while delim_from do
table.insert(dest, string.sub(to_split, from, delim_from-1))
from  = delim_to + 1
delim_from, delim_to = string.find(to_split, '\n', from)
end
table.insert(dest, string.sub(to_split, from))
end
text = {}
split_and_append(text, data[1][1])
split_and_append(text, data[2])
split_and_append(text, data[1][2])
split_and_append(text, data[2])
split_and_append(text, data[1][3])
split_and_append(text, data[2])
split_and_append(text, data[1][4])
split_and_append(text, data[2])
local w = 2300fx
local h = 500fx + 45fx * #text
local margin = 100fx
pewpew.set_level_size(w, h)
pewpew.add_teleporter_zone(margin, margin, w - margin, h - margin)
ship = pewpew.new_player_ship(w / 2fx, h - 70fx, 0)
pewpew.set_player_ship_speed(ship, 2fx, 0fx, -1)
local camera_distance = -500fx
pewpew.configure_player(0, {camera_distance = camera_distance, shield = 9999, camera_rotation_x_axis = fmath.tau() / - 16fx})
local function make_text(text)
for i = 0, #text - 1 do
if text[i + 1] ~= "" then
local id = pewpew.new_customizable_entity(w / 2fx, (h - (45fx  * fmath.to_fixedpoint(i))))
local z = -10fx
pewpew.customizable_entity_set_string(id, text[i + 1])
pewpew.customizable_entity_set_mesh_z(id, z)
end
end
end
make_text(text)
libraries = {
#00ff00ffLua 5.3
#00ffffffCopyright (c) 1994-2023 Lua.org, PUC-Rio.
#00ff00ffMiniz
#00ffffffCopyright 2013-2014 RAD Game Tools and Valve Software
#00ffffffCopyright 2010-2014 Rich Geldreich and Tenacious Software LLC
#00ff00ffgason
#00ffffffCopyright (c) 2013-2015 Ivan Vashchaev
#00ff00ffPicoSHA2
#00ffffffCopyright (c) 2017 okdshin
meat = [[
Permission is hereby granted, free of charge, to any person obtaining a copy of
this software and associated documentation files (the "Software"), to deal in
the Software without restriction, including without limitation the rights to
use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of
the Software, and to permit persons to whom the Software is furnished to do so,
subject to the following conditions:
The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS
FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR
COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
return {libraries, meat}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local o = {}
function o.add_dashes(m, x, y, dx, dy, dz, color, count)
for n = 0,count do
mh.add_line_to_mesh(m, { { x + dx * n, y + dy * n, dz * n }, { x + dx * (n + 0.5), y + dy * (n + 0.5), dz * (n + 0.5)} }, { color, color }, false)
end
end
function o.add_dashes_to_corner(m, x, y, w, h)
local color = 0xffffffff
local n = 10
local dx = 10
local dy = 10
local dz = 20
local x2 = x + w
local y2 = y + h
o.add_dashes(m, x, y, -dx, 0, 0, color, n)
o.add_dashes(m, x, y, 0, -dy, 0, color, n)
o.add_dashes(m, x, y, 0, 0, dz, color, n)
o.add_dashes(m, x2, y, dx, 0, 0, color, n)
o.add_dashes(m, x2, y, 0, -dx, 0, color, n)
o.add_dashes(m, x2, y, 0, 0, dz, color, n)
o.add_dashes(m, x, y2, -dx, 0, 0, color, n)
o.add_dashes(m, x, y2, 0, dy, 0, color, n)
o.add_dashes(m, x, y2, 0, 0, dz, color, n)
o.add_dashes(m, x2, y2, dx, 0, 0, color, n)
o.add_dashes(m, x2, y2, 0, dy, 0, color, n)
o.add_dashes(m, x2, y2, 0, 0, dz, color, n)
end
function o.add_center(m, x, y, color)
local d = 5
mh.add_line_to_mesh(m, { { x - d, y }, { x +d, y } }, { color, color }, false)
mh.add_line_to_mesh(m, { { x, y - d }, { x , y+d } }, { color, color }, false)
local d2 = 10
local d3 = 25
mh.add_line_to_mesh(m, { { x - d2, y }, { x - d3, y } }, { color, color }, false)
mh.add_line_to_mesh(m, { { x + d2, y }, { x + d3, y } }, { color, color }, false)
mh.add_line_to_mesh(m, { { x , y - d2}, { x , y - d3} }, { color, color }, false)
mh.add_line_to_mesh(m, { { x , y+ d2 }, { x , y+ d3 } }, { color, color }, false)
end
function o.add_center_lines(m, x, y, dx, dy, dz, count)
local color = 0xffffff30
local z = 0
for n = 0,count do
local multiplier = 5
if n % 2 == 0 then
multiplier = multiplier * 3
end
local x2 = x + dx * multiplier
local y2 = y + dy * multiplier
local z2 = z + dz * multiplier
mh.add_line_to_mesh(m, { { x , y, z}, { x2, y2, z2} }, { color, color }, false)
x = x2 + dx * 5
y = y2 + dy * 5
z = z2 + dz * 5
end
end
return olocal o = {}
return olocal sh = require("/static/levels/levels_for_ui/sandbox/helpers.lua")
local weapon_types = {
pewpew.CannonType.SINGLE,
pewpew.CannonType.TIC_TOC,
pewpew.CannonType.DOUBLE,
pewpew.CannonType.TRIPLE,
pewpew.CannonType.FOUR_DIRECTIONS,
pewpew.CannonType.DOUBLE_SWIPE,
pewpew.CannonType.HEMISPHERE,
pewpew.CannonType.LASER,
pewpew.CannonType.SHOTGUN
local weapon_frequencies = {
pewpew.CannonFrequency.FREQ_1,
pewpew.CannonFrequency.FREQ_2,
pewpew.CannonFrequency.FREQ_3,
pewpew.CannonFrequency.FREQ_5,
pewpew.CannonFrequency.FREQ_6,
pewpew.CannonFrequency.FREQ_7_5,
pewpew.CannonFrequency.FREQ_10,
pewpew.CannonFrequency.FREQ_15,
pewpew.CannonFrequency.FREQ_30
local lasso_lengths = {
local speed_box_values = {
local env = pewpew._config["Environment"]
local env_size = ({ 1fx / 2fx, 3fx / 4fx, 1fx, 3fx / 2fx, 2fx })[pewpew._config["Environment size"] + 1]
local player_type = pewpew._config["Player type"]
local player_speed = pewpew._config["Player speed"]
local shield_count = ({ 0, 1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048 })[pewpew._config["Shield count"] + 1]
local weapon_type = weapon_types[pewpew._config["Weapon type"] + 1]
local weapon_frequency = weapon_frequencies[pewpew._config["Weapon frequency"] + 1]
local lasso_length = lasso_lengths[pewpew._config["Lasso length"] + 1]
local mace_count = pewpew._config["Mace count"]
local shield_box_frequency = pewpew._config["Shield box frequency"]
local speed_box_frequency = pewpew._config["Speed box frequency"]
local speed_box_speed_factor = speed_box_values[pewpew._config["Speed box value"] + 1] / 100fx
local weapon_box_frequency = pewpew._config["Weapon box frequency"]
local weapon_box_type = weapon_types[pewpew._config["Weapon box type"] + 1]
local weapon_box_shooting_frequency = weapon_frequencies[pewpew._config["Weapon box shooting frequency"] + 1]
if weapon_box_type == -1 then
weapon_box_frequency = 0
end
local mace_box_frequency = pewpew._config["Mace box frequency"]
local score_box_frequency = pewpew._config["Score box frequency"]
local freeze_bomb_frequency = pewpew._config["Freeze bombs"]
local repulsive_bomb_frequency = pewpew._config["Repulsive bombs"]
local atomize_bomb_frequency = pewpew._config["Atomize bombs"]
local small_atomize_bomb_frequency = pewpew._config["Small atomize bombs"]
local small_freeze_bomb_frequency = pewpew._config["Small freeze bombs"]
local asteroid_frequency = pewpew._config["Asteroids"]
local baf_frequency = pewpew._config["BAFs"]
local blue_baf_frequency = pewpew._config["Blue BAFs"]
local red_baf_frequency = pewpew._config["Red BAFs"]
local brownian_frequency = pewpew._config["Brownians"]
local crowder_frequency = pewpew._config["Crowders"]
local dodger_frequency = pewpew._config["Dodgers"]
local small_exploder_frequency = pewpew._config["Small Exploders"]
local medium_exploder_frequency = pewpew._config["Exploders"]
local large_exploder_frequency = pewpew._config["Large Exploders"]
local inertiac_frequency = pewpew._config["Inertiacs"]
local kamikaze_frequency = pewpew._config["Kamikaze"]
local pink_mothership_frequency = pewpew._config["Pink Motherships"]
local red_mothership_frequency = pewpew._config["Red Motherships"]
local orange_mothership_frequency = pewpew._config["Orange Motherships"]
local green_mothership_frequency = pewpew._config["Green Motherships"]
local cyan_mothership_frequency = pewpew._config["Cyan Motherships"]
local super_pink_mothership_frequency = pewpew._config["Super Pink Motherships"]
local super_red_mothership_frequency = pewpew._config["Super Red Motherships"]
local super_orange_mothership_frequency = pewpew._config["Super Orange Motherships"]
local super_green_mothership_frequency = pewpew._config["Super Green Motherships"]
local super_cyan_mothership_frequency = pewpew._config["Super Cyan Motherships"]
local rolling_cube_frequency = pewpew._config["Rolling Cubes"]
local rolling_sphere_frequency = pewpew._config["Rolling Spheres"]
local spiny_frequency = pewpew._config["Spinies"]
local splitter_frequency = pewpew._config["Splitters"]
local ufo_frequency = pewpew._config["UFOs"]
local wary_frequnecy = pewpew._config["Waries"]
local resurect = false
if pewpew._config["resurect"] == 1 then
resurect = true
end
local templates = {
"/static/levels/levels_for_ui/sandbox/templates/box/main.lua",
"/static/levels/levels_for_ui/sandbox/templates/disc/main.lua",
"/static/levels/levels_for_ui/sandbox/templates/donut/main.lua",
"/static/levels/levels_for_ui/sandbox/templates/lattice/main.lua",
"/static/levels/levels_for_ui/sandbox/templates/left_danger/main.lua",
"/static/levels/levels_for_ui/sandbox/templates/rim_danger/main.lua",
local setup_func = require(templates[env + 1])
local lambdas = setup_func(env_size)
local player_position_func = lambdas.player_spawn_function
local random_position_func = lambdas.random_spawn_function
local enemy_position_func = lambdas.enemy_position_func
local score_box_position_func = lambdas.score_box_position_func
local callback_list = lambdas.callbacks or {}
if enemy_position_func == nil then
enemy_position_func = random_position_func
end
if score_box_position_func == nil then
score_box_position_func = random_position_func
end
local random_angle = lambdas.random_angle
if random_angle == nil then
random_angle = function() return fmath.random_fixedpoint(0fx, fmath.tau()) end
end
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local new_goal_box = require("/static/levels/endless/eskiv/goal_box.lua")
function set_speed_and_trail_and_maces_on_ship(ship_id)
local factor = ({ 1 / 2fx, 2 / 3fx, 1fx, 3 / 2fx, 2fx, 3fx })[player_speed + 1]
pewpew.set_player_ship_speed(ship_id, factor, 0fx, -1)
if lasso_length ~= 0 then
pewpew.configure_player_ship_wall_trail(ship_id, {wall_length = lasso_length})
end
if mace_count > 0 then
local distances  = {110fx, 140fx, 170fx, 80fx, 50fx}
for i = 1, mace_count do
pewpew.entity_add_mace(ship_id, {distance=distances[i], angle = 0fx, type = pewpew.MaceType.DAMAGE_ENTITIES})
end
end
end
function create_player_ships(make_transparent)
local p_x, p_y = player_position_func()
local ship = player_helpers.new_player_ship(p_x, p_y, 0)
set_speed_and_trail_and_maces_on_ship(ship)
pewpew.configure_player(0, { camera_distance = 0, shield = shield_count })
if make_transparent == true then
pewpew.make_player_ship_transparent(ship, 30)
end
if player_type == 1 then
local symbiose_ship = player_helpers.new_player_ship(p_x, p_y + 10fx, 0)
pewpew.configure_player_ship(symbiose_ship, { swap_inputs = true })
pewpew.new_plasma_field(ship, symbiose_ship)
set_speed_and_trail_and_maces_on_ship(symbiose_ship)
if make_transparent == true then
pewpew.make_player_ship_transparent(symbiose_ship, 50)
end
else
if weapon_type ~= -1 then
pewpew.configure_player_ship_weapon(ship, { frequency = weapon_frequency, cannon = weapon_type })
end
end
end
create_player_ships(false)
local spawn_funcs_list = {}
function add_spawn_func(freq, lambda, spawn_multiplier, use_random_loc)
if freq == 0 then
return
end
local k_entities_per_min = ({ 1, 10, 20, 30 })
local entities_per_min = k_entities_per_min[freq]
local next_spawn_time = fmath.random_int(1, 10)
table.insert(spawn_funcs_list, function(t)
if t < next_spawn_time then
return
end
local new_entities_per_min = (entities_per_min + (t // 240)) * spawn_multiplier
local time_between_entities = 1800 // new_entities_per_min
next_spawn_time = t + time_between_entities
local x, y
if use_random_loc == true then
x, y = random_position_func()
else
x, y = enemy_position_func()
end
lambda(x, y)
end)
end
function add_spawn_funcs()
spawn_funcs_list = {}
local bonus_multiplier = 1
local bombs_multiplier = 1
local very_large_enemy_multiplier = 2
local large_enemy_multiplier = 4
local medium_enemy_multiplier = 10
local small_enemy_multiplier = 15
add_spawn_func(shield_box_frequency,
function(x, y) pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, { number_of_shields = 1 }) end, bonus_multiplier, true)
add_spawn_func(weapon_box_frequency,
function(x, y) pewpew.new_bonus(x, y, pewpew.BonusType.WEAPON,
{ cannon = weapon_box_type, frequency = weapon_box_shooting_frequency, weapon_duration = 200 }) end,
bonus_multiplier, true)
add_spawn_func(mace_box_frequency,
function(x, y) pewpew.new_bonus(x, y, pewpew.BonusType.MACE, { mace_rotation = 1fx / 10fx, mace_duration = 400 }) end,
bonus_multiplier, true)
add_spawn_func(speed_box_frequency,
function(x, y) pewpew.new_bonus(x, y, pewpew.BonusType.SPEED,
{ speed_factor = speed_box_speed_factor, speed_offset = 0fx, speed_duration = 200 }) end, bonus_multiplier, true)
add_spawn_func(score_box_frequency, function(x, y) new_goal_box(x, y) end, bonus_multiplier, true)
add_spawn_func(freeze_bomb_frequency, function(x, y) pewpew.new_bomb(x, y, pewpew.BombType.FREEZE) end, bombs_multiplier,
true)
add_spawn_func(repulsive_bomb_frequency, function(x, y) pewpew.new_bomb(x, y, pewpew.BombType.REPULSIVE) end,
bombs_multiplier, true)
add_spawn_func(atomize_bomb_frequency, function(x, y) pewpew.new_bomb(x, y, pewpew.BombType.ATOMIZE) end,
bombs_multiplier, true)
add_spawn_func(small_atomize_bomb_frequency, function(x, y) pewpew.new_bomb(x, y, pewpew.BombType.SMALL_ATOMIZE) end,
bombs_multiplier, true)
add_spawn_func(small_freeze_bomb_frequency, function(x, y) pewpew.new_bomb(x, y, pewpew.BombType.SMALL_FREEZE) end,
bombs_multiplier, true)
add_spawn_func(asteroid_frequency, function(x, y) pewpew.new_asteroid(x, y) end, large_enemy_multiplier)
add_spawn_func(baf_frequency,
function(x, y) pewpew.new_baf(x, y, random_angle(), fmath.random_fixedpoint(2fx, 12fx), -1) end, small_enemy_multiplier)
add_spawn_func(blue_baf_frequency,
function(x, y) pewpew.new_baf_blue(x, y, random_angle(), fmath.random_fixedpoint(2fx, 12fx), -1) end,
medium_enemy_multiplier)
add_spawn_func(red_baf_frequency,
function(x, y) pewpew.new_baf_red(x, y, random_angle(), fmath.random_fixedpoint(2fx, 12fx), -1) end,
large_enemy_multiplier)
add_spawn_func(brownian_frequency, function(x, y) pewpew.new_brownian(x, y) end, small_enemy_multiplier)
add_spawn_func(crowder_frequency, function(x, y) pewpew.new_crowder(x, y) end, small_enemy_multiplier)
add_spawn_func(dodger_frequency, function(x, y) pewpewinternal.new_dodger(x, y) end, medium_enemy_multiplier)
add_spawn_func(small_exploder_frequency, function(x, y) pewpewinternal.new_exploder(x, y, pewpew.ExploderType.SMALL) end, medium_enemy_multiplier)
add_spawn_func(medium_exploder_frequency, function(x, y) pewpewinternal.new_exploder(x, y, pewpew.ExploderType.MEDIUM) end, medium_enemy_multiplier)
add_spawn_func(large_exploder_frequency, function(x, y) pewpewinternal.new_exploder(x, y, pewpew.ExploderType.LARGE) end, medium_enemy_multiplier)
add_spawn_func(inertiac_frequency,
function(x, y) pewpew.new_inertiac(x, y, fmath.random_fixedpoint(1fx, 2fx), random_angle()) end, large_enemy_multiplier)
add_spawn_func(kamikaze_frequency, function(x, y) pewpew.new_kamikaze(x, y, random_angle()) end,
large_enemy_multiplier)
add_spawn_func(pink_mothership_frequency,
function(x, y) pewpew.new_mothership(x, y, pewpew.MothershipType.THREE_CORNERS, random_angle()) end,
large_enemy_multiplier)
add_spawn_func(red_mothership_frequency,
function(x, y) pewpew.new_mothership(x, y, pewpew.MothershipType.FOUR_CORNERS, random_angle()) end,
large_enemy_multiplier)
add_spawn_func(orange_mothership_frequency,
function(x, y) pewpew.new_mothership(x, y, pewpew.MothershipType.FIVE_CORNERS, random_angle()) end,
large_enemy_multiplier)
add_spawn_func(green_mothership_frequency,
function(x, y) pewpew.new_mothership(x, y, pewpew.MothershipType.SIX_CORNERS, random_angle()) end,
large_enemy_multiplier)
add_spawn_func(cyan_mothership_frequency,
function(x, y) pewpew.new_mothership(x, y, pewpew.MothershipType.SEVEN_CORNERS, random_angle()) end,
large_enemy_multiplier)
add_spawn_func(super_pink_mothership_frequency,
function(x, y) pewpew.new_super_mothership(x, y, pewpew.MothershipType.THREE_CORNERS, random_angle()) end,
very_large_enemy_multiplier)
add_spawn_func(super_red_mothership_frequency,
function(x, y) pewpew.new_super_mothership(x, y, pewpew.MothershipType.FOUR_CORNERS, random_angle()) end,
very_large_enemy_multiplier)
add_spawn_func(super_orange_mothership_frequency,
function(x, y) pewpew.new_super_mothership(x, y, pewpew.MothershipType.FIVE_CORNERS, random_angle()) end,
very_large_enemy_multiplier)
add_spawn_func(super_green_mothership_frequency,
function(x, y) pewpew.new_super_mothership(x, y, pewpew.MothershipType.SIX_CORNERS, random_angle()) end,
very_large_enemy_multiplier)
add_spawn_func(super_cyan_mothership_frequency,
function(x, y) pewpew.new_super_mothership(x, y, pewpew.MothershipType.SEVEN_CORNERS, random_angle()) end,
very_large_enemy_multiplier)
add_spawn_func(rolling_cube_frequency, function(x, y) pewpew.new_rolling_cube(x, y) end, medium_enemy_multiplier)
add_spawn_func(rolling_sphere_frequency,
function(x, y) pewpew.new_rolling_sphere(x, y, random_angle(), fmath.random_fixedpoint(1fx, 8fx)) end,
medium_enemy_multiplier)
add_spawn_func(spiny_frequency, function(x, y) pewpew.new_spiny(x, y, random_angle(), 1fx) end,
small_enemy_multiplier)
add_spawn_func(splitter_frequency, function(x, y) pewpewinternal.new_splitter(x, y) end, medium_enemy_multiplier)
add_spawn_func(ufo_frequency,
function(x, y) pewpew.ufo_set_enable_collisions_with_walls(pewpew.new_ufo(x, y, fmath.random_fixedpoint(6fx, 12fx)),
true) end, medium_enemy_multiplier)
add_spawn_func(wary_frequnecy, function(x, y) pewpew.new_wary(x, y) end, large_enemy_multiplier)
end
add_spawn_funcs()
local time = 0
local resurection_delay = 130
pewpew.add_update_callback(function()
time = time + 1
if time < 0 then
local p_x, p_y = player_position_func()
if time == -resurection_delay + 30 then
pewpew.configure_player(0, {camera_x_override = p_x, camera_y_override = p_y})
end
if time > -resurection_delay + 30 and time % 30 == 0 then
local msg_colors = {"#ff0000ff", "#ffff00ff", "#00ff00ff"}
local seconds_left = -time // 30
pewpew.new_floating_message(p_x, p_y, msg_colors[seconds_left] .. "Reinstantiating in " .. seconds_left, {scale = 0.3000fx, ticks_before_fade = 10, dz = 25fx, is_optional = false})
end
if time == -1 then
create_player_ships(true)
add_spawn_funcs()
end
return
end
if resurect == false then
player_helpers.stop_level_if_players_lost()
end
if player_helpers.all_players_have_lost() then
player_helpers.destroy_ships_if_player_lost()
if resurect == true then
pewpew.configure_player(0, { shield = 0, has_lost = false })
for i =1,20 do
local x, y = random_position_func()
pewpew.new_bomb_explosion(x, y, pewpew.ExplosionType.ATOMIZE, -1)
end
time = -resurection_delay
else
return
end
end
for i = 1, #spawn_funcs_list do
spawn_funcs_list[i](time)
end
for i = 1, #callback_list do
callback_list[i](time)
end
end)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local sh = require("/static/levels/levels_for_ui/sandbox/graphics_helpers.lua")
local m = mh.new_mesh()
local width = 1000
local height = 600
local w2 = width / 2
local h2 = height / 2
local color = 0xffffffff
local color2 = 0xffffff50
local color3 = 0xffffff10
mh.add_horizontal_rectangle(m, {0,0,0}, width, height, color)
sh.add_dashes_to_corner(m, -w2, -h2, width, height)
local d = 5
for x = -w2+100, w2-100, 100 do
for y = -h2+100, h2-100, 100 do
mh.add_line_to_mesh(m, { { x - d, y }, { x +d, y } }, { color2, color2 }, false)
mh.add_line_to_mesh(m, { { x, y - d }, { x , y+d } }, { color2, color2 }, false)
end
end
for x = -1000, 1000, 100 do
mh.add_line_to_mesh(m, { { x, -1000 }, { x, 1000 } }, { color3, color3 }, false)
end
for y = -1000, 1000, 100 do
mh.add_line_to_mesh(m, { { -1000, y }, { 1000, y } }, { color3, color3 }, false)
end
meshes = { m }local function setup(factor)
local width = 1000fx * factor
local height = 600fx * factor
pewpew.set_level_size(width, height)
local o = {}
local main_bg = pewpew.new_customizable_entity(width / 2, height / 2)
pewpew.customizable_entity_set_mesh(main_bg, "/static/levels/levels_for_ui/sandbox/templates/box/graphics.lua", 0)
pewpew.customizable_entity_set_mesh_scale(main_bg, factor, factor, 1fx)
local random_spawn_function = function()
return fmath.random_fixedpoint(5fx, width - 5fx), fmath.random_fixedpoint(5fx, height - 5fx)
end
local player_spawn_function = function()
return width / 2fx, height / 2fx
end
o.player_spawn_function = player_spawn_function
o.random_spawn_function = random_spawn_function
o.callbacks = { }
return o
end
return setup
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local sh = require("/static/levels/levels_for_ui/sandbox/graphics_helpers.lua")
local radius = 300
local m = mh.new_mesh()
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, radius, 100, 0xffffffff, 0)
sh.add_center_lines(m, -97.5-radius,0,1,0,0,52)
sh.add_center_lines(m, 0,-97.5-radius,0,1,0,52)
meshes = { m }
local function setup(factor)
local padding = 50fx
local radius = 300fx
local width = (2fx * radius * factor) + padding * 2fx
local height = (2fx * radius * factor) + padding * 2fx
local w2 = width / 2fx
local h2 = height / 2fx
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(w2, h2)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/sandbox/templates/disc/graphics.lua", 0)
pewpew.customizable_entity_set_mesh_scale(id, factor, factor, 1fx)
local collisions = require("/static/levels/helpers/collision_helpers.lua")
collisions.add_colision_polygon({ w2, h2 }, radius * factor, 80)
local random_spawn_function = function()
local a = fmath.random_fixedpoint(0fx, fmath.tau())
local r = fmath.random_fixedpoint(100fx, 290fx) * factor
local sin, cos = fmath.sincos(a)
return width / 2 + sin * r, height / 2 + cos * r
end
local player_spawn_function = function()
return w2, h2
end
local o = {}
o.player_spawn_function = player_spawn_function
o.random_spawn_function = random_spawn_function
return o
end
return setup
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local sh = require("/static/levels/levels_for_ui/sandbox/graphics_helpers.lua")
local radius = 300
local m = mh.new_mesh()
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, radius, 100, 0xffffffff, 0)
mh.add_regular_polygon_to_mesh(m, {0,0,0}, {0,0,1}, radius/3, 100, 0xffffffff, 0)
sh.add_center_lines(m, -97.5-radius,0,1,0,0,52)
sh.add_center_lines(m, 0,-97.5-radius,0,1,0,52)
meshes = { m }local function setup(factor)
local padding = 50fx
local radius = 300fx
local width = (2fx * radius * factor) + padding * 2fx
local height = (2fx * radius * factor) + padding * 2fx
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(width / 2fx, height / 2fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/sandbox/templates/donut/graphics.lua", 0)
pewpew.customizable_entity_set_mesh_scale(id, factor, factor, 1fx)
pewpew.customizable_entity_start_spawning(id, 70)
local collisions = require("/static/levels/helpers/collision_helpers.lua")
collisions.add_colision_polygon({width / 2fx, height / 2fx}, radius * factor, 80)
collisions.add_colision_polygon({width / 2fx, height / 2fx}, radius * factor / 3fx, 80)
local random_spawn_function = function()
local a = fmath.random_fixedpoint(0fx, fmath.tau())
local r = fmath.random_fixedpoint(200fx, 280fx) * factor
local sin,cos = fmath.sincos(a)
return width / 2 + sin * r, height / 2 + cos * r
end
local player_spawn_function = function()
return width / 2fx, height / 4fx
end
local o = {}
o.player_spawn_function = player_spawn_function
o.random_spawn_function = random_spawn_function
return o
end
return setuplocal width = 600
local height = 600
local sh = require("/static/levels/levels_for_ui/sandbox/graphics_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local m = mh.new_mesh()
local color = 0xffffffff
local color2 = 0xffffff50
mh.add_horizontal_rectangle(m, {width/2,height/2,0}, width, height, color)
for x = 100,500,100 do
for y = 100,500,100 do
mh.add_horizontal_regular_polygon_to_mesh(m, {x,y, 0}, 20, 30, color, 0)
sh.add_center(m, x, y, color2)
end
end
sh.add_dashes_to_corner(m, 0, 0, width, height)
meshes = {m}local function setup(factor)
local width = 600fx * factor
local height = 600fx * factor
pewpew.set_level_size(width, height)
local collisions = require("/static/levels/helpers/collision_helpers.lua")
for x = 100,500,100 do
for y = 100,500,100 do
collisions.add_colision_polygon({x * factor, y * factor}, 20fx * factor, 8, fmath.tau() / 8fx)
end
end
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/sandbox/templates/lattice/graphics.lua", 0)
pewpew.customizable_entity_set_mesh_scale(id, factor, factor, 1fx)
pewpew.customizable_entity_start_spawning(id, 70)
local random_spawn_function = function()
return fmath.random_fixedpoint(0fx, width), fmath.random_fixedpoint(0fx, height)
end
local player_spawn_function = function()
return 20fx, 20fx
end
local o = {}
o.player_spawn_function = player_spawn_function
o.random_spawn_function = random_spawn_function
return o
end
return setuplocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
local sh = require("/static/levels/levels_for_ui/sandbox/graphics_helpers.lua")
local m = mh.new_mesh()
local width = 700
local height = 500
local w2 = width / 2
local h2 = height / 2
local color = 0xffffffff
local color2 = 0xffffff50
local color3 = 0xffffff10
mh.add_horizontal_rectangle(m, {0,0,0}, width, height, color)
sh.add_dashes_to_corner(m, -w2, -h2, width, height)
sh.add_dashes(m, -240, -402.5, 0, 10, 0, color2, 77)
sh.add_center_lines(m, 0, -397.5, 0, 1, 0, 50)
sh.add_center_lines(m, -607.5, 0, 1, 0, 0, 80)
meshes = { m }local function setup(factor)
local width, height = 700fx * factor, 500fx * factor
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(width/2, height/2)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/sandbox/templates/left_danger/graphics.lua", 0)
pewpew.customizable_entity_set_mesh_xyz_scale(id, factor, factor, factor)
local danger_txt = pewpew.new_customizable_entity(width/2 - 295, height/2+4)
pewpew.customizable_entity_set_mesh_xyz_scale(danger_txt, 2fx, 2fx, 2fx)
pewpew.customizable_entity_set_string(danger_txt, "#ffffff90DANGER")
pewpew.customizable_entity_set_mesh_xyz(danger_txt, 0fx, 0fx, -1fx)
pewpew.customizable_entity_set_mesh_angle(danger_txt, fmath.tau() / 4fx,  0fx, 0fx, 1fx)
local o = {}
o.random_angle = function()
return 0fx
end
o.enemy_position_func = function()
return 10fx, fmath.random_fixedpoint(0fx, height)
end
o.player_spawn_function = function ()
return width / 2fx, height / 2fx
end
o.random_spawn_function = function()
return fmath.random_fixedpoint(20fx, width - 20fx), fmath.random_fixedpoint(20fx, height - 20fx)
end
return o
end
return setuplocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
local sh = require("/static/levels/levels_for_ui/sandbox/graphics_helpers.lua")
local m = mh.new_mesh()
local width = 700
local height = 500
local w2 = width / 2
local h2 = height / 2
local color = 0xffffffff
local color2 = 0xffffff50
local color3 = 0xffffff10
mh.add_horizontal_rectangle(m, {0,0,0}, width, height, color)
sh.add_dashes_to_corner(m, -w2, -h2, width, height)
sh.add_dashes(m, -240, -402.5, 0, 10, 0, color2, 77)
sh.add_center_lines(m, 0, -397.5, 0, 1, 0, 50)
sh.add_center_lines(m, -607.5, 0, 1, 0, 0, 80)
meshes = { m }local function setup(factor)
local width, height = 700fx * factor, 500fx * factor
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(width/2, height/2)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/sandbox/templates/left_danger/graphics.lua", 0)
pewpew.customizable_entity_set_mesh_xyz_scale(id, factor, factor, factor)
local danger_txt = pewpew.new_customizable_entity(width/2 - 295, height/2+4)
pewpew.customizable_entity_set_mesh_xyz_scale(danger_txt, 2fx, 2fx, 2fx)
pewpew.customizable_entity_set_string(danger_txt, "#ffffff90DANGER")
pewpew.customizable_entity_set_mesh_xyz(danger_txt, 0fx, 0fx, -1fx)
pewpew.customizable_entity_set_mesh_angle(danger_txt, fmath.tau() / 4fx,  0fx, 0fx, 1fx)
local o = {}
o.random_angle = function()
return 0fx
end
o.enemy_position_func = function()
return 10fx, fmath.random_fixedpoint(0fx, height)
end
o.player_spawn_function = function ()
return width / 2fx, height / 2fx
end
o.random_spawn_function = function()
return fmath.random_fixedpoint(20fx, width - 20fx), fmath.random_fixedpoint(20fx, height - 20fx)
end
return o
end
return setuplocal ch = require("/static/graphics/helpers/color_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {mh.new_mesh()}
local color = ch.make_color(255, 255, 255, 255)
mh.add_horizontal_rectangle(meshes[1], {500, 200, 0}, 1000, 400, color)
local w = 4
local color = ch.make_color(255, 255, 255, 40)
for x = 2, 19 do
for y = 1, 7 do
if (x + y) % 2 == 0 then
mh.add_line_to_mesh(meshes[1], {{x * 50 - w, y * 50, 0}, {x * 50 + w, y * 50, 0}}, {color, color}, false)
mh.add_line_to_mesh(meshes[1], {{x * 50, y * 50 - w, 0}, {x * 50, y * 50 + w, 0}}, {color, color}, false)
end
end
end
pewpew.set_level_size(1000fx, 400fx)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/ship_configuration/graphics.lua", 0)
local time = 0
pewpew.add_update_callback(
function()
time = time + 1
if time == 15 then
pewpew.configure_player(0, {camera_distance = 400fx, shield = 0, camera_rotation_x_axis = -0.2048fx})
local ship = pewpew.new_player_ship(300fx, 280fx, 0)
pewpew.configure_player_ship_weapon(ship, {frequency = pewpew.CannonFrequency.FREQ_7_5, cannon = pewpew.CannonType.SINGLE})
end
end)
local ch = require("/static/graphics/helpers/color_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {mh.new_mesh()}
local color = ch.make_color(255, 255, 255, 255)
mh.add_horizontal_rectangle(meshes[1], {200, 200, 0}, 400, 400, color)
local w = 4
local color = ch.make_color(255, 255, 255, 40)
for x = 0, 8 do
for y = 0, 8 do
if (x + y) % 2 == 0 then
mh.add_line_to_mesh(meshes[1], {{x * 50 - w, y * 50, 0}, {x * 50 + w, y * 50, 0}}, {color, color}, false)
mh.add_line_to_mesh(meshes[1], {{x * 50, y * 50 - w, 0}, {x * 50, y * 50 + w, 0}}, {color, color}, false)
end
end
end
local w = 400fx
local h = 400fx
pewpew.set_level_size(w, h)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/touchscreen_configuration/graphics.lua", 0)
local ship = pewpew.new_player_ship(w / 2fx, h / 2fx, 0)
pewpew.configure_player_ship_weapon(ship,
{ frequency = pewpew.CannonFrequency.FREQ_7_5, cannon = pewpew.CannonType.TRIPLE })
local time = 0
pewpew.add_update_callback(function()
time = time + 1
if not pewpew.entity_get_is_alive(ship) then
ship = pewpew.new_player_ship(w / 2fx, h / 2fx, 0)
pewpew.configure_player_ship_weapon(ship,
{ frequency = pewpew.CannonFrequency.FREQ_7_5, cannon = pewpew.CannonType.TRIPLE })
pewpew.configure_player(0, { shield = 0, has_lost = false })
end
if time % 300 == 0 then
pewpew.new_asteroid(fmath.random_fixedpoint(0fx, w), fmath.random_fixedpoint(0fx, h))
end
if time % 600 == 0 then
pewpew.new_inertiac(fmath.random_fixedpoint(0fx, w), fmath.random_fixedpoint(0fx, h), 1fx / 2fx, fmath.tau() / 2fx)
end
end)
local ch = require("/static/graphics/helpers/color_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
meshes = {mh.new_mesh(), mh.new_mesh()}
local color = ch.make_color(255, 255, 255, 255)
mh.add_horizontal_rectangle(meshes[1], {200, 200, 0}, 400, 400, color)
local w = 4
local color = ch.make_color(255, 255, 255, 40)
for x = 0, 8 do
for y = 0, 8 do
if (x + y) % 2 == 0 then
mh.add_line_to_mesh(meshes[1], {{x * 50 - w, y * 50, 0}, {x * 50 + w, y * 50, 0}}, {color, color})
mh.add_line_to_mesh(meshes[1], {{x * 50, y * 50 - w, 0}, {x * 50, y * 50 + w, 0}}, {color, color})
end
end
end
local color2 = 0x40ffffff
for i = 200-20, 200+20, 5 do
mh.add_line_to_mesh(meshes[2], {{i, 200-20, -50}, {i, 200-20, 50}}, {color2, color2})
mh.add_line_to_mesh(meshes[2], {{i, 200+20, -50}, {i, 200+20, 50}}, {color2, color2})
mh.add_line_to_mesh(meshes[2], {{200-20, i, -50}, {200-20, i, 50}}, {color2, color2})
mh.add_line_to_mesh(meshes[2], {{200+20, i, -50}, {200+20, i, 50}}, {color2, color2})
end
local boxes = require("/static/levels/helpers/boxes/box_template.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
function clamp(v, min, max)
if v < min then
return min
elseif v > max then
return max
end
return v
end
local w = 400fx
local h = 400fx
local margin = 50fx
pewpew.set_level_size(w, h)
local id = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(id, "/static/levels/levels_for_ui/tutorial/graphics.lua", 0)
ship = pewpew.new_player_ship(w / 2fx, h / 2fx, 0)
local camera_distance = -15fx
pewpew.configure_player(0, { camera_distance = camera_distance, shield = 0 })
local time = 0
local mode_shoot = false
local mode_bomb = false
local rolling_sphere_phase = false
local mode_shoot_time = 0
local tutorial_finished = false
local completed_time = 0
local message_id
local bomb_id
function random_x()
return fmath.random_fixedpoint(10fx, w - 10fx)
end
function random_y()
return fmath.random_fixedpoint(10fx, h - 10fx)
end
function spawn_away_from_player(position_lambda)
local best_length = -1fx
local best_x = 0fx
local best_y = 0fx
for j = 1, 3 do
local current_x, current_y = position_lambda()
local current_length = 9999fx
local x, y = pewpew.entity_get_position(ship)
local dx = current_x - x
local dy = current_y - y
if dx < 0fx then
dx = -dx
end
if dy < 0fx then
dy = -dy
end
local manhattan_length = dx + dy
if manhattan_length < current_length then
current_length = manhattan_length
end
if current_length > best_length then
if current_length > 150fx then
return current_x, current_y
end
best_x = current_x
best_y = current_y
best_length = current_length
end
end
return best_x, best_y
end
function random_spawn()
return spawn_away_from_player(
function()
return random_x(), random_y()
end)
end
function new_bubble(entity, text, duration)
local px, py = pewpew.entity_get_position(entity)
speech_bubble = pewpewinternal.new_speech_bubble(px, py, text)
pewpew.entity_set_update_callback(speech_bubble,
function(e)
local is_alive = pewpew.entity_get_is_alive(entity)
if is_alive then
px, py = pewpew.entity_get_position(entity)
pewpew.entity_set_position(speech_bubble, px, py)
end
duration = duration - 1
if duration <= 0 or not is_alive then
pewpew.entity_destroy(e)
end
end)
return speech_bubble
end
pewpew.configure_player(0, { shoot_joystick_color = 0, move_joystick_color = 0 })
function baf_portion()
mode_shoot = true
mode_shoot_time = 0
local cage = pewpew.new_customizable_entity(0fx, 0fx)
pewpew.customizable_entity_set_mesh(cage, "/static/levels/levels_for_ui/tutorial/graphics.lua", 1)
pewpew.configure_player_ship_weapon(ship, { frequency = 4, cannon = pewpew.CannonType.DOUBLE })
local up_angle = fmath.tau() * fmath.from_fraction(1, 4)
local down_angle = fmath.tau() * fmath.from_fraction(3, 4)
local left_angle = fmath.tau() * fmath.from_fraction(1, 2)
for i = margin, w - margin, 100fx do
pewpew.new_baf(i, h - margin, 0fx, 10fx, -1)
pewpew.new_baf(i, margin, left_angle, 10fx, -1)
pewpew.new_baf(margin, i, down_angle, 10fx, -1)
pewpew.new_baf(w - margin, i, up_angle, 10fx, -1)
end
end
local n = 6
local rolling_spheres = {}
function rolling_sphere_portion()
rolling_sphere_phase = true
new_bubble(ship, "!!!", 90)
for i = 1, n do
local angle = angle_helpers.angle_from_ratio_of_tau(i, n) + 100fx
local y, x = fmath.sincos(angle)
x = x * 150
y = y * 150
table.insert(rolling_spheres, pewpew.new_rolling_sphere(w / 2fx + x, h / 2fx + y, angle, 4fx))
end
local bx, by = random_spawn()
bomb_id = pewpew.new_bomb(bx, by, pewpew.BombType.ATOMIZE)
pewpew.add_arrow_to_player_ship(ship, bomb_id, 0xffff00ff)
mode_bomb = true
end
function level_tick()
time = time + 1
if not pewpew.entity_get_is_alive(ship) and rolling_sphere_phase then
rolling_sphere_phase = false
for i = 1, #rolling_spheres do
pewpew.entity_destroy(rolling_spheres[i])
end
rolling_spheres = {}
if bomb_id ~= nil and pewpew.entity_get_is_alive(bomb_id) then
pewpew.entity_destroy(bomb_id)
mode_bomb = false
end
ship = pewpew.new_player_ship(w / 2fx, h / 2fx, 0)
pewpew.configure_player(0, { has_lost = false, shield = 0 })
rolling_sphere_portion()
end
if time > 40 and time < 105 then
if time % 10 < 5 then
pewpew.configure_player(0, { move_joystick_color = 0xff000080 })
else
pewpew.configure_player(0, { move_joystick_color = 0 })
end
end
if time > 100 and time < 130 then
camera_distance = camera_distance + 1fx
pewpew.configure_player(0, { camera_distance = camera_distance })
end
if time == 120 then
local positions = { { margin, margin }, { w - margin, margin }, { margin, h - margin }, { w - margin, h - margin } }
box_caught = 0
for i = 1, 4 do
local x = positions[i][1]
local y = positions[i][2]
local box = boxes.new(x, y, { "/static/graphics/boxes.lua", 0 },
{ "/static/levels/endless/eskiv/goal_inner_graphic.lua", 0 },
function()
box_caught = box_caught + 1
pewpew.play_sound("/static/sounds/bonus_goal_pickup.lua", 0, x, y)
if box_caught == 4 then
local final_box = boxes.new(w / 2fx, h / 2fx, { "/static/graphics/boxes.lua", 0 },
{ "/static/levels/endless/eskiv/goal_inner_graphic.lua", 0 },
function()
rolling_sphere_portion()
end)
pewpew.add_arrow_to_player_ship(ship, final_box, 0x00ff00ff)
end
end
pewpew.add_arrow_to_player_ship(ship, box, 0x00ff00ff)
end
end
if mode_bomb == true and pewpew.get_entity_count(pewpew.EntityType.ROLLING_SPHERE) == 0 then
mode_bomb = false
baf_portion()
end
if mode_shoot == true or tutorial_finished == true then
mode_shoot_time = mode_shoot_time + 1
if mode_shoot_time > 10 and mode_shoot_time < 75 then
if mode_shoot_time % 10 < 5 then
pewpew.configure_player(0, { shoot_joystick_color = 0xff000080 })
else
pewpew.configure_player(0, { shoot_joystick_color = 0 })
end
end
local x, y = pewpew.entity_get_position(ship)
x = clamp(x, (w / 2fx) - 20fx, (w / 2fx) + 20fx)
y = clamp(y, (h / 2fx) - 20fx, (h / 2fx) + 20fx)
pewpew.entity_set_position(ship, x, y)
local index = 1
if pewpew.get_entity_count(pewpew.EntityType.BAF) == 0 then
if tutorial_finished == false then
if time < 540 then
local frame_count_entity_id = pewpew.new_customizable_entity(w / 2fx, h / 4fx - 30fx)
pewpew.customizable_entity_set_string(frame_count_entity_id, "Ticks:" .. time)
pewpew.customizable_entity_set_mesh_scale(frame_count_entity_id, 0.3000fx)
end
end
mode_shoot = false
tutorial_finished = true
message_id = pewpew.new_customizable_entity(w / 2fx, h / 4fx)
pewpew.customizable_entity_set_string(message_id, "Tutorial: #00000000Completed.")
end
end
if tutorial_finished == true then
completed_time = completed_time + 1
if completed_time == 30 then
pewpew.customizable_entity_set_string(message_id, "Tutorial: #00ff00ffCompleted.")
end
if completed_time > 25 then
camera_distance = camera_distance + 5fx
pewpew.configure_player(0, { camera_distance = camera_distance })
end
if completed_time > 150 then
pewpew.stop_game()
end
end
end
pewpew.add_update_callback(level_tick)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
function make_mesh(w,h,w2,h2,star_count)
local m = mh.new_mesh()
mh.add_horizontal_rectangle(m, {0, 0, 0}, w, h, 0xffffffff)
local vertexes = {}
local colors = {}
for mesh_index = 1,2 do
for i = 0, star_count do
local x = math.random(-w2, w2)
local y = math.random(-h2, h2)
local z = math.random(-400, -30)
table.insert(vertexes, {x, y, z})
table.insert(vertexes, {x + 2, y, z})
table.insert(colors, 0xffffff80)
table.insert(colors, 0xffffff80)
end
mh.add_segments_to_mesh(m, vertexes, colors)
end
return m
end
meshes = {make_mesh(600,400,1000,1000,200), make_mesh(700,600,1200,1200,400)}
local h = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local conf = h.new_config(600fx, 400fx, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
local stage0 = function(time)
if time == 35 then
h.show_message("Shoot the small Asteroid", conf)
end
if time == 20 then
pewpew.new_asteroid_with_size(550fx, 200fx, pewpew.AsteroidSize.SMALL)
end
if time > 20 then
if h.enemies_are_dead() then
return true
end
end
end
local stage1 = function(time)
if time == 20 then
h.show_message("Shoot the medium Asteroid", conf)
end
if time == 40 then
pewpew.new_asteroid_with_size(550fx, 200fx, pewpew.AsteroidSize.MEDIUM)
end
if time > 40 and h.enemies_are_dead() then
return true
end
end
local stage2 = function(time)
if time == 20 then
h.show_message("Shoot the large Asteroid", conf)
end
if time == 40 then
pewpew.new_asteroid_with_size(550fx, 200fx, pewpew.AsteroidSize.LARGE)
end
if time > 40 and h.enemies_are_dead() then
return true
end
end
local stage3 = function(time)
if time == 20 then
h.show_message("Shoot the very large Asteroid", conf)
end
if time == 40 then
pewpew.new_asteroid_with_size(550fx, 200fx, pewpew.AsteroidSize.VERY_LARGE)
end
if time > 40 and h.enemies_are_dead() then
return true
end
end
local stage4 = function(time)
if time == 30 then
h.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
h.setup_level(conf, {stage0, stage1, stage2, stage3, stage4}, "/static/levels/levels_for_ui/tutorials/asteroids/graphics.lua", 0)
local h = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local conf = h.new_config(600fx, 400fx, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
local stage0 = function(time)
if time == 35 then
h.show_message("Shoot the Cube", conf)
end
if time == 20 then
pewpew.new_rolling_cube(550fx, 200fx)
end
if time > 30 and h.enemies_are_dead() then
return true
end
end
local stage1 = function(time)
if time == 20 then
h.show_message("Shoot UFO", conf)
end
if time == 40 then
local ufo = pewpew.new_ufo(550fx, 200fx, -1fx)
pewpew.ufo_set_enable_collisions_with_walls(ufo, true)
end
if time > 40 and h.enemies_are_dead() then
return true
end
end
local stage2 = function(time)
if time == 20 then
h.show_message("Shoot the Mothership ", conf)
end
if time == 40 then
pewpew.new_mothership(550fx, 200fx, pewpew.MothershipType.SIX_CORNERS, 1fx)
end
if time > 40 and h.enemies_are_dead() then
return true
end
end
local stage3 = function(time)
if time == 20 then
h.show_message("Take Bonus", conf)
end
if time == 40 then
local w_conf = {cannon = pewpew.CannonType.TRIPLE, frequency = pewpew.CannonFrequency.FREQ_15, weapon_duration=30*60*60, box_duration=30*60*60}
pewpew.new_bonus(50fx, 350fx, pewpew.BonusType.WEAPON, w_conf)
end
if time > 40 and pewpew.get_entity_count(pewpew.EntityType.BONUS) == 0 then
return true
end
end
local stage4 = function(time)
if time == 35 then
h.show_message("Shoot the Cubes", conf)
end
if time == 20 then
for y=100fx,300fx,50fx do
pewpew.new_rolling_cube(550fx, y)
end
end
if time > 20 and h.enemies_are_dead() then
return true
end
end
local stage5 = function(time)
if time == 20 then
h.show_message("Shoot the UFOs", conf)
end
if time == 40 then
for y=100fx,300fx,50fx do
local ufo = pewpew.new_ufo(550fx, y, 1fx)
pewpew.ufo_set_enable_collisions_with_walls(ufo, true)
end
end
if time > 40 and h.enemies_are_dead() then
return true
end
end
local stage6 = function(time)
if time == 20 then
h.show_message("Shoot the Motherships", conf)
end
if time == 40 then
for y=100fx,300fx,100fx do
pewpew.new_mothership(550fx, y, pewpew.MothershipType.SIX_CORNERS, 1fx)
end
end
if time > 40 and h.enemies_are_dead() then
return true
end
end
local stage7 = function(time)
if time == 30 then
h.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
h.setup_level(conf, {stage0, stage1, stage2, stage3, stage4, stage5, stage6, stage7}, "/static/levels/levels_for_ui/tutorials/asteroids/graphics.lua", 0)
local helper = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local w = 700fx
local h = 600fx
local conf = helper.new_config(w, h, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.DOUBLE})
function new_asteroids(size)
pewpew.new_asteroid_with_size(50fx, 50fx, size)
pewpew.new_asteroid_with_size(w-50fx, h-50fx, size)
pewpew.new_asteroid_with_size(50fx, h-50fx, size)
pewpew.new_asteroid_with_size(w-50fx, 50fx, size)
end
function new_rolling_cubes()
for y=200fx,400fx,50fx do
pewpew.new_rolling_cube(650fx, y)
end
end
function new_motherships()
pewpew.new_mothership(50fx, 50fx, pewpew.MothershipType.SIX_CORNERS, 1fx)
pewpew.new_mothership(w-50fx, h-50fx, pewpew.MothershipType.SIX_CORNERS, 2fx)
end
local stage0 = function(time)
if time == 35 then
helper.show_message("Shoot everything", conf)
end
if time == 20 then
new_asteroids(pewpew.AsteroidSize.MEDIUM)
end
if time > 20 then
if helper.enemies_are_dead() then
return true
end
end
end
local stage1 = function(time)
if time == 20 then
helper.show_message("Shoot everything", conf)
end
if time == 30 then
new_asteroids(pewpew.AsteroidSize.MEDIUM)
end
if time == 40 then
new_motherships()
end
if time > 40 then
if helper.enemies_are_dead() then
return true
end
end
end
local stage2 = function(time)
if time == 20 then
helper.show_message("Shoot everything", conf)
end
if time == 30 then
new_asteroids(pewpew.AsteroidSize.LARGE)
end
if time == 40 then
new_rolling_cubes()
end
if time > 40 then
if helper.enemies_are_dead() then
return true
end
end
end
local stage3 = function(time)
if time == 20 then
helper.show_message("Shoot everything", conf)
end
if time == 30 then
new_asteroids(pewpew.AsteroidSize.LARGE)
end
if time == 50 then
new_motherships()
end
if time == 80 then
new_rolling_cubes()
end
if time > 90 then
if helper.enemies_are_dead() then
return true
end
end
end
local stage4 = function(time)
if time == 30 then
helper.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
helper.setup_level(conf, {stage0, stage1, stage2, stage3, stage4}, "/static/levels/levels_for_ui/tutorials/asteroids/graphics.lua", 1)
local box = {}
box.new = function(x, y, callback)
local e = pewpew.new_customizable_entity(x,y)
pewpew.customizable_entity_set_mesh(
e, "/static/levels/levels_for_ui/tutorials/eskiv/graphics.lua", 2)
pewpew.customizable_entity_configure_music_response(e, {scale_x_start = 1fx, scale_x_end = 3fx, scale_y_start = 1fx, scale_y_end = 2fx})
pewpew.customizable_entity_start_spawning(e, 0)
pewpew.entity_set_radius(e, 30fx)
local ships = pewpewinternal.get_player_ships()
for i = 1,#ships do
pewpew.add_arrow_to_player_ship(ships[i], e, 0x80ff00ff)
end
local o = {}
o.callback = callback
o.frame = 0
o.time = 0
o.enabled = true
pewpew.customizable_entity_set_player_collision_callback(e, function()
if o.enabled == false then
return
end
o.enabled = false
pewpew.play_sound("/static/sounds/hexagon_gate.lua", 0, x, y)
pewpew.create_explosion(x, y, 0x50ff40ff, 1fx, 80)
pewpew.entity_set_update_callback(e,nil)
pewpew.customizable_entity_start_exploding(e, 10)
o.callback()
end)
return o
end
return box
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local s = 25
c = 0x10ff10aa
local w = 15
local cube_mesh = {
vertexes = {{-w,-w,-w}, {w,-w,-w}, {-w,w,-w}, {w,w,-w}, {-w,-w,w}, {w,-w,w}, {-w,w,w}, {w,w,w}},
segments = {{0,1,3,2,0},   {4,5,7,6,4},    {0,4}, {1,5},{2,6},{3,7}},
colors = {c,c,c,c,c,c,c,c}
function add_cube(m, x,y,z)
local clone = mh.clone_mesh(cube_mesh)
local v = clone.vertexes
for i=1,#v do
v[i][1] = v[i][1] + x
v[i][2] = v[i][2] + y
v[i][3] = v[i][3] + z
end
mh.append_mesh(m, clone)
end
function xy(x,y)
return x * 100 + y
end
function get(h,x,y)
local v = h[xy(x,y)]
if v == nil then
return 0,0
end
return v,1
end
function set(h,x,y,v)
h[xy(x,y)] = v
end
function make_mesh(w,h,w2,h2,star_count)
local m = mh.new_mesh()
mh.add_horizontal_rectangle(m, {0, 0, 0}, w, h, 0xffffffff)
local vertexes = {}
local colors = {}
for mesh_index = 1,2 do
for i = 0, star_count do
local x = math.random(-w2, w2)
local y = math.random(-h2, h2)
local z = math.random(-400, -30)
table.insert(vertexes, {x, y, z})
table.insert(vertexes, {x + 2, y, z})
table.insert(colors, 0xffffff80)
table.insert(colors, 0xffffff80)
end
mh.add_segments_to_mesh(m, vertexes, colors)
end
local h = {}
local h2 = {}
for d = 0,10 do
pewpew.print("d = " .. d)
local xoffset = 8
local yoffset = 6
local coords = {}
for x=-d-xoffset,d+xoffset do
table.insert(coords, {x,yoffset + d})
table.insert(coords, {x,-yoffset - d})
end
for y=-d-yoffset,d+yoffset do
table.insert(coords, {xoffset + d, y})
table.insert(coords, {-xoffset - d, y})
end
for i =1,#coords do
local c = coords[i]
local x = c[1]
local y = c[2]
if x > -xoffset and x < xoffset and y > -yoffset and y < yoffset then
goto continue
end
local mean = 0
local total_count = 0
for dx=-1,1 do
for dy=-1,1 do
local v,count = get(h,x+dx,y+dy)
mean = mean + v
total_count = total_count + count
end
end
pewpew.print(total_count)
if total_count > 0 then
mean = mean / total_count
end
local z = mean
if math.random() > 0.45 then
z = z + 60
end
set(h2,x,y,z)
add_cube(m, x*40,y*40,z)
end
h = h2
h2 = {}
::continue::
end
return m
end
function make_cube_mesh()
local m = mh.new_mesh()
add_cube(m, 0,0,0)
return m
end
meshes = {make_mesh(600,400,1000,1000,200), make_mesh(700,600,1200,1200,400), make_cube_mesh()}
local helper = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local box = require("/static/levels/levels_for_ui/tutorials/eskiv/box.lua")
local w = 600fx
local h = 400fx
local conf = helper.new_config(600fx, 400fx, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
local create_box = function(callback)
local x = fmath.random_fixedpoint(30fx, w - 30fx)
local y = fmath.random_fixedpoint(30fx, h - 30fx)
box.new(x,y,callback)
end
local state = {}
local stage0 = function(time)
if time <= 20 then
state.create_box = false
state.box_created = 0
end
if time == 35 then
helper.show_message("Grab the boxes", conf)
state.create_box = true
end
if state.create_box == true then
if  state.box_created > 4 then
return true
end
state.create_box = false
state.box_created = state.box_created + 1
create_box(function() state.create_box = true end)
end
end
local stage1 = function(time)
if time <= 20 then
state.create_box = false
state.box_created = 0
end
if time == 35 then
helper.show_message("Do not touch the spheres", conf)
pewpew.new_rolling_sphere(w/2, h * 9 / 10fx, fmath.tau() / 4fx, 5fx)
pewpew.new_rolling_sphere(w/2, h * 8 / 10fx, fmath.tau() / 4fx, 5fx)
pewpew.new_rolling_sphere(w/2, h * 7 / 10fx, fmath.tau() / 4fx, 5fx)
state.create_box = true
end
if state.create_box == true then
if  state.box_created > 4 then
state.create_box = false
state.box_created = 0
return true
end
state.create_box = false
state.box_created = state.box_created + 1
create_box(function() state.create_box = true end)
end
end
local stage2 = function(time)
if time <= 20 then
state.create_box = false
state.box_created = 0
end
if time == 35 then
helper.show_message("Do not touch the spheres", conf)
for x = 150fx, 450fx, 300fx do
pewpew.new_rolling_sphere(x, h * 9 / 10fx, fmath.tau() / 4fx, 5fx)
pewpew.new_rolling_sphere(x, h * 8 / 10fx, fmath.tau() / 4fx, 5fx)
pewpew.new_rolling_sphere(x, h * 7 / 10fx, fmath.tau() / 4fx, 5fx)
end
state.create_box = true
end
if state.create_box == true then
if  state.box_created > 4 then
return true
end
state.create_box = false
state.box_created = state.box_created + 1
create_box(function() state.create_box = true end)
end
end
local stage3 = function(time)
if time == 30 then
helper.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
helper.setup_level(conf, {stage0, stage1, stage2, stage3}, "/static/levels/levels_for_ui/tutorials/eskiv/graphics.lua", 0)
local helper = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local box = require("/static/levels/levels_for_ui/tutorials/eskiv/box.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local w = 600fx
local h = 400fx
local conf = helper.new_config(600fx, 400fx, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
function random_pos()
local x = fmath.random_fixedpoint(30fx, w - 30fx)
local y = fmath.random_fixedpoint(30fx, h - 30fx)
return x,y
end
local create_box = function(callback)
local x,y = random_pos()
box.new(x,y,callback)
end
local new_rolling_sphere = function()
local x,y = random_pos()
pewpew.new_rolling_sphere(x, y, angle_helpers.random_angle(), 4fx)
end
local new_bomb = function()
local x,y = random_pos()
pewpew.new_bomb(x, y, pewpew.BombType.FREEZE)
end
local new_mothership = function()
local x,y = random_pos()
pewpew.new_mothership(x, y, pewpew.MothershipType.THREE_CORNERS, angle_helpers.random_angle())
end
local state = {}
local stage0 = function(time)
if time == 35 then
helper.show_message("Grab the bombs", conf)
state.bomb_count = 0
end
if time > 35 then
if pewpew.get_entity_count(pewpew.EntityType.BOMB) == 0 then
if state.bomb_count > 2 then
helper.destroy_all_entities_except_ship_and_tagged()
return true
end
for i=0,2 do
new_rolling_sphere()
end
new_bomb()
state.bomb_count = state.bomb_count + 1
end
end
end
local stage1 = function(time)
if time <= 20 then
state.motherships_created = 0
end
if time == 35 then
helper.show_message("Shoot the motherships", conf)
end
if time > 45 and pewpew.get_entity_count(pewpew.EntityType.MOTHERSHIP) == 0 then
if state.motherships_created > 2 then
return true
end
new_mothership()
state.motherships_created = state.motherships_created + 1
end
end
local stage2 = function(time)
if time == 35 then
helper.show_message("Grab the bombs again", conf)
state.bomb_count = 0
end
if time > 35 then
if pewpew.get_entity_count(pewpew.EntityType.BOMB) == 0 then
if state.bomb_count > 2 then
return true
end
new_mothership()
new_mothership()
new_bomb()
state.bomb_count = state.bomb_count + 1
end
end
end
local stage3 = function(time)
if time == 30 then
helper.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
helper.setup_level(conf, {stage0, stage1, stage2, stage3}, "/static/levels/levels_for_ui/tutorials/eskiv/graphics.lua", 0)
local helper = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local box = require("/static/levels/levels_for_ui/tutorials/eskiv/box.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local w = 600fx
local h = 400fx
local conf = helper.new_config(600fx, 400fx, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
function random_pos()
local x = fmath.random_fixedpoint(30fx, w - 30fx)
local y = fmath.random_fixedpoint(30fx, h - 30fx)
return x,y
end
local new_rolling_sphere = function()
local x,y = random_pos()
pewpew.new_rolling_sphere(x, y, angle_helpers.random_angle(), 4fx)
end
local new_mothership = function()
local x,y = random_pos()
pewpew.new_mothership(x, y, pewpew.MothershipType.THREE_CORNERS, angle_helpers.random_angle())
end
local new_bomb = function()
local x,y = random_pos()
pewpew.new_bomb(x, y, pewpew.BombType.FREEZE)
end
local create_box = function(callback)
local x,y = random_pos()
box.new(x,y,callback)
end
local state = {}
local stage0 = function(time)
if time <= 20 then
state.create_box = false
state.box_created = 0
end
if time == 35 then
helper.show_message("Grab 10 boxes", conf)
state.create_box = true
end
if state.create_box == true then
if  state.box_created >= 10 then
helper.destroy_all_entities_except_ship_and_tagged()
return true
end
state.create_box = false
state.box_created = state.box_created + 1
if state.box_created == 3 then
new_mothership()
end
if state.box_created == 6 then
new_bomb()
end
create_box(function() state.create_box = true new_rolling_sphere() end)
end
end
local stage3 = function(time)
if time == 30 then
helper.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
helper.setup_level(conf, {stage0, stage3}, "/static/levels/levels_for_ui/tutorials/eskiv/graphics.lua", 0)
local h = {}
function h.new_config(width, height, weapon_config)
local c = {}
c.width = width
c.height = height
c.weapon_config = weapon_config
return c
end
function h.show_message(str, c)
if c.message_postfix ~=nil then
str = str .. c.message_postfix
end
pewpew.new_floating_message(c.width / 2fx, c.height / 2fx, str, {scale = 1fx, ticks_before_fade = 60, dz = 2fx, is_optional = false})
end
function get_message_postfix(stage, stages)
if stage < #stages then
if #stages <= 2 then
return ""
end
return " (" .. stage .. "/" .. (#stages - 1) .. ")"
else
return nil
end
end
function h.setup_level(config, stages, background_mesh_path, background_mesh_frame)
local player_helpers = require("/static/levels/helpers/player_helpers.lua")
local width = config.width
local height = config.height
pewpew.set_level_size(width, height)
local id = pewpew.new_customizable_entity(width/2fx, height/2fx)
pewpew.customizable_entity_set_mesh(id,background_mesh_path,background_mesh_frame)
pewpew.customizable_entity_set_tag(id,1)
local time = 0
local stage = 1
local ship_x = width/2fx
local ship_y = height/4fx
local ship
local override_camera = true
config.message_postfix = get_message_postfix(stage, stages)
function create_ship()
local weapon_config = config.weapon_config
local player_config = {camera_distance = -260, shield = 0}
ship = player_helpers.new_player_ship(ship_x, ship_y, 0)
pewpew.configure_player_ship_weapon(ship, weapon_config)
pewpew.configure_player(0, player_config)
end
pewpew.add_update_callback(
function()
time = time + 1
if time == 1 then
create_ship()
end
local conf = pewpew.get_player_configuration(0)
if conf.has_lost == true then
config.finished = false
time = 0
override_camera = true
ship_x = width / 2fx
ship_y = height / 4fx
pewpew.configure_player(0, {has_lost = false})
h.destroy_all_entities_except_ship_and_tagged()
else
ship_x, ship_y = pewpew.entity_get_position(ship)
end
if time < 19 and override_camera then
pewpew.configure_player(0, {camera_x_override = ship_x, camera_y_override = ship_y})
end
if time == 18 and override_camera then
override_camera = false
end
if override_camera then
return
end
if stages[stage](time) == true then
stage = stage + 1
config.finished = false
config.message_postfix = get_message_postfix(stage, stages)
time = 2
end
end)
end
function h.enemies_are_dead()
local count = pewpew.get_entity_count(pewpew.EntityType.ASTEROID) +
pewpew.get_entity_count(pewpew.EntityType.ROLLING_CUBE) +
pewpew.get_entity_count(pewpew.EntityType.MOTHERSHIP) +
pewpew.get_entity_count(pewpew.EntityType.UFO) +
pewpew.get_entity_count(pewpew.EntityType.MOTHERSHIP_BULLET) +
pewpew.get_entity_count(pewpew.EntityType.UFO_BULLET) +
pewpew.get_entity_count(pewpew.EntityType.WARY) +
pewpew.get_entity_count(pewpew.EntityType.WARY_MISSILE) +
pewpew.get_entity_count(pewpew.EntityType.INERTIAC) +
pewpew.get_entity_count(pewpew.EntityType.BAF)
return count == 0
end
function h.destroy_all_entities_except_ship_and_tagged()
pewpew.print("destroy_all_entities_except_ship_and_tagged!")
local entities = pewpew.get_all_entities()
for i=1,#entities do
local e = entities[i]
local type = pewpew.get_entity_type(e)
if type == pewpew.EntityType.CUSTOMIZABLE_ENTITY then
if pewpew.customizable_entity_get_tag(e) == 0 then
pewpew.entity_destroy(e)
end
elseif type ~= pewpew.EntityType.SHIP then
pewpew.entity_destroy(e)
end
end
end
return hlocal gate = {}
gate.new = function(x, y, callback)
local e = pewpew.new_customizable_entity(x,y)
pewpew.customizable_entity_set_mesh(
e, "/static/levels/endless/hexagon/next_round_gate_graphics.lua", 0)
pewpew.customizable_entity_configure_music_response(e, {scale_x_start = 1fx, scale_x_end = 3fx, scale_y_start = 1fx, scale_y_end = 2fx})
pewpew.customizable_entity_start_spawning(e, 0)
pewpew.entity_set_radius(e, 30fx)
local ships = pewpewinternal.get_player_ships()
for i = 1,#ships do
pewpew.add_arrow_to_player_ship(ships[i], e, 0x80ff00ff)
end
local o = {}
o.callback = callback
o.frame = 0
o.time = 0
o.enabled = true
pewpew.customizable_entity_set_player_collision_callback(e, function()
if o.enabled == false then
return
end
o.enabled = false
pewpew.play_sound("/static/sounds/hexagon_gate.lua", 0, x, y)
pewpew.create_explosion(x, y, 0x50ff40ff, 1fx, 80)
pewpew.entity_set_update_callback(e,nil)
pewpew.customizable_entity_start_exploding(e, 10)
o.callback()
end)
pewpew.entity_set_update_callback(e, function()
pewpew.customizable_entity_set_flipping_meshes(
e, "/static/levels/endless/hexagon/next_round_gate_graphics.lua", o.frame,
o.frame + 1)
o.frame = (o.frame + 2) % 10
end)
return o
end
return gatelocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
function make_mesh(w,h)
local m = mh.new_mesh()
mh.add_horizontal_rectangle(m, {0, 0, 0}, w, h, 0x00ff80ff)
return m
end
meshes = {make_mesh(650,500), make_mesh(650,550)}
local h = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local gate = require("/static/levels/levels_for_ui/tutorials/hexagon/gate.lua")
local W = 650fx
local H = 500fx
local conf = h.new_config(W, H, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
local stage0 = function(time)
if time == 35 then
h.show_message("Grab the gate, shoot the Waries", conf)
end
if time == 20 then
gate.new(100fx, H-100fx, function()
pewpew.new_wary(W-100fx, H-100fx)
gate.new(W-100fx, 100fx, function()
pewpew.new_wary(100fx, H-100fx)
conf.finished = true
end)
end)
end
if time > 20 then
if h.enemies_are_dead() then
return conf.finished
end
end
end
local stage1 = function(time)
if time == 35 then
h.show_message("shoot the Red Motherships", conf)
end
if time == 20 then
gate.new(100fx, H-100fx, function()
pewpew.new_mothership(W-100fx, H-100fx, pewpew.MothershipType.FOUR_CORNERS, 1fx)
gate.new(W-100fx, 100fx, function()
pewpew.new_mothership(100fx, H-100fx, pewpew.MothershipType.FOUR_CORNERS, 1fx)
conf.finished = true
end)
end)
end
if time > 20 then
if h.enemies_are_dead() then
return conf.finished
end
end
end
local stage2 = function(time)
if time == 35 then
h.show_message("shoot the Inertiacs", conf)
end
if time == 20 then
gate.new(100fx, H-100fx, function()
pewpew.new_inertiac(W-100fx, H-100fx, 1fx, 0fx)
gate.new(W-100fx, 100fx, function()
pewpew.new_inertiac(100fx, H-100fx, 1fx,0fx)
conf.finished = true
end)
end)
end
if time > 20 then
if h.enemies_are_dead() then
return conf.finished
end
end
end
local stage3 = function(time)
if time == 30 then
h.show_message("#70ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
h.setup_level(conf, {stage0, stage1, stage2, stage3}, "/static/levels/levels_for_ui/tutorials/hexagon/graphics.lua", 0)
local h = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local gate = require("/static/levels/levels_for_ui/tutorials/hexagon/gate.lua")
local W = 650fx
local H = 500fx
local conf = h.new_config(W, H, {})
local stage0 = function(time)
if time == 20 then
h.show_message("Use the bomb to destroy Motherships", conf)
end
if time == 20 then
pewpew.new_mothership(W/2fx, H-100fx, pewpew.MothershipType.SEVEN_CORNERS, fmath.tau() / 4fx)
end
if time == 40 then
pewpew.new_bomb(W/2fx, H-100fx, pewpew.BombType.FREEZE)
end
if time > 40 then
if h.enemies_are_dead() then
return true
end
end
end
local stage1 = function(time)
if time == 20 then
h.show_message("Again", conf)
end
if time == 20 then
pewpew.new_mothership(W-200fx, H-100fx, pewpew.MothershipType.SEVEN_CORNERS, fmath.tau() / 4fx)
pewpew.new_mothership(200fx, H-100fx, pewpew.MothershipType.FOUR_CORNERS, fmath.tau() / 4fx)
end
if time == 40 then
pewpew.new_bomb(W/2fx, H-100fx, pewpew.BombType.FREEZE)
end
if time > 40 then
if h.enemies_are_dead() then
return true
end
end
end
local stage2 = function(time)
if time == 20 then
h.show_message("Destroy everything", conf)
end
if time == 20 then
pewpew.new_mothership(W-100fx, H-100fx, pewpew.MothershipType.FOUR_CORNERS, fmath.tau() / 4fx)
pewpew.new_mothership(100fx, H-100fx, pewpew.MothershipType.SEVEN_CORNERS, fmath.tau() / 4fx)
pewpew.new_inertiac(100fx, H-100fx, 1fx/2fx, 0fx)
pewpew.new_inertiac(W-100fx, H-100fx, 1fx/3fx, 0fx)
local w_conf = {cannon = pewpew.CannonType.TRIPLE, frequency = pewpew.CannonFrequency.FREQ_15, weapon_duration=30*60*60, box_duration=30*60*60}
pewpew.new_bonus(W/2, 50fx, pewpew.BonusType.WEAPON, w_conf)
end
if time == 40 then
pewpew.new_bomb(W/2fx, H-100fx, pewpew.BombType.FREEZE)
end
if time > 40 then
if h.enemies_are_dead() then
return true
end
end
end
local stage3 = function(time)
if time == 30 then
h.show_message("#70ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
h.setup_level(conf, {stage0, stage1, stage2, stage3}, "/static/levels/levels_for_ui/tutorials/hexagon/graphics.lua", 0)
local h = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local gate = require("/static/levels/levels_for_ui/tutorials/hexagon/gate.lua")
local W = 650fx
local H = 550fx
local weapon_config = {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.DOUBLE}
local conf = h.new_config(W, H,weapon_config)
local stage0 = function(time)
if time == 35 then
h.show_message("Grab the gate, shoot everything", conf)
end
if time == 20 then
gate.new(100fx, H-100fx, function()
pewpew.new_wary(W-100fx, H-100fx)
pewpew.new_wary(W-150fx, H-150fx)
gate.new(W-100fx, 100fx, function()
pewpew.new_wary(100fx, H-100fx)
pewpew.new_wary(150fx, H-150fx)
conf.finished = true
end)
end)
end
if time > 20 then
if h.enemies_are_dead() then
return conf.finished
end
end
end
local stage1 = function(time)
if time == 35 then
h.show_message("Same, but harder", conf)
end
if time == 20 then
gate.new(100fx, 100fx, function()
pewpew.new_wary(W-100fx, 100fx)
pewpew.new_inertiac(W-150fx, 150fx, 1fx/2fx, 0fx)
gate.new(W-100fx, H-100fx, function()
pewpew.new_wary(100fx, 100fx)
pewpew.new_mothership(150fx, 150fx, pewpew.MothershipType.SEVEN_CORNERS, 0fx)
pewpew.new_inertiac(200fx, 200fx, 1fx/2fx, 0fx)
conf.finished = true
end)
end)
end
if time > 20 then
if h.enemies_are_dead() then
return conf.finished
end
end
end
local stage2 = function(time)
if time == 35 then
h.show_message("Same, but harderer", conf)
end
if time == 20 then
gate.new(100fx, 100fx, function()
pewpew.new_wary(W-100fx, 100fx)
pewpew.new_inertiac(W-150fx, 150fx, 1fx/2fx, 0fx)
pewpew.new_mothership(W-200fx, 200fx, pewpew.MothershipType.SEVEN_CORNERS, 0fx)
gate.new(W-100fx, H-100fx, function()
pewpew.new_mothership(150fx, 150fx, pewpew.MothershipType.SEVEN_CORNERS, 0fx)
pewpew.new_inertiac(200fx, 200fx, 1fx/2fx, 0fx)
pewpew.new_mothership(250fx, 250fx, pewpew.MothershipType.FOUR_CORNERS, 0fx)
gate.new(100fx, 100fx, function()
pewpew.new_bomb(150fx, 150fx, pewpew.BombType.FREEZE)
pewpew.new_wary(100fx, 100fx)
pewpew.new_inertiac(200fx, 200fx, 1fx/2fx, 0fx)
pewpew.new_mothership(250fx, 250fx, pewpew.MothershipType.FOUR_CORNERS, 0fx)
pewpew.new_mothership(250fx, 250fx, pewpew.MothershipType.SEVEN_CORNERS, 2fx)
conf.finished = true
end)
end)
end)
end
if time > 20 then
if h.enemies_are_dead() then
return conf.finished
end
end
end
local stage3 = function(time)
if time == 30 then
h.show_message("#70ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
h.setup_level(conf, {stage0, stage1, stage2, stage3}, "/static/levels/levels_for_ui/tutorials/hexagon/graphics.lua", 1)
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local s = 25
c = 0xffff00ff
local w = 15
local cube_mesh = {
vertexes = {{-w,-w,-w}, {w,-w,-w}, {-w,w,-w}, {w,w,-w}, {-w,-w,w}, {w,-w,w}, {-w,w,w}, {w,w,w}},
segments = {{0,1,3,2,0},   {4,5,7,6,4},    {0,4}, {1,5},{2,6},{3,7}},
colors = {c,c,c,c,c,c,c,c}
function add_cube(m, x,y,z)
local clone = mh.clone_mesh(cube_mesh)
local v = clone.vertexes
for i=1,#v do
v[i][1] = v[i][1] + x
v[i][2] = v[i][2] + y
v[i][3] = v[i][3] + z
end
mh.append_mesh(m, clone)
end
function xy(x,y)
return x * 100 + y
end
function get(h,x,y)
local v = h[xy(x,y)]
if v == nil then
return 0,0
end
return v,1
end
function set(h,x,y,v)
h[xy(x,y)] = v
end
function make_mesh(w,h,w2,h2,star_count)
local m = mh.new_mesh()
mh.add_horizontal_rectangle(m, {0, 0, 0}, w, h, 0xffffffff)
local vertexes = {}
local colors = {}
for mesh_index = 1,2 do
for i = 0, star_count do
local x = math.random(-w2, w2)
local y = math.random(-h2, h2)
local z = math.random(-400, -30)
table.insert(vertexes, {x, y, z})
table.insert(vertexes, {x + 2, y, z})
table.insert(colors, 0xffffff80)
table.insert(colors, 0xffffff80)
end
mh.add_segments_to_mesh(m, vertexes, colors)
end
local h = {}
local h2 = {}
for d = 0,10 do
pewpew.print("d = " .. d)
local xoffset = 8
local yoffset = 6
local coords = {}
for x=-d-xoffset,d+xoffset do
table.insert(coords, {x,yoffset + d})
table.insert(coords, {x,-yoffset - d})
end
for y=-d-yoffset,d+yoffset do
table.insert(coords, {xoffset + d, y})
table.insert(coords, {-xoffset - d, y})
end
for i =1,#coords do
local c = coords[i]
local x = c[1]
local y = c[2]
if x > -xoffset and x < xoffset and y > -yoffset and y < yoffset then
goto continue
end
local mean = 0
local total_count = 0
for dx=-1,1 do
for dy=-1,1 do
local v,count = get(h,x+dx,y+dy)
mean = mean + v
total_count = total_count + count
end
end
pewpew.print(total_count)
if total_count > 0 then
mean = mean / total_count
end
local z = mean
if math.random() > 0.45 then
z = z + 60
end
set(h2,x,y,z)
add_cube(m, x*40,y*40,z)
end
h = h2
h2 = {}
::continue::
end
return m
end
function make_cube_mesh()
local m = mh.new_mesh()
add_cube(m, 0,0,0)
return m
end
meshes = {make_mesh(600,400,1000,1000,200), make_mesh(700,600,1200,1200,400), make_cube_mesh()}
local helper = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local w = 600fx
local h = 400fx
local conf = helper.new_config(600fx, 400fx, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
function all_bafs_are_exploding()
local entities = pewpew.get_all_entities()
for i=1,#entities do
local e = entities[i]
local type = pewpew.get_entity_type(e)
if type == pewpew.EntityType.BAF then
if pewpew.entity_get_is_started_to_be_destroyed(e) == false then
return false
end
end
end
return true
end
function create_bafs_vert(i)
local x = 10fx
local angle = 0fx
if i % 2 == 1 then
x = w - 10fx
angle = fmath.tau() / 2fx
end
for y=50fx,h-50fx,50fx do
pewpew.new_baf(x, y, angle, 4fx, -1)
end
end
function create_bafs_horizon(i)
local y = 10fx
local angle = fmath.tau() / 4fx
if i % 2 == 1 then
y = h - 10fx
angle = angle + fmath.tau() / 2fx
end
for x=50fx,w-50fx,50fx do
pewpew.new_baf(x, y, angle, 4fx, -1)
end
end
local state = {}
state.create_bafs = false
state.waves = 0
local stage0 = function(time)
if time == 35 then
helper.show_message("Shoot the B.A.Fs", conf)
state.create_bafs = true
end
if time > 40 then
if all_bafs_are_exploding() then
state.create_bafs = true
end
end
if state.create_bafs == true then
state.create_bafs = false
if state.waves > 2 then
return true
end
create_bafs_vert(state.waves)
state.waves = state.waves + 1
end
end
local stage1 = function(time)
if time == 35 then
helper.show_message("Same, but vertically", conf)
state.waves = 0
state.create_bafs = true
end
if time > 40 then
if all_bafs_are_exploding() then
state.create_bafs = true
end
end
if state.create_bafs == true then
state.create_bafs = false
if state.waves > 2 then
return true
end
create_bafs_horizon(state.waves)
state.waves = state.waves + 1
end
end
local stage2 = function(time)
if time == 35 then
helper.show_message("Same, in all 4 directions", conf)
state.waves = 0
state.create_bafs = true
end
if time > 40 then
if all_bafs_are_exploding() then
state.create_bafs = true
end
end
if state.create_bafs == true then
state.create_bafs = false
if state.waves > 2 then
return true
end
create_bafs_vert(state.waves)
create_bafs_horizon(state.waves)
state.waves = state.waves + 1
end
end
local stage3 = function(time)
if time == 30 then
helper.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
helper.setup_level(conf, {stage0, stage1, stage2, stage3}, "/static/levels/levels_for_ui/tutorials/waves/graphics.lua", 0)
local helper = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local w = 600fx
local h = 400fx
local conf = helper.new_config(600fx, 400fx, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
function random_pos()
local x = fmath.random_fixedpoint(30fx, w - 30fx)
local y = fmath.random_fixedpoint(30fx, h - 30fx)
return x,y
end
local create_box = function(callback)
local x,y = random_pos()
box.new(x,y,callback)
end
local new_rolling_sphere = function()
local x,y = random_pos()
pewpew.new_rolling_sphere(x, y, angle_helpers.random_angle(), 4fx)
end
local new_bomb = function()
local x,y = random_pos()
pewpew.new_bomb(x, y, pewpew.BombType.FREEZE)
end
local new_mothership = function()
local x,y = random_pos()
pewpew.new_mothership(x, y, pewpew.MothershipType.THREE_CORNERS, angle_helpers.random_angle())
end
local state = {}
local stage0 = function(time)
if time == 35 then
helper.show_message("Grab the bombs", conf)
state.bomb_count = 0
end
if time > 35 then
if pewpew.get_entity_count(pewpew.EntityType.BOMB) == 0 then
if state.bomb_count > 2 then
helper.destroy_all_entities_except_ship_and_tagged()
return true
end
for i=0,2 do
new_rolling_sphere()
end
new_bomb()
state.bomb_count = state.bomb_count + 1
end
end
end
local stage1 = function(time)
if time <= 20 then
state.motherships_created = 0
end
if time == 35 then
helper.show_message("Shoot the motherships", conf)
end
if time > 45 and pewpew.get_entity_count(pewpew.EntityType.MOTHERSHIP) == 0 then
if state.motherships_created > 2 then
return true
end
new_mothership()
state.motherships_created = state.motherships_created + 1
end
end
local stage2 = function(time)
if time == 35 then
helper.show_message("Grab the bombs again", conf)
state.bomb_count = 0
end
if time > 35 then
if pewpew.get_entity_count(pewpew.EntityType.BOMB) == 0 then
if state.bomb_count > 2 then
return true
end
new_mothership()
new_mothership()
new_bomb()
state.bomb_count = state.bomb_count + 1
end
end
end
local stage3 = function(time)
if time == 30 then
helper.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
helper.setup_level(conf, {stage0, stage1, stage2, stage3}, "/static/levels/levels_for_ui/tutorials/waves/graphics.lua", 0)
local helper = require("/static/levels/levels_for_ui/tutorials/helpers.lua")
local angle_helpers = require("/static/levels/helpers/angle_helpers.lua")
local w = 600fx
local h = 400fx
local conf = helper.new_config(600fx, 400fx, {frequency = pewpew.CannonFrequency.FREQ_10, cannon = pewpew.CannonType.SINGLE})
function random_pos()
local x = fmath.random_fixedpoint(30fx, w - 30fx)
local y = fmath.random_fixedpoint(30fx, h - 30fx)
return x,y
end
local new_rolling_sphere = function()
local x,y = random_pos()
pewpew.new_rolling_sphere(x, y, angle_helpers.random_angle(), 4fx)
end
local new_mothership = function()
local x,y = random_pos()
pewpew.new_mothership(x, y, pewpew.MothershipType.THREE_CORNERS, angle_helpers.random_angle())
end
local new_bomb = function()
local x,y = random_pos()
pewpew.new_bomb(x, y, pewpew.BombType.FREEZE)
end
local create_box = function(callback)
local x,y = random_pos()
box.new(x,y,callback)
end
local state = {}
local stage0 = function(time)
if time <= 20 then
state.create_box = false
state.box_created = 0
end
if time == 35 then
helper.show_message("Grab 10 boxes", conf)
state.create_box = true
end
if state.create_box == true then
if  state.box_created >= 10 then
helper.destroy_all_entities_except_ship_and_tagged()
return true
end
state.create_box = false
state.box_created = state.box_created + 1
if state.box_created == 3 then
new_mothership()
end
if state.box_created == 6 then
new_bomb()
end
create_box(function() state.create_box = true new_rolling_sphere() end)
end
end
local stage3 = function(time)
if time == 30 then
helper.show_message("#00ff00ffStage completed", conf)
end
if time == 80 then
pewpew.set_game_is_finished(true)
end
end
helper.setup_level(conf, {stage0, stage3}, "/static/levels/levels_for_ui/tutorials/waves/graphics.lua", 0)
local cannon = {}
function cannon.new(x, y, name)
local base = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(base, "/static/levels/world/helpers/cannon/cannon_graphics.lua", 0)
local collisions = require("/static/levels/helpers/collision_helpers.lua")
collisions.add_colision_polygon({x, y}, 30fx, 8)
local o = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(o, "/static/levels/world/helpers/cannon/cannon_graphics.lua", 1)
local angle = 0fx
local t = 0
pewpew.entity_set_update_callback(o, function()
t = t + 1
pewpew.customizable_entity_set_mesh_angle(o, angle, 0fx, 0fx, 1fx)
angle = angle + 0.100fx
local square_d, ship_id = pewpew.get_nearest_player_ship(x, y)
if square_d < 70000fx then
local x2,y2 = pewpew.entity_get_position(ship_id)
x2 = x - x2
y2 = y - y2
angle = fmath.atan2(-y2, -x2)
if t >= 4 then
t = 0
local bullet = require("/static/levels/world/helpers/cannon/cannon_bullet.lua")
bullet.new(x, y, angle)
end
end
end)
end
return cannonlocal bullet = {}
function bullet.new(x, y, angle)
local o = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_position_interpolation(o, true)
pewpew.customizable_entity_set_mesh(o, "/static/levels/world/helpers/cannon/cannon_bullet_graphics.lua", 0)
pewpew.customizable_entity_start_spawning(o, 0)
pewpew.customizable_entity_set_mesh_angle(o, angle, 0fx, 0fx, 1fx)
local dy, dx = fmath.sincos(angle)
dy = dy * 6fx
dx = dx * 6fx
local t = 0
pewpew.entity_set_update_callback(o, function()
local x, y = pewpew.entity_get_position(o)
x = x + dx
y = y + dy
pewpew.entity_set_position(o, x, y)
t = t + 1
if t == 6 then
pewpew.customizable_entity_configure_wall_collision(o, true, function()
pewpew.entity_destroy(o)
local x, y = pewpew.entity_get_position(o)
pewpew.create_explosion(x, y, 0xff0000ff, 0.800fx, 10)
end)
end
if t == 100 then
pewpew.entity_destroy(o)
end
end)
end
return bulletlocal c = 0xffffffff
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local base = helpers.new_mesh()
helpers.add_horizontal_regular_polygon_to_mesh(base, {0,0,0}, 4, 4, 0xff0000ff, 0)
meshes = {base}local c = 0xffffffff
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local base = helpers.new_mesh()
helpers.add_horizontal_regular_polygon_to_mesh(base, {0,0,0}, 30, 8, 0xffffff20, 0)
helpers.add_horizontal_regular_polygon_to_mesh(base, {0,0,-10}, 25, 8, 0xffffff20, 0)
local z = 10
local cannon = helpers.new_mesh()
c = 0xff2020ff
cannon.vertexes = {{-12,-4}, {30,-4}, {30,-10}, {-12,-14}, {-10,-4, z}, {25,-4, z}, {25,-10, z}, {-10,-14, z}}
cannon.segments = {{3,0,1,2,  6,5,4,7,3}}
cannon.colors = {c, c, c, c, c, c, c, c}
cannon = helpers.mirror_mesh(cannon)
meshes = {base, cannon}local color_to_string = require("/static/graphics/helpers/color_helpers.lua").color_to_string
local checkpoint = {}
checkpoint.getkey = function(name)
local diff = pewpewinternal.get_settings().difficulty
return "checkpoint_" .. name .. "_" .. diff
end
function checkpoint.new(x, y, color, name, type)
local o = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(o, "/static/levels/world/helpers/checkpoint/checkpoint_graphics.lua", 1 + type)
if pewpewinternal.get_key_value(checkpoint.getkey(name)) == nil then
pewpew.customizable_entity_set_mesh_color(o, 0xffffff60)
else
pewpew.customizable_entity_set_mesh_color(o, color)
end
local o2 = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(o2, "/static/levels/world/helpers/checkpoint/checkpoint_graphics.lua", 0)
pewpew.customizable_entity_set_mesh_color(o2, color)
local d_angle = 0fx
local angle = 0fx
pewpew.customizable_entity_set_player_collision_callback(o, function(sdflsdf, player_id, ship_id)
if fmath.abs_fixedpoint(d_angle) > 0.30fx or fmath.abs_fixedpoint(angle) > 0.100fx then
return
end
local key = checkpoint.getkey(name)
local x, y = pewpew.entity_get_position(ship_id)
if pewpewinternal.get_key_value(key) == nil then
local s = color_to_string(color)
pewpew.new_floating_message(x, y, s .. "Checkpoint!", {scale = 1fx, ticks_before_fade = 60})
end
pewpewinternal.set_key_value("last_checkpoint", name)
pewpewinternal.set_key_value(key, "1")
pewpew.customizable_entity_set_mesh_color(o, color)
d_angle = -0.2000fx
local dx, dy = pewpew.entity_get_position(ship_id)
dx = x - dx
dy = y - dy
pewpew.entity_set_update_callback(o, function()
angle = angle + d_angle
d_angle = d_angle  - angle * 0.800fx
d_angle = d_angle * 0.3800fx
pewpew.customizable_entity_set_mesh_angle(o, angle * 0.2000fx, -dy, dx, 0fx)
end)
end)
pewpew.entity_set_radius(o, 20fx)
end
return checkpointlocal c = 0xffffffff
local h = 50
local dh = 10
local dx = 15
local flag_pole_1 = {
vertexes = {
{0,0}, {0,0,h}, {dx,0,h-dh}, {0,0,h-2*dh}
segments = {{0, 1}, {1,2, 3}},
colors = {c, c, c, c,}
local flag_pole_2 = {
vertexes = {
{0,0}, {0,0,h}, {dx,0,h}, {dx,0,h-2*dh}, {0,0,h-2*dh}
segments = {{0, 1}, {1,2, 3, 4}},
colors = {c, c, c, c,}
local flag_pole_3 = {
vertexes = {
{0,0}, {0,0,h}, {dx,0,h}, {dx-dh,0,h-dh}, {dx,0,h-2*dh}, {0,0,h-2*dh}
segments = {{0, 1}, {1,2, 3, 4,5}},
colors = {c, c, c, c,}
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local base = mh.new_mesh()
mh.add_horizontal_regular_polygon_to_mesh(base, {0,0,0}, 6, 8, 0xffffff40, 0)
mh.add_horizontal_regular_polygon_to_mesh(base, {0,0,0}, 12, 8, 0xffffff20, 0)
meshes = {base, flag_pole_1, flag_pole_2, flag_pole_3}local o = {}
function o.newRNGForZone()
local x, y = pewpewinternal.get_zone_offset()
local state = {fmath.to_int(x + 11 * y)}
local f = function()
local x = (state[1] * 1140671485 + 12820163) % 2147483647
state[1] = x
return x
end
f()
f()
return f
end
return o
local o = {}
function o.createTitleText(x,y,name,goal,completed,color_str)
local name_decorated = color_str .. name
local goal_decorated = color_str .. goal
if completed then
name_decorated = name_decorated .. " #00ff00ff✓"
end
local text = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh_xyz(text, 0fx, -70fx, 20fx)
pewpew.customizable_entity_set_mesh_scale(text, 80/100fx)
pewpew.customizable_entity_set_string(text, name_decorated)
local text2 = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh_xyz(text2, 0fx, -100fx, 20fx)
pewpew.customizable_entity_set_mesh_scale(text2, 60/100fx)
pewpew.customizable_entity_set_string(text2, goal_decorated)
return {text, text2}
end
function o.createMutationText(x,y,deviation_number,color_str)
local e = {}
local strs = pewpewinternal.get_deviation_mutations(deviation_number)
local max_offset = -20fx
local offset = -70fx
offset = offset + #strs * 10fx
if offset > max_offset then
offset = max_offset
end
for i = 1, #strs do
local t = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_string(t, color_str .. strs[i])
pewpew.customizable_entity_set_mesh_xyz(t, 0fx, offset - i * 20, 0fx)
pewpew.customizable_entity_set_mesh_scale(t, 0.2500fx)
table.insert(e, t)
end
return e
end
function o.new(x, y, deviation_number)
local name, goal, completed = pewpewinternal.get_deviation_info(deviation_number)
local color = 0xff4000ff
local color_str = "#ff4000ff"
if completed then
color = 0x00ff00ff
color_str = "#00ff00ff"
end
pewpewinternal.new_entry_point(x, y, color, function(unused, player_id, entity_id)
pewpewinternal.start_deviation(deviation_number)
pewpewinternal.set_key_value("player_x", "" .. fmath.to_int(x))
pewpewinternal.set_key_value("player_y", "" .. fmath.to_int(y - 64))
end)
local manager = {}
manager.state = 0
manager.text = o.createTitleText(x,y,name, goal, completed, color_str)
local text_manager = pewpew.new_customizable_entity(x, y)
pewpew.entity_set_radius(text_manager, 400fx)
pewpew.customizable_entity_set_player_collision_callback(text_manager, function(_,_,ship_entity_id)
local px,py = pewpew.entity_get_position(ship_entity_id)
local dx = x - px
local dy = y - py
local new_state
if dx * dx + dy * dy < 15000fx then
new_state = 1
else
new_state = 0
end
if new_state == manager.state then
return
end
for i=1,#manager.text do
pewpew.entity_destroy(manager.text[i])
end
if new_state == 0 then
manager.text = o.createTitleText(x,y,name,goal,completed,color_str)
else
manager.text = o.createMutationText(x,y,deviation_number,color_str)
end
manager.state = new_state
end)
end
return o
local o = {}
function o.new(x, y, angle)
local e = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(e, "/static/levels/world/helpers/door/graphics.lua", 0)
pewpew.customizable_entity_set_mesh_color(e, 0xff0000ff)
pewpew.customizable_entity_set_mesh_angle(e, fmath.tau() / 4fx, 0fx, 0fx, 1fx)
local zone_x = fmath.to_int(x) // 128
local zone_y = fmath.to_int(y) // 128
local w = pewpewinternal.add_wall_in_zone(x, y - 128fx, x, y + 128fx, zone_x, zone_y)
return {e, w}
end
function o.delete(door)
pewpew.customizable_entity_start_exploding(door[1], 40)
pewpew.remove_wall(door[2])
end
return olocal o = {}
function o.new(zone_x, zone_y, dev, count,rot)
local x = zone_x + 64fx
local y = zone_y + 64fx
local unlocked_count = 0
for i=1,#dev do
local _, _, completed = pewpewinternal.get_deviation_info(dev[i])
if completed then
unlocked_count = unlocked_count + 1
end
end
local angle = rot * (fmath.tau() / 4)
local green_squares = unlocked_count
if unlocked_count > count then
green_squares = count
end
local str = ""
for i=1,green_squares do
str = str .. "#00ff00ff⸰"
end
for i=green_squares,count-1 do
str = str .. "#ff4000ff⸰"
end
local create_text = function(x,y,angle,str)
local text = pewpew.new_customizable_entity(x, y)
local dx,dy = fmath.sincos(angle)
pewpew.customizable_entity_set_mesh_angle(text, angle, 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_mesh_xyz(text, dx * 30fx, dy*30fx, 0fx)
pewpew.customizable_entity_set_mesh_scale(text, 80/100fx)
pewpew.customizable_entity_set_string(text, str)
end
create_text(x,y,angle,str)
create_text(x,y,angle+fmath.tau() / 2fx,str)
local x0 = zone_x  - 1
local x1 = zone_x + 129
local dx = 20
local y0 = y
local y1 = y
local dy = 0
if rot == 1 then
x0 = x
x1 = x
dx = 0
y0 = zone_y - 1
y1 = zone_y + 129
dy = 20
end
local zone_x = fmath.to_int(zone_x) // 128
local zone_y = fmath.to_int(zone_y) // 128
local opened = unlocked_count >= count
local frame = 0
local color = 0xff4000ff
if opened then
frame = 1
pewpewinternal.add_wall_in_zone(x0, y0, x0 + dx, y0 + dy, zone_x, zone_y)
pewpewinternal.add_wall_in_zone(x1, y1, x1 - dx, y1 - dy, zone_x, zone_y)
color = 0x00ff00ff
else
pewpewinternal.add_wall_in_zone(x0, y0, x1, y1, zone_x, zone_y)
end
local o = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(o, "/static/levels/world/helpers/door/graphics.lua", frame)
pewpew.customizable_entity_set_mesh_color(o, color)
pewpew.customizable_entity_set_mesh_angle(o, angle, 0fx, 0fx, 1fx)
end
return olocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
local c = 0xffffffff
local z = 50
local m = mh.new_mesh()
mh.add_line_to_mesh(m, {{-64,0,0},{64,0,0},{64,0,z},{-64,0,z}}, {c,c,c,c}, true)
for x = -60,60,10 do
mh.add_segments_to_mesh(m, {{x,0,0},{x,0,z}}, c)
end
local m2 = mh.new_mesh()
mh.add_line_to_mesh(m2, {{-64,0,0},{-50,0,0},{-50,0,z},{-64,0,z}}, {c,c,c,c}, true)
mh.add_line_to_mesh(m2, {{64,0,0},{50,0,0},{50,0,z},{64,0,z}}, {c,c,c,c}, true)
mh.add_segments_to_mesh(m2, {{50,0,0},{50,0,z}}, c)
mh.add_segments_to_mesh(m2, {{-50,0,0},{-50,0,z}}, c)
meshes = {m, m2}local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local o = {}
function o.add_ground_pattern(mesh, min, max, spacing, color)
local half_spacing = spacing // 2
local min_x = min[1] // half_spacing
local min_y = min[2] // half_spacing
local max_x = max[1] // half_spacing
local max_y = max[2] // half_spacing
min_x = min_x * half_spacing
min_y = min_y * half_spacing
max_x = max_x * half_spacing
max_y = max_y * half_spacing
local color = color or 0xffffff10
local colors = {color, color, color, color}
local vertexes = {{-3, 0}, {3, 0}, {0, -3}, {0, 3}}
for x = min_x, max_x, half_spacing do
for y = min_y, max_y, half_spacing do
if (x + y) % spacing == half_spacing then
local new_vertexes = {}
for i = 1, #vertexes do
new_vertexes[i] = {vertexes[i][1] + x, vertexes[i][2] + y}
end
helpers.add_segments_to_mesh(mesh, new_vertexes, colors)
end
end
end
end
return oreturn function(x, y, str)
local rand_helper = require("/static/levels/world/helpers/deterministic_rand.lua")
local rng = rand_helper.newRNGForZone()
local o = pewpew.new_customizable_entity(x, y)
local angle = ((rng() % 1000) * fmath.tau()) / 1000
local manager = {}
manager.state = 0
manager.orienting = false
manager.angle = angle
manager.ship_id = -1
pewpew.entity_set_radius(o, 200fx)
pewpew.customizable_entity_set_position_interpolation(o, true)
pewpew.entity_set_update_callback(o, function(enitity_id)
if manager.ship_id ~= -1 then
local dx, dy = pewpew.entity_get_position(manager.ship_id)
dx = dx - x
dy = dy - y
manager.angle = fmath.atan2(dy, dx)
local new_state = 0
if dx * dx + dy * dy < 40000fx then
pewpew.customizable_entity_set_mesh_angle(enitity_id, manager.angle, 0fx, 0fx, 1fx)
end
if dx * dx + dy * dy < 8000fx then
new_state = 1
end
if new_state ~= manager.state then
manager.state = new_state
if new_state == 0 then
pewpew.entity_destroy(manager.bubble)
end
if new_state == 1 then
manager.bubble = pewpewinternal.new_speech_bubble(x, y, str)
end
end
end
end)
pewpew.customizable_entity_set_player_collision_callback(o, function(_, _, ship_id)
manager.ship_id = ship_id
end)
pewpew.customizable_entity_start_spawning(o, 0)
pewpew.customizable_entity_set_mesh_angle(o, angle, 0fx, 0fx, 1fx)
local ship_files = { "alpha", "blade", "caprice", "cx", "fang", "general", "hirundo", "monarch", "omega", "origami",
"rival", "shard", "stream", "totem", "b3066", "xerox" }
local ship_file = ship_files[1 + (rng() % (#ship_files))]
local frame = rng() % 2
pewpew.customizable_entity_set_mesh(o, "/static/graphics/player_ships/" .. ship_file .. ".lua", frame)
end
local o = {}
function o.get_color(index)
if index == 0 then
return 0x00ff00ff
end
if index == 1 then
return 0xffff00ff
end
if index == 2 then
return 0xff0000ff
end
if index == 3 then
return 0x0000ffff
end
if index == 4 then
return 0x00ffffff
end
return 0xffffffff
end
function o.color_and_angle()
local int_angle = 0
local color = 0xffffffff
local arg = pewpewinternal.get_zone_arguments()
if arg ~= "" then
local args = load("return " .. arg)()
for i=1,#args do
if #args[i] == 2 then
if args[i][1] == "Rot" then
int_angle = args[i][2]
end
if args[i][1] == "Col" then
color = o.get_color(args[i][2])
end
end
end
end
return color, int_angle
end
return olocal o = {}
function o.create_mesh(lines, extend)
local mesh = {}
mesh.vertexes = {}
mesh.segments = {}
mesh.colors = {}
for z = 0, 130, 6 do
local color = 0xffffffff - z * 2
scale = (130 - z) / 130
for i = 1, #lines do
local line = lines[i]
local vertex_start = #mesh.vertexes
local segments = {}
for j = 1, #line do
local x = line[j][1]
local y = line[j][2]
if x == -65 then
x = -64
end
if x == 65 then
x = 64
end
if y == -65 then
y = -64
end
if y == 65 then
y = 64
end
x = x + z * extend[i][j][1]
y = y + z * extend[i][j][2]
table.insert(mesh.vertexes, {x, y, z * 1.0})
table.insert(mesh.colors, color)
table.insert(segments, vertex_start + j - 1)
end
table.insert(mesh.segments, segments)
end
end
return mesh
end
local function transform_x_y(x0, y0, x1, y1, int_angle)
if int_angle == 0 then
return x0, y0, x1, y1
end
if int_angle == 1 then
return -y0, x0, -y1, x1
end
if int_angle == 2 then
return -x0, -y0, -x1, -y1
end
if int_angle == 3 then
return y0, -x0, y1, -x1
end
end
function o.create_walls(lines, int_angle)
local dx, dy = pewpewinternal.get_zone_offset()
dx = dx + 64fx
dy = dy + 64fx
local zone_x = fmath.to_int(dx) // 128
local zone_y = fmath.to_int(dy) // 128
for line = 1, #lines do
for i = 2, #lines[line] do
local x0 = fmath.to_fixedpoint(lines[line][i - 1][1])
local y0 = fmath.to_fixedpoint(lines[line][i - 1][2])
local x1 = fmath.to_fixedpoint(lines[line][i][1])
local y1 = fmath.to_fixedpoint(lines[line][i][2])
x0, y0, x1, y1 = transform_x_y(x0, y0, x1, y1, int_angle)
pewpewinternal.add_wall_in_zone(x0 + dx, y0 + dy, x1 + dx, y1 + dy, zone_x, zone_y)
end
end
end
return oif math ~= nil then
return function(walls,mesh_file, frame, extend)
local helper = require("/static/levels/world/helpers/shared_data_reader.lua")
local m = helper.create_mesh(walls, extend)
meshes = {m}
end
else
return function(walls, mesh_file, frame, extend)
local offset_x, offset_y = pewpewinternal.get_zone_offset()
local background = pewpew.new_customizable_entity(offset_x + 64fx, offset_y + 64fx)
pewpew.customizable_entity_set_mesh(background, mesh_file, frame)
pewpew.customizable_entity_start_spawning(background, 0)
local color, int_angle
local ra = require("/static/levels/world/helpers/read_args.lua")
color, int_angle = ra.color_and_angle()
pewpew.customizable_entity_set_mesh_angle(background, int_angle * fmath.tau() / 4fx, 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_mesh_color(background, color)
local h = require("/static/levels/world/helpers/shared_data_reader.lua")
h.create_walls(walls, int_angle)
return background
end
end
local constants = require("/static/levels/world/prefabs/deviation_boss_1/constants.lua")
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local w = constants.width / 2
local h = constants.height / 2
local m = helpers.new_mesh()
for x = -w, w, 128 do
for y = -h, h, 128 do
for z = -300, -900, -300 do
helpers.add_cube_to_mesh(m, {x,y,z}, 64, 0x00ff0005)
end
end
end
meshes = {
m
meshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54,
0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54,
0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54, 0xFFFFFF54,
local BOSS_HEALTH = 100
local RING_COUNT = 8fx
local RING_SPACING = 35fx
local SPACE_FROM_CORE = 25fx
local BLOCK_SPACING = 8fx
local BLOCK_HEALTH = 8
local BOSS_WAIT_TIME = 60
local BOSS_SPEED = 1fx
local BLOCK_SPEED = 5fx
local BULLET_SPEED = 14fx
local BOSS_COLOR = 0xcc61aaff
local BOSS_HURT_COLOR = 0xff2311ff
local BOSS_STAGGER_COLOR = 0x43ffaaff
local BOSS_SHOOT_COLOR = 0xff2233ff
local diff = pewpewinternal.get_settings().difficulty
RING_COUNT = 6fx
RING_SPACING = 35fx
BLOCK_SPACING = 4fx
BLOCK_SPEED = 4fx
local color = require("/static/graphics/helpers/color_helpers.lua")
Bosses = {}
EntityBossMapping = {}
EnemyBullets = {}
local hpIndex = 1
local stateIndex = 2
local targetIndex = 3
local subEntitiesIndex = 4
local projectilesIndex = 5
local projectilesWaitIndex = 6
local livesIndex = 7
local animAngleIndex = 8
local animZIndex = 9
local hurtIndex = 10
local shootWaitIndex = 11
local difficultyIndex = 12
local speedIndex = 13
local densityIndex = 14
local orderIndex = 15
local iterationIndex = 16
local explodeIndex = 17
local callbackIndex = 18
local shootAgainIndex = 19
local deathThroeShootIndex = 20
local dieIndex = 21
local grauIndex = 22
local chaseState = 1
local staggerState = 2
local deadState = 3
local waitState = 4
local aboutDeadState = 5
local eHpIndex = 1
local xOffsetIndex = 2
local yOffsetIndex = 3
local blockOrderIndex = 4
local dxIndex = 1
local dyIndex = 2
local daIndex = 3
local aIndex = 4
local bossSpeed = BOSS_SPEED
local projectileSpeed = BLOCK_SPEED
local function ScaleHPWithDifficulty(hp, difficulty)
return hp + hp * (difficulty) / 2
end
local function ClearBlockEntities(bossID)
local bossInfo = Bosses[bossID]
for entityID, entityInfo in pairs(bossInfo[subEntitiesIndex]) do
if (pewpew.entity_get_is_alive(entityID)) then
pewpew.customizable_entity_start_exploding(entityID, 30)
pewpew.customizable_entity_set_player_collision_callback(entityID, nil)
pewpew.customizable_entity_set_weapon_collision_callback(entityID, nil)
local x, y = pewpew.entity_get_position(entityID)
pewpew.create_explosion(x, y, 0x22ffaaff, 1fx, 20)
end
end
bossInfo[subEntitiesIndex] = {}
EntityBossMapping = {}
end
local function ClearBlockProjectiles(bossID)
local bossInfo = Bosses[bossID]
for entityID, entityInfo in pairs(bossInfo[projectilesIndex]) do
pewpew.customizable_entity_start_exploding(entityID, 30)
pewpew.customizable_entity_set_player_collision_callback(entityID, nil)
pewpew.customizable_entity_set_weapon_collision_callback(entityID, nil)
local x, y = pewpew.entity_get_position(entityID)
pewpew.create_explosion(x, y, 0x22ffaaff, 1fx, 20)
end
bossInfo[projectilesIndex] = {}
end
local function blockCollisionCallback(entityID, playerIndex, playerID)
pewpew.customizable_entity_start_exploding(entityID, 90)
local x, y = pewpew.entity_get_position(entityID)
pewpew.create_explosion(x, y, 0x22ffaaff, 1fx, 20)
pewpew.add_damage_to_player_ship(playerID, 1)
pewpew.customizable_entity_set_player_collision_callback(entityID, nil)
pewpew.customizable_entity_set_weapon_collision_callback(entityID, nil)
end
local function blockWeaponCallback(entityID, playerIndex, weaponType)
local x,y = pewpew.entity_get_position(entityID)
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_1/boss/sounds.lua",0, x, y)
local bossID = EntityBossMapping[entityID]
local Info = Bosses[bossID][subEntitiesIndex][entityID]
if (Info == nil) then
return true
end
local newHP = Info[eHpIndex] - 1
Info[eHpIndex] = newHP
if (newHP < 1) then
pewpew.customizable_entity_start_exploding(entityID, 90)
local x, y = pewpew.entity_get_position(entityID)
pewpew.create_explosion(x, y, 0x22ffaaff, 1fx, 20)
pewpew.customizable_entity_set_player_collision_callback(entityID, nil)
pewpew.customizable_entity_set_weapon_collision_callback(entityID, nil)
end
return true
end
local function InitBlockEntity(entityID)
local path = '/static/levels/world/prefabs/deviation_boss_1/boss/block_mesh.lua'
pewpew.customizable_entity_set_mesh(entityID, path, 0)
pewpew.customizable_entity_set_mesh_scale(entityID, 15fx/10fx)
pewpew.entity_set_radius(entityID, 15fx)
pewpew.customizable_entity_set_mesh_angle(entityID, fmath.random_fixedpoint(0fx, fmath.tau()), 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_player_collision_callback(entityID, blockCollisionCallback)
pewpew.customizable_entity_set_weapon_collision_callback(entityID, blockWeaponCallback)
pewpew.customizable_entity_set_mesh_color(entityID, color.make_color(50, fmath.random_int(150, 200), fmath.random_int(180, 255), fmath.random_int(120, 200)) )
pewpew.customizable_entity_set_position_interpolation(entityID, true)
end
local function RegulatedBullets()
local toRemove = {}
for bullet, angle in pairs(EnemyBullets) do
if (not pewpew.entity_get_is_alive(bullet)) then
table.insert(toRemove, bullet)
end
end
for index, bullet in pairs(toRemove) do
if (not pewpew.entity_get_is_alive(bullet)) then
EnemyBullets[bullet] = nil
end
end
end
local function RegulateSubEntities(bossID)
local toCreate = {}
for ID, Info in pairs(Bosses[bossID][subEntitiesIndex]) do
if (not pewpew.entity_get_is_alive(ID)) then
Bosses[bossID][subEntitiesIndex][ID] = nil
EntityBossMapping[ID] = nil
if (Bosses[bossID][stateIndex] == chaseState) then
local x, y = pewpew.entity_get_position(bossID)
local startHealth = 5
local ox = Info[2]
local oy = Info[3]
local order = Info[4]
local entityID = pewpew.new_customizable_entity(x + ox, y + oy)
InitBlockEntity(entityID)
toCreate[entityID] = {startHealth, ox, oy, order}
end
end
end
for ID, Info in pairs(toCreate) do
local startHealth = Info[1]
local ox = Info[2]
local oy = Info[3]
local order = Info[4]
Bosses[bossID][subEntitiesIndex][ID] = {startHealth, ox, oy, order}
EntityBossMapping[ID] = bossID
Bosses[bossID][orderIndex][order] = ID
end
for ID, Info in pairs(Bosses[bossID][projectilesIndex]) do
if (not pewpew.entity_get_is_alive(ID) or pewpew.entity_get_is_started_to_be_destroyed(ID)) then
Bosses[bossID][projectilesIndex][ID] = nil
end
end
end
local function SpawnBlockEntities(bossID)
local x, y = pewpew.entity_get_position(bossID)
local count = RING_COUNT
local stepSize = RING_SPACING
local initSpacing = SPACE_FROM_CORE
local tau = fmath.tau()
local angularDiff = BLOCK_SPACING
local bossInfo = Bosses[bossID]
if (bossInfo[densityIndex]) then
local difficulty = Bosses[bossID][difficultyIndex]
count = count + difficulty
stepSize = stepSize
angularDiff = angularDiff
initSpacing = initSpacing
end
for step = 1fx, count, 1fx do
local radius = step * stepSize
local angleTraverse = tau / angularDiff / step
for angle = angleTraverse, tau, angleTraverse do
local sin, cos = fmath.sincos(angle)
local startHealth = BLOCK_HEALTH
local ox = cos * (radius + initSpacing)
local oy = sin * (radius + initSpacing)
ox = ox + fmath.random_fixedpoint(-5fx, 5fx)
oy = oy + fmath.random_fixedpoint(-5fx, 5fx)
local entityID = pewpew.new_customizable_entity(x + ox, y + oy)
InitBlockEntity(entityID)
table.insert(bossInfo[orderIndex], entityID)
Bosses[bossID][subEntitiesIndex][entityID] = {startHealth, ox, oy, #bossInfo[orderIndex]}
EntityBossMapping[entityID] = bossID
end
end
end
local function BulletWallCollision(entityID, wall_normal_x, wall_normal_y)
pewpew.customizable_entity_start_exploding(entityID, 15)
pewpew.customizable_entity_configure_wall_collision(entityID, nil)
pewpew.customizable_entity_set_player_collision_callback(entityID, nil)
end
local function BulletPlayerCollision(entityID, playerIndex, playerID)
pewpew.add_damage_to_player_ship(playerID, 1)
pewpew.customizable_entity_start_exploding(entityID, 15)
pewpew.customizable_entity_configure_wall_collision(entityID, nil)
pewpew.customizable_entity_set_player_collision_callback(entityID, nil)
end
local function BulletTickCallback(entityID)
local bulletSpeed = BULLET_SPEED
local x,y = pewpew.entity_get_position(entityID)
local sin, cos = fmath.sincos(EnemyBullets[entityID][2])
local bossID = EnemyBullets[entityID][1]
local bossInfo = Bosses[bossID]
local difficulty = bossInfo[difficultyIndex]
if (pewpew.entity_get_is_started_to_be_destroyed(bossID)) then
pewpew.customizable_entity_start_exploding(entityID, 30)
return
end
if ((bossInfo[stateIndex] == staggerState or bossInfo[stateIndex] == aboutDeadState) and bossInfo[livesIndex] < 1 or difficulty == 0) then
bulletSpeed = bulletSpeed / 2fx
end
pewpew.entity_set_position(entityID, x + cos * bulletSpeed, y + sin * bulletSpeed)
end
local function ShootBullet(bossID, x, y, angle, playSound)
local entityID = pewpew.new_customizable_entity(x, y)
EnemyBullets[entityID] = {bossID, angle}
pewpew.entity_set_radius(entityID, 15fx)
pewpew.customizable_entity_set_position_interpolation(entityID, true)
pewpew.customizable_entity_configure_wall_collision(entityID, true, BulletWallCollision)
pewpew.customizable_entity_set_player_collision_callback(entityID, BulletPlayerCollision)
pewpew.entity_set_update_callback(entityID, BulletTickCallback)
pewpew.customizable_entity_set_mesh(entityID, "/static/levels/world/prefabs/deviation_boss_1/boss/bullet_mesh.lua", 0)
pewpew.customizable_entity_set_mesh_angle(entityID, angle, 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_mesh_scale(entityID, 2fx/3fx)
pewpew.customizable_entity_set_mesh_color(entityID, 0xff8822ff)
pewpew.customizable_entity_start_spawning(entityID, 0)
if (playSound) then
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_1/boss/sounds.lua",4, x, y)
end
end
local function ShootRandom(bossID)
local ex, ey = pewpew.entity_get_position(bossID)
local angle = fmath.random_fixedpoint(0fx, fmath.tau())
ShootBullet(bossID, ex, ey, angle, false)
end
local function ShootTowardPlayer(bossID)
local BossInfo = Bosses[bossID]
local playerID = BossInfo[targetIndex]
local px, py = pewpew.entity_get_position(playerID)
local ex, ey = pewpew.entity_get_position(bossID)
local dx = px - ex
local dy = py - ey
local count = 5fx
local angle = fmath.atan2(dy, dx)
local spread = fmath.tau() / 12fx
local makeNoise = true
for i = angle - spread / 2fx, angle + spread / 2fx, spread / count do
ShootBullet(bossID, ex, ey, i, makeNoise)
end
for i = angle - spread / 2fx, angle + spread / 2fx, spread / count do
ShootBullet(bossID, ex, ey, i + spread / 20fx, makeNoise)
end
for i = angle - spread / 2fx, angle + spread / 2fx, spread / count do
ShootBullet(bossID, ex, ey, i - spread / 20fx, makeNoise)
end
local difficulty = Bosses[bossID][difficultyIndex]
if (difficulty == 1) then
local spacing = fmath.tau() / 16fx
for i = angle + spread / 2fx + spacing, angle + spread / 2fx + spacing + spread / 2fx, spread / 2fx / count do
ShootBullet(bossID, ex, ey, i + spread / 20fx, makeNoise)
end
for i = angle - spread / 2fx - spacing - spread / 2fx, angle - spread / 2fx -spacing, spread / 2fx / count do
ShootBullet(bossID, ex, ey, i - spread / 20fx, makeNoise)
end
elseif (difficulty == 2) then
local spacing = fmath.tau() / 24fx
spread = spread * 6fx / 4fx
for i = angle + spread / 2fx + spacing, angle + spread / 2fx + spacing + spread * 2fx, spread / 2fx / count do
ShootBullet(bossID, ex, ey, i + spread / 20fx, makeNoise)
end
for i = angle - spread / 2fx - spacing - spread * 2fx, angle - spread / 2fx -spacing, spread / 2fx / count do
ShootBullet(bossID, ex, ey, i - spread / 20fx, makeNoise)
end
end
end
local function AnimateBoss(bossID)
local BossInfo = Bosses[bossID]
local ZSpeed = fmath.tau()/30fx
local AngleSpeed = fmath.tau()/20fx
if (BossInfo[stateIndex] == aboutDeadState) then
ZSpeed = ZSpeed / 3fx
AngleSpeed = AngleSpeed / 3fx
end
local newZ = BossInfo[animZIndex] + ZSpeed
BossInfo[animZIndex] = newZ
local sin, cos = fmath.sincos(newZ)
pewpew.customizable_entity_set_mesh_z(bossID, sin * 90fx)
local newAngle = Bosses[bossID][animAngleIndex] + AngleSpeed
BossInfo[animAngleIndex] = newAngle
pewpew.customizable_entity_set_mesh_angle(bossID, newAngle, 1fx/2fx, 3fx/4fx, 7fx/8fx)
local x, y = pewpew.entity_get_position(bossID)
if (BossInfo[stateIndex] == chaseState) then
if (BossInfo[hurtIndex] > 0) then
pewpew.customizable_entity_set_mesh_color(bossID, BOSS_HURT_COLOR)
BossInfo[hurtIndex] = BossInfo[hurtIndex] - 1
else
pewpew.customizable_entity_set_mesh_color(bossID, BOSS_COLOR)
end
if (BossInfo[shootWaitIndex] <= 20) then
pewpew.customizable_entity_set_mesh_color(bossID, BOSS_SHOOT_COLOR)
pewpew.create_explosion(x, y, BOSS_SHOOT_COLOR, 1fx, 20)
end
if (BossInfo[shootWaitIndex] < 5) then
pewpew.create_explosion(x, y, BOSS_SHOOT_COLOR, 2fx, 100)
end
else
pewpew.customizable_entity_set_mesh_color(bossID, BOSS_STAGGER_COLOR)
end
end
local function JiggleBlocks(bossID)
local bossInfo = Bosses[bossID]
local ex, ey = pewpew.entity_get_position(bossID)
for entityID, entityInfo in pairs(bossInfo[subEntitiesIndex]) do
local rx = fmath.random_fixedpoint(-3fx, 3fx)
local ry = fmath.random_fixedpoint(-3fx, 3fx)
pewpew.entity_set_position(entityID, ex + entityInfo[xOffsetIndex] + rx, ey + entityInfo[yOffsetIndex] + ry)
end
end
local function runDeadState(bossID)
ClearBlockEntities(bossID)
local x, y = pewpew.entity_get_position(bossID)
pewpew.create_explosion(x, y, 0x22ff88ff, 2fx, 100)
pewpew.customizable_entity_start_exploding(bossID, 60)
pewpew.entity_set_update_callback(bossID, nil)
pewpew.customizable_entity_set_player_collision_callback(bossID, nil)
pewpew.customizable_entity_set_weapon_collision_callback(bossID, nil)
return deadState
end
local function runChaseState(bossID)
RegulateSubEntities(bossID)
RegulatedBullets()
AnimateBoss(bossID)
local bossInfo = Bosses[bossID]
bossInfo[callbackIndex](bossID)
local difficulty = bossInfo[difficultyIndex]
if (bossInfo[hpIndex] > 0) then
if (not pewpew.entity_get_is_alive(bossInfo[targetIndex])) then
return chaseState
end
if (bossInfo[shootWaitIndex] <= 0) then
bossInfo[shootWaitIndex] = 30 * 4 - 30 * difficulty
ShootTowardPlayer(bossID)
else
bossInfo[shootWaitIndex] = bossInfo[shootWaitIndex] - 1
end
local tx, ty = pewpew.entity_get_position(bossInfo[targetIndex])
local ex, ey = pewpew.entity_get_position(bossID)
local dx = tx - ex
local dy = ty - ey
local angle = fmath.atan2(dy, dx)
local sin, cos = fmath.sincos(angle)
pewpew.entity_set_position(bossID, ex + cos * bossInfo[speedIndex], ey + sin * bossInfo[speedIndex])
for entityID, entityInfo in pairs(bossInfo[subEntitiesIndex]) do
pewpew.entity_set_position(entityID, ex + entityInfo[xOffsetIndex], ey + entityInfo[yOffsetIndex])
end
return chaseState
end
if (bossInfo[grauIndex]) then
bossInfo[grauIndex] = false
local ex, ey = pewpew.entity_get_position(bossID)
local bubble = pewpewinternal.new_speech_bubble(ex, ey, "GRAUGHUGUHG")
local time = 45
pewpew.entity_set_update_callback(bubble, function(entity_id)
if (time > 0) then
time = time - 1
return
end
local x, y = pewpew.entity_get_position(bossID)
pewpew.entity_set_position(bubble, x, y)
pewpew.entity_destroy(entity_id)
end)
end
return waitState
end
local function runStaggerState(bossID)
RegulateSubEntities(bossID)
RegulatedBullets()
AnimateBoss(bossID)
JiggleBlocks(bossID)
local bossInfo = Bosses[bossID]
bossInfo[callbackIndex](bossID)
local difficulty = bossInfo[difficultyIndex]
for entityID, entityInfo in pairs(bossInfo[projectilesIndex]) do
local ex, ey = pewpew.entity_get_position(entityID)
local dx = entityInfo[dxIndex]
local dy = entityInfo[dyIndex]
if (bossInfo[livesIndex] < 1) then
dx = dx * 7fx/4fx
dy = dy * 7fx/4fx
end
pewpew.entity_set_position(entityID, ex + dx, ey + dy)
local newAngle = entityInfo[aIndex] + entityInfo[daIndex]
pewpew.customizable_entity_set_mesh_angle(entityID, newAngle, 0fx, 0fx, 1fx)
entityInfo[aIndex] = newAngle
end
local currentIter = bossInfo[iterationIndex]
if (currentIter <= #bossInfo[orderIndex]) then
if (bossInfo[livesIndex] < 1) then
ShootRandom(bossID)
end
if (bossInfo[explodeIndex] > 0) then
bossInfo[explodeIndex] = bossInfo[explodeIndex] - 1
else
local x, y = pewpew.entity_get_position(bossID)
pewpew.create_explosion(x, y, BOSS_STAGGER_COLOR, 1fx/4fx, 80)
bossInfo[explodeIndex] = 3
end
local entityID = bossInfo[orderIndex][currentIter]
while (bossInfo[subEntitiesIndex][entityID] == nil) do
currentIter = currentIter + 1
entityID = bossInfo[orderIndex][currentIter]
if (currentIter > #bossInfo[orderIndex]) then
bossInfo[iterationIndex] = currentIter
return staggerState
end
end
local entityInfo = bossInfo[subEntitiesIndex][entityID]
bossInfo[iterationIndex] = currentIter + 1
bossInfo[subEntitiesIndex][entityID] = nil
local bx, by = pewpew.entity_get_position(bossID)
local ex, ey = pewpew.entity_get_position(entityID)
local dx = ex - bx
local dy = ey - by
local angle = fmath.atan2(dy, dx)
angle = fmath.random_fixedpoint(0fx, fmath.tau())
local sin, cos = fmath.sincos(angle)
bossInfo[projectilesIndex][entityID] = {cos * projectileSpeed, sin * projectileSpeed, fmath.random_fixedpoint(-1fx/5fx, 1fx/5fx), 0fx}
local x,y = pewpew.entity_get_position(entityID)
if (bossInfo[livesIndex] < 1) then
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_1/boss/sounds.lua",5,x,y)
pewpew.customizable_entity_set_mesh_color(entityID,color.make_color(fmath.random_int(180, 255), fmath.random_int(150, 200), 50, fmath.random_int(120, 200)))
else
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_1/boss/sounds.lua",3,x,y)
end
return staggerState
end
if (bossInfo[projectilesWaitIndex] > 0) then
bossInfo[projectilesWaitIndex] = bossInfo[projectilesWaitIndex] - 1
return staggerState
end
ClearBlockProjectiles(bossID)
ClearBlockEntities(bossID)
if (bossInfo[livesIndex] < 1) then
if (bossInfo[shootAgainIndex]) then
bossInfo[shootAgainIndex] = false
SpawnBlockEntities(bossID)
return staggerState
end
local ex, ey = pewpew.entity_get_position(bossID)
local bubble = pewpewinternal.new_speech_bubble(ex, ey, "Do your worst...")
local time = 60
pewpew.entity_set_update_callback(bubble, function(entity_id)
if (time > 0) then
time = time - 1
return
end
local x, y = pewpew.entity_get_position(bossID)
pewpew.entity_set_position(bubble, x, y)
pewpew.entity_destroy(entity_id)
end)
return aboutDeadState
end
SpawnBlockEntities(bossID)
bossInfo[projectilesWaitIndex] = 60
bossInfo[hpIndex] = BOSS_HEALTH * (difficulty + 1)
bossInfo[livesIndex] = bossInfo[livesIndex] - 1
bossInfo[explodeIndex] = 3
return chaseState
end
local function runWaitState(bossID)
RegulateSubEntities(bossID)
AnimateBoss(bossID)
JiggleBlocks(bossID)
local bossInfo = Bosses[bossID]
bossInfo[callbackIndex](bossID)
if (bossInfo[projectilesWaitIndex] > 0) then
bossInfo[projectilesWaitIndex] = bossInfo[projectilesWaitIndex] - 1
return waitState
end
bossInfo[projectilesWaitIndex] = BOSS_WAIT_TIME
return staggerState
end
local function runAboutDeadState(bossID)
local bossInfo = Bosses[bossID]
bossInfo[callbackIndex](bossID)
AnimateBoss(bossID)
if (bossInfo[dieIndex]) then
return deadState
end
return aboutDeadState
end
local stateFunctions = {
runChaseState,
runStaggerState,
runDeadState,
runWaitState,
runAboutDeadState,
local function ProcessState(bossID)
local currentState = Bosses[bossID][stateIndex]
local newState = stateFunctions[currentState](bossID)
return newState
end
local function StateMachine(bossID)
local newState = ProcessState(bossID)
Bosses[bossID][stateIndex] = newState
end
local function bossCollisionCallback(bossID, playerIndex, playerID)
pewpew.add_damage_to_player_ship(playerID, 1)
end
local function bossWeaponCallback(bossID, playerIndex, weaponType)
local currentState = Bosses[bossID][stateIndex]
local x,y = pewpew.entity_get_position(bossID)
if (currentState == aboutDeadState) then
Bosses[bossID][dieIndex] = true
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_1/boss/sounds.lua",6,x,y)
return
end
if Bosses[bossID][stateIndex] == chaseState then
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_1/boss/sounds.lua",1,x,y)
else
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_1/boss/sounds.lua",2,x,y)
end
if (currentState == staggerState) then return true end
Bosses[bossID][hurtIndex] = 2
local newHP = Bosses[bossID][hpIndex] - 1
if (newHP >= 0) then
Bosses[bossID][hpIndex] = newHP
end
return true
end
local function InitBossEntity(bossID)
pewpew.customizable_entity_set_mesh(bossID, "/static/levels/world/prefabs/deviation_boss_1/boss/core.lua", 0)
local scale = 2fx
pewpew.customizable_entity_set_mesh_scale(bossID, scale)
pewpew.entity_set_radius(bossID, 15fx * scale)
pewpew.entity_set_update_callback(bossID, StateMachine)
pewpew.customizable_entity_set_player_collision_callback(bossID, bossCollisionCallback)
pewpew.customizable_entity_set_weapon_collision_callback(bossID, bossWeaponCallback)
pewpew.customizable_entity_set_position_interpolation(bossID, true)
end
function ShotgunBoss(x, y, playerID, difficulty, changeDensity, callback)
local bossID = pewpew.new_customizable_entity(x, y)
local bubble = pewpewinternal.new_speech_bubble(x, y, "You will DIE!!")
local time = 45
pewpew.entity_set_update_callback(bubble, function(entity_id)
local ex, ey = pewpew.entity_get_position(bossID)
pewpew.entity_set_position(bubble, ex, ey)
if (time > 0) then
time = time - 1
return
end
pewpew.entity_destroy(entity_id)
end)
local startingHealth = BOSS_HEALTH
Bosses[bossID] = {}
local bossInfo = Bosses[bossID]
bossInfo[hpIndex] = startingHealth * (difficulty + 1)
bossInfo[stateIndex] = chaseState
bossInfo[targetIndex] = playerID
bossInfo[subEntitiesIndex] = {}
bossInfo[projectilesIndex] = {}
bossInfo[projectilesWaitIndex] = BOSS_WAIT_TIME
bossInfo[livesIndex] = 2
bossInfo[animAngleIndex] = 0fx
bossInfo[animZIndex] = 0fx
bossInfo[hurtIndex] = 0
bossInfo[shootWaitIndex] = 30 * 5 / (difficulty + 1)
bossInfo[difficultyIndex] = difficulty
bossInfo[speedIndex] = bossSpeed + 1fx + (fmath.to_fixedpoint(difficulty)) / 2fx
bossInfo[densityIndex] = changeDensity
bossInfo[orderIndex] = {}
bossInfo[iterationIndex] = 1
bossInfo[explodeIndex] = 3
bossInfo[callbackIndex] = callback
bossInfo[shootAgainIndex] = true
bossInfo[deathThroeShootIndex] = 0
bossInfo[dieIndex] = false
bossInfo[grauIndex] = true
InitBossEntity(bossID)
SpawnBlockEntities(bossID)
return bossID
end
return ShotgunBossmeshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
meshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
require("/static/sounds/sound_parser.lua")
blockHit = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Hit%2Fhurt%204%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.05%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.03%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A237.34245903043163%2C%22frequencySweep%22%3A-300%2C%22frequencyDeltaSweep%22%3A-200%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A9%2C%22flangerOffsetSweep%22%3A8%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A5400%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
coreHit = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Hit%2Fhurt%2014%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.020259502326391177%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.12036708295034515%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1820.2968721520772%2C%22frequencySweep%22%3A-400%2C%22frequencyDeltaSweep%22%3A-300%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A-900%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
coreNoDamage = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Blip%2Fselect%201%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.05%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.01%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A41.31545242945529%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A65%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
shoot = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%206%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.07%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.06%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1820.2968721520772%2C%22frequencySweep%22%3A-1300%2C%22frequencyDeltaSweep%22%3A-800%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A159.5251039931768%2C%22vibratoFrequency%22%3A31.464796751584245%2C%22squareDuty%22%3A70%2C%22squareDutySweep%22%3A70%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
coreShoot = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%2010%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.09%2C%22sustainPunch%22%3A50%2C%22decay%22%3A0.09%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A118.98539711118184%2C%22frequencySweep%22%3A-92.36210677672284%2C%22frequencyDeltaSweep%22%3A1.617670537506441%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22tangent%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A1.6633894960377607%2C%22squareDuty%22%3A85%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A3%2C%22flangerOffsetSweep%22%3A4%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
bossDie = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Hit%2Fhurt%2053%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.5755832748642571%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.6182870537696039%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A243.4787730396517%2C%22frequencySweep%22%3A121.90652072209483%2C%22frequencyDeltaSweep%22%3A-400%2C%22repeatFrequency%22%3A3.1045212636459114%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22tangent%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A5%2C%22flangerOffsetSweep%22%3A6%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A-21900%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
blockHit,
coreHit,
coreNoDamage,
shoot,
coreShoot,
EditedSound(shoot, { frequency = 0.5 * shoot['frequency']}),
bossDie
}return {width = 128*9, height = 128*9}local constants = require("/static/levels/world/prefabs/deviation_boss_1/constants.lua")
local width = fmath.to_fixedpoint(constants.width)
local height = fmath.to_fixedpoint(constants.height)
local offset_x, offset_y = pewpewinternal.get_zone_offset()
local center_x = offset_x + width / 2fx
local center_y =  offset_y + height / 2fx
local background = pewpew.new_customizable_entity(center_x, center_y)
pewpew.customizable_entity_set_mesh(background, "/static/levels/world/prefabs/deviation_boss_1/background.lua", 0)
local boss_trigger = require("/static/levels/world/prefabs/deviation_boss_helper/boss_trigger.lua")
local ShotgunBoss = require("/static/levels/world/prefabs/deviation_boss_1/boss/boss.lua")
local time = 0
boss_trigger.new(0,offset_x, offset_y, width, height, function()
local x = center_x + 2fx * width / 4fx - 100fx
local y = center_y
local distance, ship_id = pewpew.get_nearest_player_ship(x,y)
local clamp = function(num, min, max)
if (num > max) then
return max
end
if (num < min) then
return min
end
return num
end
local away_from_boss = function(bossID)
local radius = fmath.random_fixedpoint(400fx, width / 2fx)
local angle = fmath.random_fixedpoint(0fx, fmath.tau())
local sin, cos = fmath.sincos(angle)
local ex, ey = pewpew.entity_get_position(bossID)
local px = ex + cos * radius
local py = ey + sin * radius
px = (px - offset_x) % width + offset_x
py = (py - offset_y) % height + offset_y
px = clamp(px, offset_x + 50fx, offset_x + width - 50fx)
py = clamp(py, offset_y + 50fx, offset_y + height - 50fx)
return px, py
end
local tick_callback = function(bossID)
time = time + 1
local config = pewpew.get_player_configuration(0)
if (time % (30 * 10) == 0) then
local px, py = away_from_boss(bossID)
pewpew.new_bonus(px, py, pewpew.BonusType.WEAPON, {cannon = pewpew.CannonType.SHOTGUN, frequency = pewpew.CannonFrequency.FREQ_5, weapon_duration = 30 * 13})
end
if (time % (30 * 15) == 0 and config.shield < 10) then
local px, py = away_from_boss(bossID)
pewpew.new_bonus(px, py, pewpew.BonusType.SHIELD, {box_duration = 30*60, number_of_shields = 3})
end
end
local bossID = ShotgunBoss(x, y, ship_id, pewpewinternal.get_settings().difficulty, true, tick_callback)
do
local x, y = away_from_boss(bossID)
pewpew.new_bonus(x, y, pewpew.BonusType.WEAPON, {cannon = pewpew.CannonType.SHOTGUN, frequency = pewpew.CannonFrequency.FREQ_5, weapon_duration = 30 * 13})
end
do
local x, y = away_from_boss(bossID)
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {box_duration = 30*60, number_of_shields = 2})
end
return bossID
end)
local constants = require("/static/levels/world/prefabs/deviation_boss_2/constants.lua")
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local w = constants.width * 0.5
local h = constants.height * 0.5
local m = helpers.new_mesh()
local f = helpers.add_line_to_mesh
local k = 147
local xf = w / k
local yf = h / k
local z1 = -0
local z2 = -3
local c1 = 0xffff0020
local c2 = 0xffff0040
for y = 0, k, 1 do
for x = 0, k, 1 do
if (x ~ y) % 9 == 0 then
local x2 = x * xf
local y2 = y * yf
local z = math.random(0,1)
local z3 = z1 + z
local z4 = z2 + z
f(m, {{x2,y2,z3},{x2,y2,z4}}, {c1, c2}, false)
f(m, {{-x2,-y2,z3},{-x2,-y2,z4}}, {c1, c2}, false)
if x ~= 0 and y ~= 0 then
f(m, {{-x2,y2,z3},{-x2,y2,z4}}, {c1, c2}, false)
f(m, {{x2,-y2,z3},{x2,-y2,z4}}, {c1, c2}, false)
end
end
end
end
meshes = {
m
local b = {}
b.new = function(x,y,spawn_pos_func)
local States = {
SPAWN = 1,
MY_TURN = 2,
ACTIVE = 3,
DYING = 4,
DEAD = 5,
local change_state = function(boss, new_state)
boss.state = new_state
boss.state_time = 0
end
local new_bubble = function(boss, text, duration)
if boss.speech_bubble ~= nil then
pewpew.entity_destroy(boss.speech_bubble)
end
local x,y = pewpew.entity_get_position(boss.id)
boss.speech_bubble = pewpewinternal.new_speech_bubble(x,y,text)
pewpew.entity_set_update_callback(boss.speech_bubble, function(e) duration = duration - 1 if duration <= 0 then pewpew.entity_destroy(e) boss.speech_bubble = nil
end end)
end
local new_laser_bonus = function()
local bx,by = spawn_pos_func()
pewpew.new_bonus(bx, by, pewpew.BonusType.WEAPON, {cannon = pewpew.CannonType.LASER, frequency = pewpew.CannonFrequency.FREQ_5, weapon_duration = 200, box_duration = 200})
end
local laser = require("/static/levels/world/prefabs/deviation_boss_2/laser_shot.lua")
local id = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(id, "/static/levels/world/prefabs/deviation_boss_2/boss_meshes.lua", 0)
pewpew.customizable_entity_set_position_interpolation(id, true)
pewpew.customizable_entity_set_mesh_color(id, 0xff0000ff)
pewpew.entity_set_radius(id, 40fx)
local boss = {}
boss.state_time = 0
boss.state = States.SPAWN
boss.angle = 0fx
boss.angle_change = 0.100fx
boss.id = id
boss.health = 90
boss.hit_frame = 0
boss.number_of_lasers = 1
boss.time_between_motherships = 30
local diff = pewpewinternal.get_settings().difficulty
if diff == 0 then
boss.time_between_motherships = 150
end
if diff == 1 then
boss.time_between_motherships = 70
end
boss.extra_meshes = {}
for i = 1,5 do
local id = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(id, "/static/levels/world/prefabs/deviation_boss_2/boss_meshes.lua", 0)
pewpew.customizable_entity_set_mesh_color(id, 0xff0000ff)
pewpew.customizable_entity_set_position_interpolation(id, true)
table.insert(boss.extra_meshes, id)
end
pewpew.entity_set_update_callback(id, function(id)
if boss.state == States.DEAD then
return
end
local x,y = pewpew.entity_get_position(boss.id)
boss.state_time = boss.state_time + 1
if boss.state == States.DYING then
pewpew.print("time: " .. boss.state_time)
if boss.state_time % 30 == 29 then
local sound_number = 6
if #boss.extra_meshes > 0 then
sound_number = 6 - #boss.extra_meshes
local head = table.remove(boss.extra_meshes, 1)
pewpew.customizable_entity_start_exploding(head, 34)
else
pewpew.customizable_entity_start_exploding(boss.id, 34)
change_state(boss, States.DEAD)
end
local bx,by = pewpew.entity_get_position(boss.id)
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_2/boss_sound.lua", sound_number, bx, by)
end
return
end
local v = {0.100fx, 0.111fx, 0.133fx, 0.144fx, 0.77fx}
local ang = {0fx, 1fx, 2fx,   1fx, 2fx, 0fx,   2fx, 0fx, 1fx,   1fx, 1fx, 0fx,  -1fx, -3fx, 2fx}
for i = 1,#boss.extra_meshes do
pewpew.customizable_entity_add_rotation_to_mesh(boss.extra_meshes[i], v[i] *  4fx, ang[i * 3 - 2], ang[i * 3 - 1 ], ang[i * 3])
end
if boss.state == States.SPAWN then
if boss.state_time == 10 then
new_bubble(boss, "Show me what you got", 60)
end
if boss.state_time % 200 == 30 then
local bx,by = spawn_pos_func()
new_laser_bonus()
end
if boss.hit_frame > 0 then
change_state(boss, States.MY_TURN)
end
end
if boss.state == States.MY_TURN then
if boss.state_time == 15 then
new_bubble(boss, "My turn", 40)
end
if boss.state_time == 30 then
change_state(boss, States.ACTIVE)
end
end
local move_toward_player = false
if boss.state == States.ACTIVE then
move_toward_player = true
if boss.state_time % 100 == 30 then
local bx,by = spawn_pos_func()
new_laser_bonus()
end
if boss.state_time % boss.time_between_motherships == 20 then
local ex, ey = spawn_pos_func()
local ah = require("/static/levels/helpers/angle_helpers.lua")
pewpew.new_super_mothership(ex, ey, pewpew.MothershipType.THREE_CORNERS, ah.random_angle())
end
if boss.state_time % 200 == 90 then
local ex, ey = spawn_pos_func()
pewpew.new_bonus(ex, ey, pewpew.BonusType.SPEED, {speed_factor = 1.1500fx, speed_duration = 130})
end
if boss.state_time % 2 == 0 then
local d_angle = 0fx
for i=1,boss.number_of_lasers do
laser(x,y,boss.angle + d_angle)
d_angle = d_angle + fmath.tau() / 8
end
end
end
if boss.hit_frame > 0 then
boss.hit_frame = boss.hit_frame - 1
if boss.hit_frame == 0 then
pewpew.customizable_entity_set_mesh_color(boss.id, 0xff0000ff)
for i = 1,#boss.extra_meshes do
pewpew.customizable_entity_set_mesh_color(boss.extra_meshes[i], 0xff0000ff)
end
end
end
if move_toward_player == true then
local square_distance, ship_id = pewpew.get_nearest_player_ship(x,y)
if ship_id ~= -1 and square_distance > 100fx then
local ship_x, ship_y = pewpew.entity_get_position(ship_id)
local dx = ship_x - x
local dy = ship_y - y
local factor = 2fx / fmath.sqrt(square_distance)
if boss.number_of_lasers > 5 then
factor = factor / 2fx
end
if boss.number_of_lasers > 7 then
factor = 0fx
end
dx = dx * factor
dy = dy * factor
x = x + dx
y = y + dy
pewpew.entity_set_position(boss.id, x, y)
if boss.speech_bubble ~= nil then
pewpew.entity_set_position(boss.speech_bubble, x, y)
end
for i = 1,#boss.extra_meshes do
pewpew.entity_set_position(boss.extra_meshes[i], x, y)
end
end
boss.angle = boss.angle + boss.angle_change
end
pewpew.customizable_entity_set_mesh_angle(boss.id, boss.angle, 0fx, 0fx, 1fx)
end)
pewpew.customizable_entity_set_weapon_collision_callback(id, function(entity_id, player_index, weapon_type)
boss.health = boss.health - 1
boss.hit_frame = 3
pewpew.customizable_entity_set_mesh_color(entity_id, 0x00ffffff)
for i = 1,#boss.extra_meshes do
pewpew.customizable_entity_set_mesh_color(boss.extra_meshes[i], 0x00ffffff)
end
local old_number_of_lasers= boss.number_of_lasers
boss.number_of_lasers = 1 + (90 - boss.health) // 10
if old_number_of_lasers ~= boss.number_of_lasers then
local bx,by = pewpew.entity_get_position(boss.id)
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_2/boss_sound.lua", 0, bx, by)
for i=2fx,4fx,1fx do
pewpew.create_explosion(bx, by, 0xff0000ff, i, 50)
pewpew.create_explosion(bx, by, 0x00ffffff, i, 50)
end
end
if boss.number_of_lasers < 6 then
boss.angle_change = 0.100fx - boss.number_of_lasers * 0.10fx
end
if boss.health == 0 then
pewpew.customizable_entity_set_weapon_collision_callback(id, nil)
change_state(boss, States.DYING)
end
return true
end)
pewpew.customizable_entity_set_player_collision_callback(id, function(e, pi, ship)
pewpew.add_damage_to_player_ship(ship, 1)
end)
return id
end
return blocal mh = require("/static/graphics/helpers/mesh_helpers.lua")
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local m = mh.new_mesh()
mh.add_vertical_cylinder_to_mesh(m, {0,0,50}, 40, 8, 4, 0xffffffff)
local mat = geometry.get_rotation_matrix(3.1415 / 2, 0, 1, 0)
m.vertexes = geometry.apply_matrix_transformation_to_vertexes(mat, m.vertexes)
local angle = 3.14159265359 / 4
for i = 1, 3 do
local clone = mh.clone_mesh(m)
local mat = geometry.get_rotation_matrix(angle, 0, 0, 1)
clone.vertexes = geometry.apply_matrix_transformation_to_vertexes(mat, clone.vertexes)
mh.append_mesh(m, clone)
angle = angle * 2
end
meshes = {m}require("/static/sounds/sound_parser.lua")
local s = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2075%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.025816740793226822%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.766707473654231%2C%22tremoloDepth%22%3A13%2C%22tremoloFrequency%22%3A208%2C%22frequency%22%3A3100%2C%22frequencySweep%22%3A46.86913207750721%2C%22frequencyDeltaSweep%22%3A-2839.5059376470153%2C%22repeatFrequency%22%3A22.818764838178716%2C%22frequencyJump1Onset%22%3A85%2C%22frequencyJump1Amount%22%3A95%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A430%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A10000%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A5600%2C%22highPassCutoffSweep%22%3A9400%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
local final_explosion = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2075%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.025816740793226822%2C%22sustain%22%3A0.36577133272320816%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.766707473654231%2C%22tremoloDepth%22%3A13%2C%22tremoloFrequency%22%3A208%2C%22frequency%22%3A456.18796929700534%2C%22frequencySweep%22%3A46.86913207750721%2C%22frequencyDeltaSweep%22%3A-2839.5059376470153%2C%22repeatFrequency%22%3A22.818764838178716%2C%22frequencyJump1Onset%22%3A85%2C%22frequencyJump1Amount%22%3A95%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A430%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A10000%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A5600%2C%22highPassCutoffSweep%22%3A9400%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
s,
final_explosion,
EditedSound(final_explosion, { frequency = 0.9 * final_explosion['frequency']}),
EditedSound(final_explosion, { frequency = 0.8 * final_explosion['frequency']}),
EditedSound(final_explosion, { frequency = 0.7 * final_explosion['frequency']}),
EditedSound(final_explosion, { frequency = 0.6 * final_explosion['frequency']}),
EditedSound(final_explosion, { frequency = 0.5 * final_explosion['frequency']}),
return {width = 128*7, height = 128*7}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
function makeMesh(y1, y2)
local m = mh.new_mesh()
local i = 0
for a = y1,y2,2 do
table.insert(m.vertexes, {80,a})
table.insert(m.vertexes, {120,a})
table.insert(m.vertexes, {1000,a})
table.insert(m.vertexes, {2000,a})
table.insert(m.vertexes, {3000,a})
table.insert(m.colors, 0xff000000)
table.insert(m.colors, 0xff0000ff)
table.insert(m.colors, 0xff0000ff)
table.insert(m.colors, 0xff0000ff)
table.insert(m.colors, 0xfff00f00)
table.insert(m.segments, {i, i+1, i+2, i+3,i+4})
i = i + 5
end
return m
end
function makeExplodingMesh(x1,x2)
local m = mh.new_mesh()
local vertexes = {}
local colors = {}
for x=x1,x2,15 do
table.insert(vertexes, {x,0})
table.insert(colors, 0xff0000ff)
end
mh.add_line_to_mesh(m, vertexes, colors, false)
return m
end
meshes = {makeMesh(-2,2),makeMesh(-6,6), makeExplodingMesh(140,3000),makeExplodingMesh(140,3000),makeExplodingMesh(140,3000),makeExplodingMesh(140,3000)}
local new_laser = function(x,y,angle)
local id = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh(id, "/static/levels/world/prefabs/deviation_boss_2/laser_meshes.lua", 0)
pewpew.customizable_entity_set_mesh_angle(id, angle, 0fx, 0fx, 1fx)
pewpew.customizable_entity_skip_mesh_attributes_interpolation(id)
pewpew.customizable_entity_start_spawning(id, 0)
local laser = {}
laser.id = id
laser.time = 0
laser.hit = false
pewpew.entity_set_update_callback(id, function()
laser.time = laser.time + 1
if laser.time > 2 and laser.time < 7 and laser.hit == false then
local ships = pewpewinternal.get_player_ships()
local sin,cos = fmath.sincos(angle)
local norm_x = -sin
local norm_y = cos
for i = 1,#ships do
local x2,y2 = pewpew.entity_get_position(ships[i])
local dx = x2 - x
local dy = y2 - y
local proj = (norm_x * dx) + (norm_y * dy);
if proj > -10fx and proj < 10fx then
local proj2 = (cos * dx) + (sin * dy)
if proj2 > 0fx then
pewpew.add_damage_to_player_ship(ships[i], 1)
laser.hit = true
end
end
end
end
if laser.time == 6 then
pewpew.customizable_entity_set_mesh(id, "/static/levels/world/prefabs/deviation_boss_2/laser_meshes.lua", 1)
end
if laser.time == 7 then
pewpew.customizable_entity_set_mesh(id, "/static/levels/world/prefabs/deviation_boss_2/laser_meshes.lua", 2 + fmath.random_int(0, 3))
pewpew.customizable_entity_set_mesh_scale(id, 0.2000fx)
pewpew.customizable_entity_start_exploding(laser.id, 20)
pewpew.entity_set_update_callback(laser.id, nil)
end
end
end
return new_laserlocal constants = require("/static/levels/world/prefabs/deviation_boss_2/constants.lua")
local width = fmath.to_fixedpoint(constants.width)
local height = fmath.to_fixedpoint(constants.height)
local offset_x, offset_y = pewpewinternal.get_zone_offset()
local center_x = offset_x + width / 2fx
local center_y =  offset_y + height / 2fx
local background = pewpew.new_customizable_entity(center_x, center_y)
pewpew.customizable_entity_set_mesh(background, "/static/levels/world/prefabs/deviation_boss_2/background.lua", 0)
local boss_trigger = require("/static/levels/world/prefabs/deviation_boss_helper/boss_trigger.lua")
local boss = require("/static/levels/world/prefabs/deviation_boss_2/boss.lua")
boss_trigger.new(1,offset_x, offset_y, width, height, function()
local pos_spaw = function()
return fmath.random_fixedpoint(offset_x + 50fx, offset_x + width - 50fx), fmath.random_fixedpoint(offset_y + 50fx, offset_y + height - 50fx)
end
return boss.new(offset_x + width / 2fx, offset_y + height / 2fx - 100fx, pos_spaw)
end)
local constants = require("/static/levels/world/prefabs/deviation_boss_3/constants.lua")
local geometry = require("/static/levels/helpers/mesh_geometry_transformation_helpers.lua")
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local mace = require("/static/graphics/weapon/mace_helpers.lua")
local w = constants.width / 2
local h = constants.height / 2
local diag = w*w + h*h
local alpha = 20
local possible_color = {0xff000000, 0xff404000, 0xff800000, 0xff008000}
local possible_colors = {}
local number_of_teeth = 10
for j=1,#possible_color do
local colors = {}
local color = possible_color[j]
color = color + alpha
for i = 1,number_of_teeth * 2 do
table.insert(colors, color)
end
table.insert(possible_colors, colors)
end
function createSawMesh(k)
local mesh = mh.new_mesh()
local vertex_count, compute = mace.getCircularBladeComputeFunction(20, number_of_teeth, 7, 0.1 * k)
mh.add_computed_segments_to_mesh(mesh, vertex_count, compute, true)
for i=1,#mesh.vertexes do
mesh.vertexes[i][3] = 0
end
return mesh
end
local saws = {}
for i=1,5 do
table.insert(saws, createSawMesh(i))
end
meshes = {}
for k = 1,3 do
local m = mh.new_mesh()
for j = 0,400 do
local r = math.random(0,diag)
local r2 = math.sqrt(r)
local a = math.random() * 6.285
local sin,cos = math.sincos(a)
local x = sin * r2
local y = cos * r2
local saw2 = mh.clone_mesh(saws[math.random(#saws)])
saw2.colors = possible_colors[math.random(3)]
local scale = math.sqrt(x*x + y*y) / 3000
geometry.scale_and_translate_in_place(saw2.vertexes, scale, x, y, -math.random(0,1000))
mh.append_mesh(m, saw2)
end
table.insert(meshes, m)
end
meshes={{vertexes={{-0.129,-2.907,-16.313},{5.845,2.032,13.376},{-8.366,-14.028,-0.916},
segments={{39,16},{3,40},{40,15},{4,41},{41,7},{5,42},{42,18},{6,43},
{15,34},{34,9},{16,35},{35,21},{19,36},{36,20},{0,37},{37,18},{1,38},{38,20},{2,39}}}}local radius = 20
meshes = {
vertexes = {},
colors = 0xffffffff,
segments = {{}}
vertexes = {},
colors = 0xffffffff,
segments = {{}}
vertexes = {},
colors = 0xffffffff,
segments = {{}}
vertexes = {},
colors = 0xffffffff,
segments = {{}}
local tau = math.pi * 2
local count = 6
for i = 1, count do
local angle = tau / count * i
local cos = math.cos(angle)
local sin = math.sin(angle)
for j = 1, 4 do
table.insert(meshes[j].vertexes, {cos * radius, sin * radius})
end
end
for i = 0, count - 1 do
for j = 1, 4 do
table.insert(meshes[j].segments[1], i)
end
end
for j = 1, 4 do
table.insert(meshes[j].segments[1], 0)
end
local BOSS_COLOR = 0xcc61aaff
local BOSS_HURT_COLOR = 0xff2311ff
local BOSS_STAGGER_COLOR = 0x43ffaaff
local RING_RADIUS = 100fx
local BOSS_MAX_HEALTH = 20
local color = require("/static/levels/world/prefabs/deviation_boss_3/boss/color_helpers.lua")
Bosses = {}
local EntityBossMapping = {}
local EntityChildMapping = {}
local ChomperBossMapping = {}
EnemyBullets = {}
local hpIndex = 1
local stateIndex = 2
local targetIndex = 3
local livesIndex = 4
local animAngleIndex = 5
local animZIndex = 6
local hurtIndex = 7
local difficultyIndex = 8
local childrenIndex = 9
local chomperIndex = 10
local meshesIndex = 11
local meshesAngleIndex = 12
local meshesAngle2Index = 13
local hitDebounce = 14
local createDebounce = 15
local innerCoreAngleIndex = 16
local callbackIndex = 17
local isCreateChomperIndex = 19
local blastCountIndex = 20
local makeMacesIndex = 21
local toDieIndex = 22
local subChildrenIndex = 1
local rotationIndex = 2
local rotationSpeedIndex = 3
local wallsIndex = 4
local emptyAngleIndex = 5
local subHurtIndex = 1
local angleOffsetIndex = 2
local chompDistanceIndex = 1
local chompAngleIndex = 2
local chompSpeedIndex = 3
local chompPiecesIndex = 4
local chompDebounceIndex = 5
local chompLineIndex = 6
local littleChompIDIndex = 1
local littleChompSpeedIndex = 2
local littleChompAngleOffsetIndex = 3
local wallPoint1Index = 1
local wallPoint2Index = 2
local wallEntityIndex = 3
local coreOffsetIndex = 1
local chaseState = 1
local staggerState = 2
local deadState = 3
local waitState = 4
local bossSpeed = BOSS_SPEED
local projectileSpeed = BLOCK_SPEED
local ChomperConfigurations = {
0fx,
165fx,
fmath.tau() / 120fx,
-1fx
fmath.tau()/3fx,
75fx,
fmath.tau() / 90fx,
1fx
fmath.tau()/9fx,
375fx,
fmath.tau() / 150fx,
1fx
-fmath.tau()/9fx,
275fx,
fmath.tau() / 90fx,
-1fx
0fx,
165fx,
fmath.tau() / 120fx,
-1fx
-fmath.tau()/3fx,
75fx,
fmath.tau() / 90fx,
1fx
fmath.tau()/9fx,
325fx,
fmath.tau() / 150fx,
1fx
-fmath.tau()/9fx,
275fx,
fmath.tau() / 90fx,
-1fx
fmath.tau()/2fx,
175fx,
fmath.tau() / 90fx,
1fx
0fx,
165fx,
fmath.tau() / 120fx,
-1fx
-fmath.tau()/3fx,
75fx,
fmath.tau() / 90fx,
1fx
fmath.tau()/9fx,
325fx,
fmath.tau() / 150fx,
1fx
-fmath.tau()/9fx,
275fx,
fmath.tau() / 90fx,
-1fx
fmath.tau()/2fx,
175fx,
fmath.tau() / 90fx,
1fx
fmath.tau()/9fx,
475fx,
fmath.tau() / 70fx,
1fx
local function ScaleHPWithDifficulty(hp, difficulty)
return hp + BOSS_MAX_HEALTH / 2 * (difficulty + 1) + 1
end
local function ParentIDFromSubChild(subChildID)
return EntityChildMapping[subChildID]
end
local function BossIDFromChild(childID)
return EntityBossMapping[childID]
end
local function BossIDFromSubChild(subChildID)
return EntityBossMapping[ParentIDFromSubChild(subChildID)]
end
local function BossInfoFromChild(childID)
return Bosses[BossIDFromChild(childID)]
end
local function ParentInfoFromSubChild(subChildID)
return Bosses[BossIDFromSubChild(subChildID)][childrenIndex][ParentIDFromSubChild(subChildID)]
end
local function BossInfoFromSubChild(subChildID)
return Bosses[BossIDFromSubChild(subChildID)]
end
local function RegulateChildren(bossID)
local BossInfo = Bosses[bossID]
local MoreThanZero = false
for entityID, entityInfo in pairs(BossInfo[childrenIndex]) do
MoreThanZero = true
if not pewpew.entity_get_is_alive(entityID) then
BossInfo[childrenIndex][entityID] = nil
end
end
return MoreThanZero
end
local function MoveChompers(bossID)
local bossInfo = Bosses[bossID]
local chomperInfos = bossInfo[chomperIndex]
if (not chomperInfos) then
return
end
for chomperID, chomperInfo in pairs(chomperInfos) do
if (chomperInfo[chompDebounceIndex] > 0) then
chomperInfo[chompDebounceIndex] = chomperInfo[chompDebounceIndex] - 1
end
local angle = chomperInfo[chompAngleIndex]
angle = angle + -1fx * chomperInfo[chompSpeedIndex]
chomperInfo[chompAngleIndex] = angle
pewpew.customizable_entity_set_mesh_angle(chomperInfo[chompLineIndex], angle, 0fx, 0fx, 1fx)
local bx, by = pewpew.entity_get_position(bossID)
local sin, cos = fmath.sincos(angle)
local cx = cos * chomperInfo[chompDistanceIndex] + bx
local cy = sin * chomperInfo[chompDistanceIndex] + by
pewpew.entity_set_position(chomperID, cx, cy)
if (chomperInfo[chompSpeedIndex] < 0fx) then
angle = angle - fmath.tau()/4fx
else
angle = angle + fmath.tau()/4fx
end
for index, info in pairs(chomperInfo[chompPiecesIndex]) do
local ID = info[1]
local multiplier = info[2]
local littleAngle = info[littleChompAngleOffsetIndex]
littleAngle = littleAngle + chomperInfo[chompSpeedIndex] * multiplier
info[littleChompAngleOffsetIndex] = littleAngle
if (chomperInfo[chompSpeedIndex] < 0fx) then
littleAngle = -littleAngle
end
pewpew.customizable_entity_set_mesh_angle(ID, littleAngle, 0fx, 1fx, 0fx)
pewpew.customizable_entity_add_rotation_to_mesh(ID,
angle,
0fx, 0fx, 1fx)
pewpew.entity_set_position(ID, cx, cy)
end
end
end
local function ActivateChompers(bossID, isActive)
local bossInfo = Bosses[bossID]
local chomperInfos = bossInfo[chomperIndex]
for chomperID, chomperInfo in pairs(chomperInfos) do
for index, info in pairs(chomperInfo[chompPiecesIndex]) do
local ID = info[1]
local multiplier = info[2]
if (isActive) then
pewpew.customizable_entity_set_mesh_color(ID, 0xf56042ff)
else
pewpew.customizable_entity_start_exploding(ID, 30)
pewpew.customizable_entity_start_exploding(chomperInfo[chompLineIndex], 15)
end
end
if (not isActive) then
pewpew.customizable_entity_start_exploding(chomperID, 30)
end
end
bossInfo[chomperIndex] = {}
end
local function AnimateCore(bossID)
local bossInfo = Bosses[bossID]
local meshesInfos = bossInfo[meshesIndex]
local angle = bossInfo[meshesAngleIndex]
local speed = fmath.tau()/150fx
angle = angle + fmath.tau()/30fx
bossInfo[meshesAngleIndex] = angle
if (bossInfo[stateIndex] == deadState) then
bossInfo[innerCoreAngleIndex] = bossInfo[innerCoreAngleIndex] - fmath.tau() / 120fx
else
bossInfo[innerCoreAngleIndex] = bossInfo[innerCoreAngleIndex] - fmath.tau() / 60fx
end
pewpew.customizable_entity_set_mesh_angle(bossID, fmath.tau()/8fx, 1fx, 1fx, 0fx)
pewpew.customizable_entity_add_rotation_to_mesh(bossID, bossInfo[innerCoreAngleIndex], 0fx, 0fx, 1fx)
for meshesID, meshesInfo in pairs(meshesInfos) do
local multiplier = 1fx/2fx
angle = angle + fmath.tau()/4fx
local bx, by = pewpew.entity_get_position(bossID)
local littleAngle = bossInfo[meshesAngle2Index]
littleAngle = littleAngle + speed * multiplier
bossInfo[meshesAngle2Index] = littleAngle
pewpew.customizable_entity_set_mesh_angle(meshesID, littleAngle + meshesInfo[coreOffsetIndex], 0fx, 1fx, 0fx)
pewpew.customizable_entity_add_rotation_to_mesh(meshesID,
angle,
0fx, 0fx, 1fx)
if (bossInfo[isCreateChomperIndex]) then
if (bossInfo[hitDebounce] > 1) then
local fxp = fmath.to_fixedpoint(bossInfo[hitDebounce]) / 15fx * 2fx
local sin, cos = fmath.sincos(fxp * fmath.tau())
sin = sin * sin * sin
pewpew.customizable_entity_set_mesh_scale(meshesID, 5fx - sin * 3fx)
else
bossInfo[isCreateChomperIndex] = false
end
else
pewpew.customizable_entity_set_mesh_scale(meshesID, 5fx)
end
if (bossInfo[hitDebounce] > 0) then
pewpew.customizable_entity_set_mesh_color(meshesID, 0xbb2244ff)
else
pewpew.customizable_entity_set_mesh_color(meshesID, 0x2288aaff)
end
end
end
local function BulletWallCollision(entityID, wall_normal_x, wall_normal_y)
pewpew.customizable_entity_start_exploding(entityID, 15)
pewpew.customizable_entity_configure_wall_collision(entityID, nil)
pewpew.customizable_entity_set_player_collision_callback(entityID, nil)
end
local function BulletPlayerCollision(entityID, playerIndex, playerID)
pewpew.add_damage_to_player_ship(playerID, 1)
pewpew.customizable_entity_start_exploding(entityID, 15)
pewpew.customizable_entity_configure_wall_collision(entityID, nil)
pewpew.customizable_entity_set_player_collision_callback(entityID, nil)
end
local function BulletTickCallback(entityID)
local bulletSpeed = 7fx
local x,y = pewpew.entity_get_position(entityID)
local sin, cos = fmath.sincos(EnemyBullets[entityID][2])
local bossID = EnemyBullets[entityID][1]
local bossInfo = Bosses[bossID]
if (pewpew.entity_get_is_started_to_be_destroyed(bossID)) then
pewpew.customizable_entity_start_exploding(entityID, 30)
return
end
local angSpeed = EnemyBullets[entityID][4]
EnemyBullets[entityID][3] = EnemyBullets[entityID][3] + angSpeed
local ang = EnemyBullets[entityID][3]
local angle = EnemyBullets[entityID][2]
pewpew.entity_set_position(entityID, x + cos * bulletSpeed, y + sin * bulletSpeed)
pewpew.customizable_entity_set_mesh_angle(entityID, ang, 1fx, 0fx, 0fx)
pewpew.customizable_entity_add_rotation_to_mesh(entityID, angle, 0fx, 0fx, 1fx)
end
local function ShootBullet(bossID, x, y, angle)
local entityID = pewpew.new_customizable_entity(x, y)
local rotationSpeed = fmath.random_fixedpoint(fmath.tau() / 60fx,fmath.tau() / 15fx)
EnemyBullets[entityID] = {bossID, angle, 0fx, fmath.random_fixedpoint(-rotationSpeed, rotationSpeed)}
pewpew.entity_set_radius(entityID, 20fx)
pewpew.customizable_entity_set_mesh_scale(entityID, 5fx/4fx)
pewpew.customizable_entity_set_position_interpolation(entityID, true)
pewpew.customizable_entity_configure_wall_collision(entityID, true, BulletWallCollision)
pewpew.customizable_entity_set_player_collision_callback(entityID, BulletPlayerCollision)
pewpew.entity_set_update_callback(entityID, BulletTickCallback)
pewpew.customizable_entity_set_mesh(entityID, "/static/levels/world/prefabs/deviation_boss_3/boss/bullet.lua", 0)
pewpew.customizable_entity_set_mesh_angle(entityID, angle, 0fx, 0fx, 1fx)
pewpew.customizable_entity_set_mesh_scale(entityID, 2fx/3fx)
pewpew.customizable_entity_set_mesh_color(entityID, 0xbb2244ff)
pewpew.customizable_entity_start_spawning(entityID, 0)
end
local function ShootBlast(bossID)
local x, y = pewpew.entity_get_position(bossID)
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_3/boss/sounds.lua", 3, x, y)
local tau = fmath.tau()
local count = 18fx
local step = tau / count
for angle = step, tau, step do
ShootBullet(bossID, x, y, angle)
end
end
local function chomperCollisionCallback(entityID, playerIndex, playerID)
local bossID = ChomperBossMapping[entityID]
local bossInfo = Bosses[bossID]
local debounce = bossInfo[chomperIndex][entityID][chompDebounceIndex]
if (debounce <= 0) then
bossInfo[chomperIndex][entityID][chompDebounceIndex] = 60
pewpew.add_damage_to_player_ship(playerID, 1)
end
end
local function InitChomper(entityID, makeSuper)
pewpew.customizable_entity_set_player_collision_callback(entityID, chomperCollisionCallback)
pewpew.customizable_entity_start_spawning(entityID, 45)
pewpew.entity_set_radius(entityID, 75fx)
if (makeSuper) then
pewpew.entity_set_radius(entityID, 150fx)
end
end
local function CreateChompers(bossID, startAngle, distance, speed, direction, makeSuperSound, makeSuper)
local count = 4fx
local bx, by = pewpew.entity_get_position(bossID)
if (makeSuperSound) then
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_3/boss/sounds.lua",4,bx,by)
else
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_3/boss/sounds.lua",2,bx,by)
end
local chomper = pewpew.new_customizable_entity(bx,by)
InitChomper(chomper, makeSuper)
ChomperBossMapping[chomper] = bossID
local Line = pewpew.new_customizable_entity(bx,by)
pewpew.customizable_entity_set_mesh(Line, "/static/levels/world/prefabs/deviation_boss_3/boss/line.lua",0)
pewpew.customizable_entity_set_mesh_color(Line, 0xf56042ff)
pewpew.customizable_entity_set_mesh_scale(Line, distance)
local bossInfo = Bosses[bossID]
bossInfo[chomperIndex][chomper] = {}
local chomperInfo = bossInfo[chomperIndex][chomper]
chomperInfo[chompPiecesIndex] = {}
chomperInfo[chompAngleIndex] = startAngle
chomperInfo[chompDistanceIndex] = distance
chomperInfo[chompSpeedIndex] = speed * direction
chomperInfo[chompDebounceIndex] = 0
chomperInfo[chompLineIndex] = Line
local littleChompInfo = chomperInfo[chompPiecesIndex]
local superSpeed = -4fx
local bigSpeed = -2fx
local smallSpeed = -2fx/2fx
local spawnTime = 45
for angle = fmath.tau()/count, fmath.tau(), fmath.tau()/count do
local sx, sy = pewpew.entity_get_position(bossID)
local chomp = pewpew.new_customizable_entity(sx, sy)
pewpew.customizable_entity_add_rotation_to_mesh(chomp, angle/count, 0fx, 1fx, 0fx)
pewpew.customizable_entity_set_mesh(chomp, "/static/levels/world/prefabs/deviation_boss_3/boss/chomp.lua", 0)
pewpew.customizable_entity_set_mesh_scale(chomp, 2fx)
pewpew.customizable_entity_set_mesh_color(chomp, 0xf56042ff)
pewpew.customizable_entity_set_position_interpolation(chomp, true)
pewpew.customizable_entity_start_spawning(chomp, spawnTime)
table.insert(littleChompInfo, {chomp, bigSpeed, angle/count})
end
for angle = fmath.tau()/count, fmath.tau(), fmath.tau()/count do
local sx, sy = pewpew.entity_get_position(bossID)
local chomp = pewpew.new_customizable_entity(sx, sy)
pewpew.customizable_entity_add_rotation_to_mesh(chomp, angle/count, 0fx, 1fx, 0fx)
pewpew.customizable_entity_set_mesh(chomp, "/static/levels/world/prefabs/deviation_boss_3/boss/chomp.lua", 0)
pewpew.customizable_entity_set_mesh_scale(chomp, 1fx)
pewpew.customizable_entity_set_mesh_color(chomp, 0xf56042ff)
pewpew.customizable_entity_set_position_interpolation(chomp, true)
pewpew.customizable_entity_start_spawning(chomp, spawnTime)
table.insert(littleChompInfo, {chomp, smallSpeed, angle/count})
end
if (makeSuper) then
for angle = fmath.tau()/count, fmath.tau(), fmath.tau()/count do
local sx, sy = pewpew.entity_get_position(bossID)
local chomp = pewpew.new_customizable_entity(sx, sy)
pewpew.customizable_entity_add_rotation_to_mesh(chomp, angle/count, 0fx, 1fx, 0fx)
pewpew.customizable_entity_set_mesh(chomp, "/static/levels/world/prefabs/deviation_boss_3/boss/chomp.lua", 0)
pewpew.customizable_entity_set_mesh_scale(chomp, 4fx)
pewpew.customizable_entity_set_mesh_color(chomp, 0xf56042ff)
pewpew.customizable_entity_set_position_interpolation(chomp, true)
pewpew.customizable_entity_start_spawning(chomp, spawnTime)
table.insert(littleChompInfo, {chomp, superSpeed, angle/count})
end
end
end
local function runDeadState(bossID)
local bossInfo = Bosses[bossID]
AnimateCore(bossID)
if (not bossInfo[toDieIndex]) then
return deadState
end
local x, y = pewpew.entity_get_position(bossID)
pewpew.create_explosion(x, y, 0x22ff88ff, 2fx, 100)
pewpew.customizable_entity_start_exploding(bossID, 60)
pewpew.customizable_entity_set_player_collision_callback(bossID, nil)
pewpew.customizable_entity_set_weapon_collision_callback(bossID, nil)
pewpew.entity_set_update_callback(bossID, nil)
local ChomperInfos = bossInfo[chomperIndex]
local meshesInfos = bossInfo[meshesIndex]
if (not meshesInfos) then return deadState end
for meshesID, meshesInfo in pairs(meshesInfos) do
pewpew.customizable_entity_start_exploding(meshesID, 30)
end
bossInfo[meshesIndex] = nil
return deadState
end
local function runChaseState(bossID)
local bossInfo = Bosses[bossID]
local difficulty = bossInfo[difficultyIndex]
if (bossInfo[hpIndex] < ScaleHPWithDifficulty(BOSS_MAX_HEALTH, difficulty)) then
bossInfo[callbackIndex](true)
end
RegulateChildren(bossID)
MoveChompers(bossID)
AnimateCore(bossID)
if bossInfo[hitDebounce] > 0 then
bossInfo[hitDebounce] = bossInfo[hitDebounce] - 1
end
if (bossInfo[hpIndex] <= 0) then
if (childCallback) then
childCallback(bossID)
end
ActivateChompers(bossID, false)
return staggerState
end
return chaseState
end
local function runStaggerState(bossID)
local bossInfo = Bosses[bossID]
local difficulty = bossInfo[difficultyIndex]
bossInfo[callbackIndex](false)
MoveChompers(bossID)
AnimateCore(bossID)
local HasChildren = RegulateChildren(bossID)
while (bossInfo[blastCountIndex] > 0) do
bossInfo[blastCountIndex] = bossInfo[blastCountIndex] - 1
for meshesID, meshesInfo in pairs(bossInfo[meshesIndex]) do
pewpew.customizable_entity_start_exploding(meshesID, 30)
bossInfo[meshesIndex][meshesID] = nil
ShootBlast(bossID)
if (bossInfo[makeMacesIndex]) then
local ex, ey = pewpew.entity_get_position(bossID)
local bubble = pewpewinternal.new_speech_bubble(ex, ey, "I can not LOSE!")
local time = 45
pewpew.entity_set_update_callback(bubble, function(entity_id)
if (time > 0) then
time = time - 1
return
end
local x, y = pewpew.entity_get_position(bossID)
pewpew.entity_set_position(bubble, x, y)
pewpew.entity_destroy(entity_id)
end)
bossInfo[makeMacesIndex] = false
local angle = fmath.random_fixedpoint(0fx, fmath.tau())
local speed = difficulty == 0 and fmath.tau()/(30fx * 10fx) or fmath.tau()/(30fx * 7fx)
CreateChompers(bossID, angle, 450fx, fmath.tau()/(30fx * 10fx), 1fx, true, true)
if (difficulty >= 1) then
CreateChompers(bossID, angle, 150fx, fmath.tau()/(30fx * 10fx), 1fx, true, true)
end
if (difficulty >= 2) then
CreateChompers(bossID, angle, 450fx, fmath.tau()/(30fx * 10fx), -1fx, true, true)
end
end
break
end
end
if (not HasChildren) then
ActivateChompers(bossID, false)
pewpew.customizable_entity_set_player_collision_callback(bossID, nil)
pewpew.entity_set_radius(bossID, 50fx)
local ex, ey = pewpew.entity_get_position(bossID)
local bubble = pewpewinternal.new_speech_bubble(ex, ey, "This can't be...")
local time = 45
pewpew.entity_set_update_callback(bubble, function(entity_id)
if (time > 0) then
time = time - 1
return
end
local x, y = pewpew.entity_get_position(bossID)
pewpew.entity_set_position(bubble, x, y)
pewpew.entity_destroy(entity_id)
end)
return deadState
end
return staggerState
end
local function runWaitState(bossID)
local bossInfo = Bosses[bossID]
return staggerState
end
local stateFunctions = {
runChaseState,
runStaggerState,
runDeadState,
runWaitState
local function ProcessState(bossID)
local currentState = Bosses[bossID][stateIndex]
local newState = stateFunctions[currentState](bossID)
return newState
end
local function StateMachine(bossID)
local newState = ProcessState(bossID)
Bosses[bossID][stateIndex] = newState
end
local difficultyHitTimes = {
local function subChildWeaponCallback(entityID, playerIndex, weaponType)
if (not EntityChildMapping[entityID]) then return end
local subChildInfo = ParentInfoFromSubChild(entityID)[subChildrenIndex][entityID]
local bossInfo = BossInfoFromSubChild(entityID)
if (subChildInfo[subHurtIndex] == 0) then
local x, y = pewpew.entity_get_position(entityID)
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_3/boss/sounds.lua",0,x,y)
end
subChildInfo[subHurtIndex] = difficultyHitTimes[bossInfo[difficultyIndex] + 1]
pewpew.customizable_entity_set_mesh_color(entityID, 0x5555aaff)
end
local function initSubChild(entityID)
pewpew.customizable_entity_set_mesh(entityID, "/static/levels/world/prefabs/deviation_boss_3/boss/blockMesh.lua", fmath.random_int(0,3))
pewpew.entity_set_radius(entityID, 15fx)
pewpew.customizable_entity_set_weapon_collision_callback(entityID, subChildWeaponCallback)
pewpew.customizable_entity_set_position_interpolation(entityID, true)
pewpew.customizable_entity_set_mesh_color(entityID, 0xff5555ff)
end
local function CreateRing(entityID, count, radius, emptyAngle)
local tau = fmath.tau()
local step = (tau - emptyAngle) / count
local bossID = EntityBossMapping[entityID]
local entityInfo = Bosses[bossID][childrenIndex][entityID]
entityInfo[emptyAngleIndex] = emptyAngle
local ex, ey = pewpew.entity_get_position(entityID)
for angle = emptyAngle, tau, step do
local sin, cos = fmath.sincos(angle + entityInfo[rotationIndex])
local ox = cos * radius
local oy = sin * radius
local subChild = pewpew.new_customizable_entity(ex + ox, ey + oy)
initSubChild(subChild)
entityInfo[subChildrenIndex][subChild] = {}
local subChildInfo = entityInfo[subChildrenIndex][subChild]
subChildInfo[subHurtIndex] = 0
subChildInfo[angleOffsetIndex] = angle
EntityChildMapping[subChild] = entityID
end
local wallCount = 20fx
local wallStep = tau/wallCount
for angle = 0fx, tau, step do
local angle2 = angle + step
local angAvg = (angle + angle2) /2fx
local sin, cos = fmath.sincos(angle)
local sin2, cos2 = fmath.sincos(angle2)
local newRadius = radius
local x1 = cos * newRadius + ex
local y1 = sin * newRadius + ey
local x2 = cos2 * newRadius + ex
local y2 = sin2 * newRadius + ey
local wall = pewpew.add_wall(x1, y1, x2, y2)
entityInfo[wallsIndex][angle] = {}
local wallInfo = entityInfo[wallsIndex][angle]
wallInfo[wallPoint1Index] = {x1, y1}
wallInfo[wallPoint2Index] = {x2, y2}
wallInfo[wallEntityIndex] = wall
end
end
local function childWeaponCallback(entityID, playerIndex, weaponType)
end
local function AngleNormalize(angle)
local angle = angle % fmath.tau()
if (angle < 0fx) then
angle = angle + fmath.tau()
end
return angle
end
local function isBetween(angle, lower, upper)
upper = (upper - lower) < 0fx and upper - lower + fmath.tau() or upper - lower;
angle = (angle - lower) < 0fx and angle - lower + fmath.tau() or angle - lower;
return (angle < upper)
end
local function childTickCallback(entityID)
local bossID = BossIDFromChild(entityID)
local entityInfo = Bosses[bossID][childrenIndex][entityID]
local subChildInfo = entityInfo[subChildrenIndex]
local allHit = true
local subIDCache = {}
entityInfo[rotationIndex] = entityInfo[rotationIndex] + entityInfo[rotationSpeedIndex]
local angle = entityInfo[rotationIndex]
for wallAngle, wallInfo in pairs(entityInfo[wallsIndex]) do
local zeroToTau = AngleNormalize(angle)
local emptyAngle = AngleNormalize(entityInfo[emptyAngleIndex])
local nWallAngle = AngleNormalize(wallAngle)
local slack = 0fx
if (isBetween(nWallAngle, zeroToTau - slack, AngleNormalize(zeroToTau + emptyAngle) + slack)) then
if (wallInfo[wallEntityIndex]) then
pewpew.remove_wall(wallInfo[wallEntityIndex])
wallInfo[wallEntityIndex] = nil
end
else
if (not wallInfo[wallEntityIndex]) then
local p1 = wallInfo[wallPoint1Index]
local p2 = wallInfo[wallPoint2Index]
local newWall = pewpew.add_wall(p1[1], p1[2], p2[1], p2[2])
wallInfo[wallEntityIndex] = newWall
end
end
end
for subID, subInfo in pairs(subChildInfo) do
local totalAngle = subInfo[angleOffsetIndex] + AngleNormalize(angle)
local sin, cos = fmath.sincos(totalAngle)
local ex, ey = pewpew.entity_get_position(entityID)
local x = ex + cos * RING_RADIUS
local y = ey + sin * RING_RADIUS
pewpew.entity_set_position(subID, x, y)
table.insert(subIDCache, subID)
if (subInfo[subHurtIndex] > 1) then
subInfo[subHurtIndex] = subInfo[subHurtIndex] - 1
elseif (subInfo[subHurtIndex] == 1) then
subInfo[subHurtIndex] = subInfo[subHurtIndex] - 1
pewpew.customizable_entity_set_mesh_color(subID, 0xff5555ff)
else
allHit = false
end
end
if (allHit) then
for i = 1, #subIDCache do
local x, y = pewpew.entity_get_position(subIDCache[i])
pewpew.create_explosion(x, y, 0x5511ffff, 1fx, 20)
pewpew.customizable_entity_start_exploding(subIDCache[i], 30)
EntityChildMapping[subIDCache[i]] = nil
end
entityInfo[subChildrenIndex] = nil
pewpew.customizable_entity_start_exploding(entityID, 30)
pewpew.entity_set_update_callback(entityID, nil)
for wallAngle, wallInfo in pairs(entityInfo[wallsIndex]) do
if (wallInfo[wallEntityIndex]) then
pewpew.remove_wall(wallInfo[wallEntityIndex])
wallInfo[wallEntityIndex] = nil
end
end
entityInfo[wallsIndex] = nil
Bosses[bossID][entityID] = nil
Bosses[bossID][blastCountIndex] = Bosses[bossID][blastCountIndex] + 1
end
end
local function InitChild(entityID)
pewpew.customizable_entity_set_mesh(entityID, "/static/levels/world/prefabs/deviation_boss_3/boss/core.lua", 0)
pewpew.customizable_entity_set_mesh_scale(entityID, 3fx * 3fx / 2fx)
pewpew.customizable_entity_set_mesh_color(entityID, 0x33111188)
pewpew.customizable_entity_set_mesh_angle(entityID, fmath.random_fixedpoint(0fx, fmath.tau()), 0fx, 0fx, 1fx)
pewpew.entity_set_radius(entityID, 15fx)
pewpew.customizable_entity_set_weapon_collision_callback(entityID, childWeaponCallback)
pewpew.entity_set_update_callback(entityID, childTickCallback)
pewpew.customizable_entity_set_position_interpolation(entityID, true)
end
local function SpawnRing(bossID, x, y, rotateSpeed, count, emptyAngle)
local ex, ey = pewpew.entity_get_position(bossID)
local child = pewpew.new_customizable_entity(ex + x,ey + y)
InitChild(child)
EntityBossMapping[child] = bossID
local BossInfo = Bosses[bossID]
BossInfo[childrenIndex][child] = {}
local ChildInfo = BossInfo[childrenIndex][child]
ChildInfo[subChildrenIndex] = {}
ChildInfo[rotationIndex] = 0fx
ChildInfo[rotationSpeedIndex] = rotateSpeed
ChildInfo[wallsIndex] = {}
CreateRing(child, count, RING_RADIUS, emptyAngle)
end
local RingPositions = {
{-300fx, 300fx},
{-300fx, -300fx},
{300fx, -300fx},
{300fx, 300fx},
{0, 425fx},
{0, -425fx},
{425fx, 0fx},
{-425fx, 0fx},
local function InitChildren(bossID)
local bossInfo = Bosses[bossID]
local difficulty = bossInfo[difficultyIndex]
for i = 1, 4 + difficulty * 2 do
local x = RingPositions[i][1]
local y = RingPositions[i][2]
local range = fmath.tau()/60fx
local speed = fmath.random_fixedpoint(-range, range)
local emptyAngle = fmath.random_fixedpoint(fmath.tau()/6fx, fmath.tau()/3fx)
if (difficulty == 1) then
emptyAngle = fmath.random_fixedpoint(fmath.tau()/8fx, fmath.tau()/6fx)
speed = fmath.random_fixedpoint(fmath.tau()/70fx, fmath.tau()/50fx)
speed = fmath.random_int(0,1) == 1 and speed or -speed
elseif (difficulty == 2) then
emptyAngle = fmath.random_fixedpoint(fmath.tau()/10fx, fmath.tau()/8fx)
speed = fmath.random_fixedpoint(fmath.tau()/60fx, fmath.tau()/30fx)
speed = fmath.random_int(0,1) == 1 and speed or -speed
end
SpawnRing(bossID, x, y, speed, 12fx, emptyAngle)
end
end
local function CreateCoreMeshes(bossID)
local bossInfo = Bosses[bossID]
local CoreInfos = bossInfo[meshesIndex]
local difficulty = bossInfo[difficultyIndex]
local count = 4fx + fmath.to_fixedpoint(difficulty * 2)
local bx, by = pewpew.entity_get_position(bossID)
for angle = fmath.tau()/count, fmath.tau(), fmath.tau()/count do
local core = pewpew.new_customizable_entity(bx, by)
pewpew.customizable_entity_add_rotation_to_mesh(core, angle/count, 0fx, 1fx, 0fx)
pewpew.customizable_entity_set_mesh(core, "/static/levels/world/prefabs/deviation_boss_3/boss/boss_ring_2.lua", 0)
pewpew.customizable_entity_set_mesh_scale(core, 5fx)
pewpew.customizable_entity_set_mesh_color(core, 0x2288aaff)
pewpew.customizable_entity_set_position_interpolation(core, true)
CoreInfos[core] = {}
CoreInfos[core][coreOffsetIndex] = angle/count
end
end
local function bossCollisionCallback(bossID, playerIndex, playerID)
local ex, ey = pewpew.entity_get_position(bossID)
local px, py = pewpew.entity_get_position(playerID)
local dx = px - ex
local dy = py - ey
local angle = fmath.atan2(dy, dx)
local pushRadius = fmath.sqrt(dy*dy + dx*dx)
if (pushRadius < 100fx) then
pushRadius = 100fx
end
local sin, cos = fmath.sincos(angle)
pewpew.entity_set_position(playerID, ex + cos * pushRadius, ey + sin * pushRadius)
end
local function bossWeaponCallback(bossID, playerIndex, weaponType)
local bossInfo = Bosses[bossID]
if (bossInfo[stateIndex] == deadState and not bossInfo[toDieIndex]) then
local x, y = pewpew.entity_get_position(bossID)
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_3/boss/sounds.lua",5,x,y)
bossInfo[toDieIndex] = true
return true
end
if (bossInfo[hitDebounce] > 0) then return true end
local x, y = pewpew.entity_get_position(bossID)
pewpew.create_explosion(x, y,0xff0000ff, 2fx, 50)
for i = 0, 3 do
local ox = fmath.random_fixedpoint(-50fx, 50fx)
local oy = fmath.random_fixedpoint(-50fx, 50fx)
pewpew.create_explosion(x + ox, y + oy,0xff0000ff, 2fx, 50)
end
bossInfo[hitDebounce] = 15
local x,y = pewpew.entity_get_position(bossID)
if Bosses[bossID][stateIndex] == chaseState then
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_3/boss/sounds.lua",1,x,y)
else
pewpew.play_sound("/static/levels/world/prefabs/deviation_boss_3/boss/sounds.lua",1,x,y)
end
local currentState = Bosses[bossID][stateIndex]
if (currentState == staggerState) then return true end
Bosses[bossID][hurtIndex] = 2
local newHP = Bosses[bossID][hpIndex] - 1
if (newHP % 5 == 0) then
local difficulty = bossInfo[difficultyIndex]
local maxHP = ScaleHPWithDifficulty(BOSS_MAX_HEALTH, difficulty) - 1
local difference = maxHP - newHP
local index = difference / 5 + 1
local configs = ChomperConfigurations[difficulty + 1]
if (index <= #configs) then
bossInfo[isCreateChomperIndex] = true
local config = configs[index]
local startAngle = config[1]
local distance = config[2]
local speed = config[3]
local direction = config[4]
CreateChompers(bossID, startAngle, distance, speed, direction, false)
end
end
if (newHP >= 0) then
Bosses[bossID][hpIndex] = newHP
end
return true
end
local function InitBossEntity(bossID)
pewpew.customizable_entity_set_mesh(bossID, "/static/levels/world/prefabs/deviation_boss_3/boss/innerCore2.lua", 0)
pewpew.customizable_entity_set_mesh_color(bossID, 0x15ee51ff)
pewpew.entity_set_radius(bossID, 100fx)
pewpew.entity_set_update_callback(bossID, StateMachine)
pewpew.customizable_entity_set_player_collision_callback(bossID, bossCollisionCallback)
pewpew.customizable_entity_set_weapon_collision_callback(bossID, bossWeaponCallback)
pewpew.customizable_entity_set_position_interpolation(bossID, true)
end
function MaceBoss(x, y, playerID, difficulty, callback)
local bossID = pewpew.new_customizable_entity(x, y)
local bubble = pewpewinternal.new_speech_bubble(x, y, "You go no further! Face me!")
local time = 45
pewpew.entity_set_update_callback(bubble, function(entity_id)
if (time > 0) then
time = time - 1
return
end
local x, y = pewpew.entity_get_position(bossID)
pewpew.entity_set_position(bubble, x, y)
pewpew.entity_destroy(entity_id)
end)
local startingHealth = BOSS_MAX_HEALTH
Bosses[bossID] = {}
local bossInfo = Bosses[bossID]
bossInfo[hpIndex] = ScaleHPWithDifficulty(startingHealth, difficulty)
bossInfo[stateIndex] = chaseState
bossInfo[targetIndex] = playerID
bossInfo[livesIndex] = 2
bossInfo[animAngleIndex] = 0fx
bossInfo[animZIndex] = 0fx
bossInfo[hurtIndex] = 0
bossInfo[difficultyIndex] = difficulty
bossInfo[childrenIndex] = {}
bossInfo[chomperIndex] = {}
bossInfo[meshesIndex] = {}
bossInfo[meshesAngleIndex] = 0fx
bossInfo[meshesAngle2Index] = 0fx
bossInfo[hitDebounce] = 15
bossInfo[createDebounce] = false
bossInfo[innerCoreAngleIndex] = 0fx
bossInfo[callbackIndex] = callback
bossInfo[isCreateChomperIndex] = false
bossInfo[blastCountIndex] = 0
bossInfo[makeMacesIndex] = true
bossInfo[toDieIndex] = false
InitBossEntity(bossID)
CreateCoreMeshes(bossID)
return bossID
end
childCallback = InitChildren
return MaceBoss
meshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
meshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF,
local radius = 20
meshes = {
vertexes = {
{0, radius, radius}, {0, -radius, radius},
{0, -radius, -radius}, {0, radius, -radius}
segments = {
colors = 0xffffffff
meshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF,
local helper = {}
function helper.make_color(r, g, b, a)
local color = r * 256 + g
color = color * 256 + b
color = color * 256 + a
return color
end
function helper.make_color_with_alpha(color, new_alpha)
local alpha = color % 256
color = color - alpha + new_alpha
return color
end
function helper.color_to_string(color)
local s = string.format("%x", color)
while string.len(s) < 8 do
s = "0" .. s
end
return "#" .. s
end
return helper
meshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
meshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
meshes = {
vertexes = {
segments = {
colors = {
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,
meshes = {
vertexes = {{0,0}, {1,0}},
colors = 0xffffffff,
segments = {{0,1}}
}local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local mace = require("/static/graphics/weapon/mace_helpers.lua")
function createParentMesh(teeth_count, radius, bump)
local mesh = mh.new_mesh()
local vertex_count, compute = mace.getCircularBladeComputeFunction(radius, teeth_count, bump, 0.2)
local new_compute = function(i)
local pos, col = compute(i)
return pos, 0xffffffff
end
mh.add_computed_segments_to_mesh(mesh, vertex_count, new_compute, true)
return mesh
end
meshes = {
createParentMesh(15, 100, 25),
vertexes = {{0, 0}, {0.15, 0}, {0.35, 0}, {1, 0}},
segments = {{0, 1, 2, 3}},
colors  = {0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff}
}require("/static/sounds/sound_parser.lua")
ringHit = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2013%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.05%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.15%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A460.5669421534098%2C%22frequencySweep%22%3A6180.387005063707%2C%22frequencyDeltaSweep%22%3A-0.22900375856919952%2C%22repeatFrequency%22%3A9.582715481344412%2C%22frequencyJump1Onset%22%3A50%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A0%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A-25%2C%22flangerOffset%22%3A10%2C%22flangerOffsetSweep%22%3A6%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
bossHit = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%2012%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.2721191193318351%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.1898501932739176%2C%22tremoloDepth%22%3A65%2C%22tremoloFrequency%22%3A57.73711721352944%2C%22frequency%22%3A269.64507193987976%2C%22frequencySweep%22%3A-184.64418354738405%2C%22frequencyDeltaSweep%22%3A30.08518938574728%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A4%2C%22flangerOffsetSweep%22%3A8%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1.1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A420%7D')
createChomper = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Hit%2Fhurt%2049%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.4748054526866714%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.03%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A132.00857959565536%2C%22frequencySweep%22%3A9999.999999999698%2C%22frequencyDeltaSweep%22%3A-2061.965761765049%2C%22repeatFrequency%22%3A9.473288904803884%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22tangent%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A5.752726612847755%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A16000%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
blastShoot = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%2017%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.306597965661231%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.09%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1964.621828834126%2C%22frequencySweep%22%3A-200%2C%22frequencyDeltaSweep%22%3A-1800%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A750%2C%22vibratoFrequency%22%3A16.042034874830875%2C%22squareDuty%22%3A85%2C%22squareDutySweep%22%3A55%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
bossDead = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Hit%2Fhurt%2052%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.4348009972353304%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.8999437633256051%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A472.4503459953045%2C%22frequencySweep%22%3A-300%2C%22frequencyDeltaSweep%22%3A-900%2C%22repeatFrequency%22%3A3.8758531915903065%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A17.893135873128514%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A4%2C%22flangerOffsetSweep%22%3A10%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A15400%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
ringHit,
bossHit,
createChomper,
blastShoot,
parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%209%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.3420113084745966%2C%22sustainPunch%22%3A50%2C%22decay%22%3A0.29%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A138.75483527843232%2C%22frequencySweep%22%3A-30.08518938574728%2C%22frequencyDeltaSweep%22%3A-52.871873650419545%2C%22repeatFrequency%22%3A6.121712951411847%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A20%2C%22squareDutySweep%22%3A30%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D'),
bossDead
return {width = 128*9, height = 128*9}local constants = require("/static/levels/world/prefabs/deviation_boss_3/constants.lua")
local width = fmath.to_fixedpoint(constants.width)
local height = fmath.to_fixedpoint(constants.height)
local offset_x, offset_y = pewpewinternal.get_zone_offset()
local center_x = offset_x + width / 2fx
local center_y = offset_y + height / 2fx
for i=0,3-1 do
local background = pewpew.new_customizable_entity(center_x, center_y)
pewpew.customizable_entity_set_mesh(background, "/static/levels/world/prefabs/deviation_boss_3/background.lua", i)
pewpew.customizable_entity_set_position_interpolation(background, true)
local a = 0fx
pewpew.entity_set_update_callback(background, function(e)
pewpew.customizable_entity_set_mesh_angle(e, a, 0fx, 0fx, 1fx)
a = a + 0.5fx + 0.10fx * i
end)
end
local boss_trigger = require("/static/levels/world/prefabs/deviation_boss_helper/boss_trigger.lua")
local MaceBoss = require("/static/levels/world/prefabs/deviation_boss_3/boss/boss.lua")
local time = 0
boss_trigger.new(2, offset_x, offset_y, width, height, function()
local x = offset_x + width / 2fx
local y = offset_y + height / 2fx
local distance, ship_id = pewpew.get_nearest_player_ship(x,y)
local away_from_center = function()
local radius = fmath.random_fixedpoint(250fx, width / 2fx - 50fx)
local angle = fmath.random_fixedpoint(0fx, fmath.tau())
local sin, cos = fmath.sincos(angle)
local px = center_x + cos * radius
local py = center_y + sin * radius
return px, py
end
do
local px, py = away_from_center()
pewpew.new_bonus(px, py, pewpew.BonusType.MACE,
{ mace_radius = fmath.random_fixedpoint(80fx, 120fx), mace_duration = 30 * 15 })
end
local zoom = 200fx
local tick_callback = function(spawnHP)
if (zoom >= -200fx) then
zoom = zoom - 10fx
pewpew.configure_player(0,{camera_distance = zoom, shield = 1})
end
time = time + 1
if (time % (30 * 7) == 0) then
local x, y = away_from_center()
pewpew.new_bonus(x, y, pewpew.BonusType.MACE,
{ mace_radius = fmath.random_fixedpoint(80fx, 120fx), mace_duration = 30 * 15 })
end
local config = pewpew.get_player_configuration(0)
if (time % (30 * 10) == 0 and spawnHP and config.shield < 6) then
local x, y = away_from_center()
pewpew.new_bonus(x, y, pewpew.BonusType.SHIELD, {box_duration = 30*60*60, number_of_shields = 1})
end
end
local bossID = MaceBoss(offset_x + width / 2fx, offset_y + height / 2fx, ship_id, pewpewinternal.get_settings().difficulty, tick_callback)
local checker = pewpew.new_customizable_entity(offset_x + width / 2fx, offset_y + height / 2fx)
pewpew.entity_set_update_callback(checker, function(entityID)
if (pewpew.entity_get_is_started_to_be_destroyed(bossID)) then
if (zoom <= 200fx) then
zoom = zoom + 10fx
pewpew.configure_player(0,{camera_distance = zoom, shield = 1})
return
end
pewpew.entity_set_update_callback(checker,nil)
pewpew.entity_destroy(entityID)
end
end)
return bossID
end)
local o = {}
o.new = function(boss_id,x,y,w,h,boss_creation_lambda)
local key = "boss_" .. boss_id .. "_" .. pewpewinternal.get_settings().difficulty
local value = pewpewinternal.get_key_value(key)
local second_wall = nil
if value == nil then
local d = require("/static/levels/world/helpers/door/boss_door.lua")
second_wall = d.new(x + w - 1fx, y + (h / 2fx))
end
pewpew.new_bonus(x+w/2fx, y+h/2fx, pewpew.BonusType.SHIELD, {box_duration = 30*60*60, number_of_shields = 1, taken_callback =
function()
local c_id = boss_creation_lambda()
local d = require("/static/levels/world/helpers/door/boss_door.lua")
local w1 = d.new(x + 1fx,  y + (h / 2fx))
local w2 = second_wall or d.new(x + w - 1fx, y + (h / 2fx))
local x,y = pewpew.entity_get_position(c_id)
local boss_checker = pewpew.new_customizable_entity(x, y)
pewpew.entity_set_update_callback(boss_checker, function()
if pewpew.entity_get_is_started_to_be_destroyed(c_id) == true then
local d = require("/static/levels/world/helpers/door/boss_door.lua")
d.delete(w1)
d.delete(w2)
pewpewinternal.set_key_value(key,"1")
pewpew.entity_set_update_callback(boss_checker, nil)
end
end)
end
end
return o
if math ~= nil then
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local ground_helper = require("/static/levels/world/helpers/ground_pattern.lua")
local m = helpers.new_mesh()
ground_helper.add_ground_pattern(m, {0, 0}, {127, 127}, 64)
local c = 0xffffff10
local m1 = helpers.new_mesh()
helpers.add_horizontal_rectangle(m1, {0,0,0}, 30, 80, c)
local m2 = helpers.new_mesh()
helpers.add_horizontal_rectangle(m2, {0,0,0}, 40, 40, c)
local m3 = helpers.new_mesh()
helpers.add_horizontal_rectangle(m3, {0,0}, 10, 60, c)
local m4 = helpers.new_mesh()
helpers.add_horizontal_rectangle(m4, {0,0}, 30, 60, c)
local m5 = helpers.new_mesh()
helpers.add_horizontal_rectangle(m5, {0,0,0}, 10, 10, c)
local m6 = helpers.new_mesh()
helpers.add_horizontal_rectangle(m6, {0,0,0}, 100, 100, c)
meshes = {
m,
m1,
m2,
m3,
m4,
m5,
m6
else
local ra = require("/static/levels/world/helpers/read_args.lua")
local color, int_angle = ra.color_and_angle()
local offset_x, offset_y = pewpewinternal.get_zone_offset()
local rand_helper = require("/static/levels/world/helpers/deterministic_rand.lua")
local rng = rand_helper.newRNGForZone()
if color == ra.get_color(1) then
local background = pewpew.new_customizable_entity(offset_x, offset_y)
pewpew.customizable_entity_set_mesh(background, "/static/levels/world/prefabs/empty_space_xor.lua", rng() % 9)
pewpew.customizable_entity_start_spawning(background, 0)
pewpew.customizable_entity_set_mesh_color(background, color)
else
if color == ra.get_color(3) then
local offset_x, offset_y = pewpewinternal.get_zone_offset()
pewpew.new_rolling_sphere(offset_x + 64fx, offset_y + 64fx, fmath.random_fixedpoint(
0fx, 1000fx), 2fx)
end
local background = pewpew.new_customizable_entity(offset_x, offset_y)
pewpew.customizable_entity_set_mesh(background, "/static/levels/world/prefabs/empty_space.lua", 0)
pewpew.customizable_entity_start_spawning(background, 0)
pewpew.customizable_entity_set_mesh_color(background, color)
end
local objets_placer = require("/static/levels/world/prefabs/place_objects.lua")
objets_placer(offset_x, offset_y, ra)
end
local helpers = require("/static/graphics/helpers/mesh_helpers.lua")
local w = 128
local h = 128
function make_mesh(xx,yy)
local m = helpers.new_mesh()
local f = helpers.add_line_to_mesh
local k = 42
local xoffset = xx * k
local yoffset = yy * k
local xf = w / k
local yf = h / k
local z1 = -0
local z2 = -3
local c1 = 0xffff0020
local c2 = 0xffff0040
for y = 1, k, 1 do
for x = 1, k, 1 do
if ((x + xoffset) ~ (y + yoffset)) % 9 == 0 then
local x2 = x * xf
local y2 = y * yf
local z = math.random(0,1)
local z3 = z1 - z
local z4 = z2 - z
f(m, {{x2,y2,z3},{x2,y2,z4}}, {c1, c2}, false)
end
end
end
return m
end
meshes = {}
for x=0,2 do
for y=0,2 do
table.insert(meshes, make_mesh(x,y))
end
end
return function(offset_x, offset_y,ra)
local function add_deviation_entry_point(x, y, deviation_number)
local d = require("/static/levels/world/helpers/deviation/deviation.lua")
d.new(x,y,deviation_number)
end
local function add_cannon(x,y)
local cannon = require("/static/levels/world/helpers/cannon/cannon.lua")
cannon.new(x,y)
end
local function add_message(x,y,str)
local text = pewpew.new_customizable_entity(x, y)
pewpew.customizable_entity_set_mesh_xyz(text, 0fx, 0fx, 100fx)
pewpew.customizable_entity_set_mesh_xyz_scale(text, 1fx, 2fx, 1fx)
pewpew.customizable_entity_add_rotation_to_mesh(text, fmath.tau() / 8fx, 1fx, 0fx, 0fx)
pewpew.customizable_entity_set_string(text, str)
end
local function add_door(x,y,deviations,count,rot)
local d = require("/static/levels/world/helpers/door/door.lua")
d.new(x,y,deviations,count,rot)
end
local arg = pewpewinternal.get_zone_arguments()
if arg ~= "" then
local args = load("return " .. arg)()
for i=1,#args do
local type = args[i].type
if type == "Deviation" then
local x = args[i].x
local y = args[i].y
local id = args[i].id
add_deviation_entry_point(offset_x + x, offset_y + y,id)
end
if type == "Cannon" then
local x = offset_x + args[i].x
local y = offset_y + args[i].y
add_cannon(x, y)
end
if type == "Message" then
local x = offset_x + args[i].x
local y = offset_y + args[i].y
add_message(x, y, args[i].str)
end
if type == "DeviationDoor" then
add_door(offset_x, offset_y, args[i].deps, args[i].count, args[i].rotation)
end
if type == "Checkpoint" then
local checkpoint = require("/static/levels/world/helpers/checkpoint/checkpoint.lua")
checkpoint.new(offset_x + 64fx, offset_y + 64fx, ra.get_color(args[i].color), "" .. (2 * args[i].color), 0)
end
if type == "CheckpointBeforeBoss" then
local checkpoint = require("/static/levels/world/helpers/checkpoint/checkpoint.lua")
checkpoint.new(offset_x + 64fx, offset_y + 64fx, ra.get_color(args[i].color), "" .. (1 + 2 * args[i].color), 1)
end
if type == "NPC" then
local x = offset_x + args[i].x
local y = offset_y + args[i].y
local npc = require("/static/levels/world/helpers/npc/npc.lua")
npc(x,y,args[i].msg)
end
end
end
endlocal walls = {{{65,-65},{65,65},{-65,65}}}
local helper = require("/static/levels/world/helpers/wall_template.lua")
helper(walls, "/static/levels/world/prefabs/wall_corner.lua", 0, {{{-1, 0},{-1, -1},{0,-1}}})
local walls = {{{65,65},{65,65},{65,65}}}
local helper = require("/static/levels/world/helpers/wall_template.lua")
helper(walls, "/static/levels/world/prefabs/wall_corner_cut.lua", 0, {{{-1, 0},{-1, -1},{0,-1}}})
local walls = {{{-64,-64},{64,-64},{64,64},{-64,64},{-64,-64}}}
local helper = require("/static/levels/world/helpers/wall_template.lua")
if math ~= nil then
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local m = mh.new_mesh()
for z = 0, (256-1) / 2,20 do
local c = 0xffffffff
w = 126 - z / 2
mh.add_horizontal_rectangle(m, {0,0,z/2}, w, w, c)
end
for w = 16, 256, 16 do
local alpha = (256 - w) / 8
mh.add_horizontal_rectangle(m, {0,0,-w*0.5}, 128+w, 128+w, 0xffffff00 + alpha)
end
meshes = {m}
for i = 1,5 do
local m = mh.new_mesh()
for n=0,50 do
local x = math.random(-64,64)
local y = math.random(-64,64)
local z = 10 + math.random() * 300
mh.add_segments_to_mesh(m, {{x,y,0},{x,y,z}}, {0xffffffff,0xffffff00})
end
table.insert(meshes, m)
end
else
local ra = require("/static/levels/world/helpers/read_args.lua")
local color, _ = ra.color_and_angle()
if color == ra.get_color(3) then
local rand_helper = require("/static/levels/world/helpers/deterministic_rand.lua")
local rng = rand_helper.newRNGForZone()
local background = helper(walls, "/static/levels/world/prefabs/wall_full.lua", 1 + (rng() % 5))
pewpew.customizable_entity_set_mesh_xyz_scale(background, 1fx, 1fx, (100 + (rng() % 100)) / 100fx)
else
helper(walls, "/static/levels/world/prefabs/wall_full.lua", 0)
end
endif math ~= nil then
local mh = require("/static/graphics/helpers/mesh_helpers.lua")
local m = mh.new_mesh()
for x = 16,128,32 do
for y = 16,128,32 do
mh.add_horizontal_rectangle(m, {x,y,130}, 10, 10, 0xffffff20)
end
end
meshes = {
m
else
local ra = require("/static/levels/world/helpers/read_args.lua")
local color, _ = ra.color_and_angle()
local offset_x, offset_y = pewpewinternal.get_zone_offset()
local background = pewpew.new_customizable_entity(offset_x, offset_y)
pewpew.customizable_entity_set_mesh(background, "/static/levels/world/prefabs/wall_ground.lua", 0)
pewpew.customizable_entity_start_spawning(background, 0)
pewpew.customizable_entity_set_mesh_color(background, color)
endlocal walls = {{{65,-65},{65,65}}}
local helper = require("/static/levels/world/helpers/wall_template.lua")
helper(walls,"/static/levels/world/prefabs/wall_single.lua",0, {{{-1, 0},{-1, 0}}})
local walls = {{{-65,-65},{65,-65},{65,65},{-65,65}}}
local helper = require("/static/levels/world/helpers/wall_template.lua")
helper(walls, "/static/levels/world/prefabs/wall_u.lua", 0,{{{false, true},{true, true},{true, true},{false, true}}})
local walls = {{{65,-65},{65,-10},{60,-2}},{{65,65},{65,0}}}
local helper = require("/static/levels/world/helpers/wall_template.lua")
helper(walls,"/static/levels/world/prefabs/wall_with_hole.lua",0, {{{-1, 0},{-1,0},{-1, 0}},{{-1, 0},{-1,0},{-1, 0}}})
meshes = {
vertexes = {{0,0}, {256,0}, {256,256}, {0,256}},
segments = {{0,1,2,3,0}}
meshes = {
vertexes = {{64,0}, {64,128}},
segments = {{0,1}}
pewpewinternal.set_level_size(20000fx, 10000fx)
function read_fixedpoint_value(key, default)
local val = pewpewinternal.get_key_value(key)
if val == nil then
return default
end
return fmath.to_fixedpoint(tonumber(val))
end
local d = require("/static/levels/world/world_data.lua")
local version = "" .. d[1]
local checkpoints = d[2]
local world_start_x = d[3] * 128fx + 64
local world_start_y = d[4] * 128fx + 64
function get_check_point_xy(index)
local x = checkpoints[index][1] * 128fx + 64
local y = checkpoints[index][2] * 128fx + 64
return x,y
end
pewpewinternal.load_zones("/static/levels/world/world_data.bin")
pewpewinternal.finish_adding_zones()
local spawn_x, spawn_y
local x = read_fixedpoint_value("player_x", spawn_x)
local y = read_fixedpoint_value("player_y", spawn_y)
local saved_version = pewpewinternal.get_key_value("version")
if saved_version ~= version or pewpew._enter_world ~= nil then
x,y = world_start_x, world_start_y
end
if pewpew._spaw_loc ~= nil then
pewpewinternal.set_key_value("last_checkpoint", "" .. (pewpew._spaw_loc))
x,y = get_check_point_xy(pewpew._spaw_loc + 1)
end
pewpewinternal.set_key_value("version", "" .. version)
function create_player_ship(x, y)
pewpew.new_player_ship(x, y, 0)
pewpew.configure_player(0, { camera_distance = 200fx, camera_rotation_x_axis = -20fx / 100fx})
end
local s = pewpewinternal.get_settings().difficulty_name
pewpew.configure_player_hud(0, {top_left_line = s})
pewpewinternal.hide_player_score(0)
create_player_ship(x,y)
local time_since_death = 0
pewpew.add_update_callback(
function()
if pewpew.get_player_configuration(0).has_lost == true then
pewpewinternal.set_quick_pause_enabled(false)
time_since_death = time_since_death + 1
if time_since_death < 30 then
return
end
if time_since_death == 30 then
local checkpoint_index = 1
local checkpoint_name = pewpewinternal.get_key_value("last_checkpoint")
if checkpoint_name ~= nil then
checkpoint_index = tonumber(checkpoint_name) + 1
end
local x,y = get_check_point_xy(checkpoint_index)
pewpewinternal.set_key_value("player_x", "" .. fmath.to_int(x))
pewpewinternal.set_key_value("player_y", "" .. fmath.to_int(y))
pewpewinternal.start_deviation(-1)
end
end
DP
EP
=K
>K
?K
&>A
&?A
DL
EL
@K
AK
BK
&BA
&CA
&DA
&EA
&FA
&GA
&HA
&IA
&JA
&KA
&LA
&MA
&NA
&OA
&_C
&_B
PA
&QA
&RA
&SA
&TA
&UA
&VA
&WA
&XA
&YA
&ZA
&[A
`C
&aC
&bC
&cC
&dC
&eC
&fC
&gC
&hC
&iC
&jC
&kB
&kA
&k@
&k?
&l?
&m?
&B1
&C1
&D1
&E1
&F1
&G1
&H1
&I1
&J1
&K1
&L1
&M1
&N1
&O1
&_7
&P1
&Q1
&R1
&S1
&T1
&U1
&V1
&W1
&X1
&Y1
&Z1
&k;
&l;
&m;
&k:
&a7
&b7
&c7
&d7
&e7
&f7
&g7
&h7
&i7
&j7
%	=%	K%	D
return max(1.0, abs(z * 20.0));
vec3 computeOffset(vec4 previousProjected,
vec4 currentProjected,
vec4 nextProjected,
vec2 u_aspect,
float a_expansion_direction,
float u_segment_width) {
vec2 currentScreen = (currentProjected.xy / currentProjected.w) * u_aspect;
vec2 previousScreen = (previousProjected.xy / previousProjected.w) * u_aspect;
vec2 nextScreen = (nextProjected.xy / nextProjected.w) * u_aspect;
vec2 dirA = normalize(currentScreen - previousScreen);
vec2 dirB = normalize((nextScreen - currentScreen));
vec2 tangent = normalize(dirA + dirB);
vec2 perpDirA = vec2(-dirA.y, dirA.x);
vec2 perpTangent = vec2(-tangent.y, tangent.x);
float len = u_segment_width / dot(perpTangent, perpDirA);
len = clamp(len, -u_segment_width * 1.0, u_segment_width * 1.0);
float len2 =
max(len, u_segment_width * currentProjected.w * 5.0 / u_aspect.x);
float alphaFactor = len / len2;
perpTangent *= len2 * a_expansion_direction;
perpTangent /= u_aspect;
vec3 offsetAndAlphaFactor = vec3(perpTangent, alphaFactor);
return offsetAndAlphaFactor;
vec4 computeOffset2(vec4 segmentCenterProjected,
vec4 pointProjected,
vec2 u_aspect,
float a_expansion_direction,
float u_segment_width) {
vec2 centerScreen =
segmentCenterProjected.xy / segmentCenterProjected.w * u_aspect;
vec2 pointScreen = pointProjected.xy / pointProjected.w * u_aspect;
vec2 deltaFromCenter = pointScreen - centerScreen;
vec2 perp = vec2(deltaFromCenter.y, -deltaFromCenter.x);
float len = u_segment_width / length(perp);
perp *= len;
perp *= u_aspect;
vec4 offset = vec4(perp * a_expansion_direction, 0.0, 0.0);
return offset;
varying vec4 v_color;
varying float v_distance_from_center;
varying float v_max_distance_from_center;
void main() {
gl_FragColor = v_color;
float numerator = v_max_distance_from_center - abs(v_distance_from_center);
float denum = v_max_distance_from_center * 0.5;
gl_FragColor.a *= min(1.0, 1.33 * numerator / denum);
#include "shaders/opengl_es_2/mesh/compute_offset.vsh"
uniform mat4 u_matrix;
uniform vec2 u_aspect;
uniform float u_segment_width;
uniform vec4 u_color;
attribute vec4 a_color;
attribute vec3 a_position;
attribute vec3 a_previous;
attribute vec3 a_next;
attribute float a_expansion_direction;
varying vec4 v_color;
varying float v_distance_from_center;
varying float v_max_distance_from_center;
void main() {
vec4 previousProjected = u_matrix * vec4(a_previous, 1.0);
vec4 currentProjected = u_matrix * vec4(a_position, 1.0);
vec4 nextProjected = u_matrix * vec4(a_next, 1.0);
float depth_factor = computeDepthFactor(currentProjected.z);
vec4 offset = computeOffset(previousProjected, currentProjected,
nextProjected, u_aspect, a_expansion_direction,
u_segment_width * depth_factor);
gl_Position = currentProjected + offset;
gl_Position.z = 0.0;
v_color = a_color.abgr * u_color.abgr;
v_color.a /= depth_factor;
v_distance_from_center = a_expansion_direction * depth_factor;
v_max_distance_from_center = abs(v_distance_from_center);
varying vec4 v_color;
varying float v_dir;
void main() {
gl_FragColor = v_color;
#include "shaders/opengl_es_2/mesh/compute_offset.vsh"
uniform mat4 u_matrix;
uniform vec2 u_aspect;
uniform float u_time;
uniform float u_segment_width;
uniform vec4 u_color;
attribute vec4 a_color;
attribute vec3 a_center;
attribute vec3 a_segment_radius;
attribute vec3 a_spawning_direction;
attribute float a_expansion_direction;
attribute float a_rotation;
varying vec4 v_color;
varying float v_dir;
vec2 rotate(vec2 v, float a) {
float s = sin(a);
float c = cos(a);
mat2 m = mat2(c, -s, s, c);
return m * v;
void main() {
float t = (u_time / 1.0) - 1.0;
float spawn_factor = (1.0 - t * t) * 120.0;
vec3 translated_center = a_center + a_spawning_direction * spawn_factor;
vec3 rotated_segment_radius;
rotated_segment_radius.xy = rotate(a_segment_radius.xy, u_time * a_rotation);
rotated_segment_radius.z = a_segment_radius.z;
vec4 centerProjected = u_matrix * vec4(translated_center, 1.0);
vec4 pointProjected =
u_matrix * vec4(translated_center + rotated_segment_radius, 1.0);
vec4 offset = computeOffset2(centerProjected, pointProjected, u_aspect,
a_expansion_direction, u_segment_width);
gl_Position = pointProjected + offset;
gl_Position.z = 0.0;
float alpha_multiplier = 1.0 - smoothstep(0.2, 1.0, u_time);
v_color = a_color.abgr * u_color.abgr;
v_color.a *= alpha_multiplier;
v_dir = sign(a_expansion_direction);
varying vec4 v_color;
varying float v_dir;
void main() {
gl_FragColor = v_color;
if (abs(v_dir) > 0.75) {
gl_FragColor.a *= 4.0 * (1.0 - abs(v_dir));
varying vec4 v_color;
float PHI = 1.61803398874989484820459 * 00000.1;
float PI = 3.14159265358979323846264 * 00000.1;
float SRT = 1.41421356237309504880169 * 10000.0;
float gold_noise(vec2 coordinate, float seed) {
return fract(sin(dot(coordinate * seed, vec2(PHI, PI))) * SRT);
void main() {
gl_FragColor = v_color * vec4(0.5 + 0.5 * gold_noise(gl_FragCoord.xy, 10.0));
void main() {
gl_FragColor = texture2D(u_texture, vec2(0.5, 0.5));
gl_FragColor = v_color;
#include "shaders/opengl_es_2/mesh/fragment_shader_for_lines_with_aa.fsh"#include "shaders/opengl_es_2/mesh/compute_offset.vsh"
uniform mat4 u_matrix;
uniform vec2 u_aspect;
uniform float u_segment_width;
uniform vec4 u_color;
attribute vec4 a_color;
attribute vec3 a_position;
attribute vec3 a_previous;
attribute vec3 a_next;
attribute float a_expansion_direction;
varying vec4 v_color;
varying float v_dir;
void main() {
vec4 previousProjected = u_matrix * vec4(a_previous, 1.0);
vec4 currentProjected = u_matrix * vec4(a_position, 1.0);
vec4 nextProjected = u_matrix * vec4(a_next, 1.0);
vec3 offsetAndAlphaFactor =
computeOffset(previousProjected, currentProjected, nextProjected,
u_aspect, a_expansion_direction, u_segment_width);
currentProjected.xy += offsetAndAlphaFactor.xy;
gl_Position = currentProjected;
gl_Position.z = 0.0;
v_color = a_color.abgr * u_color.abgr;
v_color.a *= offsetAndAlphaFactor.z;
v_dir = sign(a_expansion_direction);
#include "shaders/opengl_es_2/mesh/fragment_shader_for_lines_with_aa.fsh"
#include "shaders/opengl_es_2/mesh/compute_offset.vsh"
uniform mat4 u_matrix;
uniform vec2 u_aspect;
uniform float u_segment_width;
uniform vec4 u_color;
uniform float u_time;
attribute vec4 a_color;
attribute vec3 a_position;
attribute vec3 a_previous;
attribute vec3 a_next;
attribute float a_expansion_direction;
varying vec4 v_color;
varying float v_dir;
float random1(vec2 c) {
return fract(sin(dot(c.xy, vec2(9.123, 3.017))) * 349.9401);
vec2 random2(vec2 c) {
float temp = sin(dot(c.xy, vec2(12.9898, 78.233)));
return vec2(-0.5) + fract(vec2(temp * 3758.5453, temp * 43758.5453));
void main() {
float position_based_noise = (u_matrix[3][0] + u_matrix[3][1]);
vec2 unique_pos = vec2(a_position.x + position_based_noise, a_position.y);
float time_offset = random1(unique_pos.xy) * 10.0;
vec3 pos_offset = vec3(0.0);
pos_offset.xy += random2(unique_pos.xy) * 15.0 *
max(15.0 - (u_time * 140.0 + time_offset), 0.0);
vec4 previousProjected = u_matrix * vec4(a_previous + pos_offset, 1.0);
vec4 currentProjected = u_matrix * vec4(a_position + pos_offset, 1.0);
vec4 nextProjected = u_matrix * vec4(a_next + pos_offset, 1.0);
vec3 offsetAndAlphaFactor =
computeOffset(previousProjected, currentProjected, nextProjected,
u_aspect, a_expansion_direction, u_segment_width);
currentProjected.xy += offsetAndAlphaFactor.xy;
gl_Position = currentProjected;
gl_Position.z = 0.0;
v_color = a_color.abgr * u_color.abgr;
v_color.a *= offsetAndAlphaFactor.z;
v_color.a *= min(1.0, (20.0 - length(pos_offset.xy)));
v_dir = sign(a_expansion_direction);
varying vec4 v_color;
varying float v_dir;
void main() {
gl_FragColor = v_color;
#include "shaders/opengl_es_2/mesh/compute_offset.vsh"
uniform mat4 u_matrix;
uniform vec2 u_aspect;
uniform float u_time;
uniform float u_segment_width;
uniform vec4 u_color;
attribute vec4 a_color;
attribute vec3 a_center;
attribute vec3 a_segment_radius;
attribute vec3 a_spawning_direction;
attribute float a_expansion_direction;
attribute float a_time_offset;
varying vec4 v_color;
varying float v_dir;
void main() {
float final_time = u_time - a_time_offset;
float spawn_factor = 1.0 - (smoothstep(0.5, 0.6, final_time));
vec3 translated_center =
a_center + a_spawning_direction * (spawn_factor * 50.0);
vec4 centerProjected = u_matrix * vec4(translated_center, 1.0);
vec4 pointProjected =
u_matrix * vec4(translated_center + a_segment_radius, 1.0);
vec4 offset = computeOffset2(centerProjected, pointProjected, u_aspect,
a_expansion_direction, u_segment_width);
gl_Position = pointProjected + offset;
gl_Position.z = 0.0;
float alpha_multiplier = smoothstep(0.0, 0.5, final_time);
float amount_of_white = 1.0 - smoothstep(0.0, 0.5, final_time);
v_color = (a_color.abgr * u_color.abgr) +
vec4(amount_of_white, amount_of_white, amount_of_white, 0.0);
v_color.a *= alpha_multiplier;
v_dir = sign(a_expansion_direction);
varying vec4 v_color;
void main() {
gl_FragColor = v_color;
uniform mat4 u_matrix;
uniform vec4 u_color;
attribute vec4 a_color;
attribute vec3 a_position;
varying vec4 v_color;
void main() {
gl_Position = u_matrix * vec4(a_position, 1.0);
v_color = a_color.abgr * u_color.abgr;
uniform sampler2D u_texture;
uniform vec2 u_aspect;
varying vec2 v_texture_coordinate;
void main() {
vec2 aspect_90deg = vec2(-u_aspect.x, u_aspect.y);
vec3 s;
s = texture2D(u_texture, v_texture_coordinate + u_aspect).rgb;
s += texture2D(u_texture, v_texture_coordinate - u_aspect).rgb;
s += texture2D(u_texture, v_texture_coordinate - aspect_90deg).rgb;
s += texture2D(u_texture, v_texture_coordinate + aspect_90deg).rgb;
gl_FragColor = vec4(s * 0.25, 1.0);
attribute vec3 a_position;
attribute vec2 a_texture_coordinate;
varying vec2 v_texture_coordinate;
void main() {
gl_Position = vec4(a_position, 1.0);
v_texture_coordinate = a_texture_coordinate;
#include "shaders/opengl_es_2/texture/space_dither.inc"
uniform sampler2D u_texture;
#if BLOOM_ENABLED
uniform sampler2D u_texture_2;
varying vec2 v_texture_coordinate_2;
#endif
uniform float u_time;
uniform vec2 u_aspect;
uniform vec2 u_other_vec2;
#if DIRTY_LENS == 1
varying vec2 v_texture_coordinate_3;
uniform sampler2D u_texture_3;
#endif
#if CHROMATIC_ABERRATION_STYLE == 2
float gold_noise(vec2 xy, float seed) {
const float PHI = 1.61803398874989484820459;
return fract(tan(distance(xy * PHI, xy) * seed) * xy.x);
vec2 distort(vec2 coord, vec2 amt) {
vec2 cc = coord - 0.5;
return coord + cc * amt;
vec3 spectrum_offset(float t) {
float t0 = 3.0 * t - 1.5;
vec3 ret = clamp(vec3(-t0, 1.0 - abs(t0), t0), 0.0, 1.0);
return ret;
#endif
vec2 curve(vec2 uv) {
#if MONITOR_CURVE_ENABLED == 1
#define curvature_x (MONITOR_CURVE_INTENSITY / 8.0)
#define curvature_y (MONITOR_CURVE_INTENSITY / 4.0)
uv = (uv - 0.5) * 2.0;
vec2 offset = uv.yx * vec2(curvature_x, curvature_y);
uv = uv + uv * offset * offset;
uv = uv * 0.5 + 0.5;
return uv;
#else
return uv;
#endif
vec2 UVTransform(vec2 uv) {
const float PHI = 1.61803398874989484820459;
vec2 xy = gl_FragCoord.xy;
xy.x = 0.0;
xy.y = floor(xy.y / 20.0);
float rnd = fract(tan(distance(xy * PHI, xy) * floor(u_time / 1.0)) * xy.y);
if (rnd < 0.1) {
uv.x += rnd - 0.05;
return uv;
void main() {
vec3 color = vec3(0.0);
vec2 uv = curve(gl_FragCoord.xy / u_aspect);
UV_TRANSFORM()
float color_multiplier = 1.0;
#if HORIZONTAL_SCANLINES_ENABLED == 1
float horizontal_scanlines =
(2.0 + step(mod(gl_FragCoord.y, 4.0), 3.0)) * 0.33;
color_multiplier *= horizontal_scanlines;
#endif
#if GRID_SCANLINES_ENABLED == 1
float vertical = mod(gl_FragCoord.x, 4.0);
float horizontal = mod(gl_FragCoord.y, 4.0);
float combination = (2.0 + step(max(vertical, horizontal), 3.0)) * 0.33;
color_multiplier *= combination;
#endif
#if VIGNETTE_ENABLED == 1
vec2 uv2 = uv * (1.0 - uv.yx);
float vignette = uv2.x * uv2.y * (25.0);
vignette = pow(vignette, 0.3 * VIGNETTE_INTENSITY);
color_multiplier *= vignette;
#endif
#if MONITOR_CURVE_ENABLED == 1
if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
color_multiplier = 0.0;
#endif
vec2 tx_uv = uv * u_other_vec2;
#if CHROMATIC_ABERRATION_STYLE == 0
color.rgb += texture2D(u_texture, tx_uv).rgb;
#endif
#if CHROMATIC_ABERRATION_STYLE == 1
vec2 spacing = 0.0045 * (uv - vec2(0.5)) * u_other_vec2;
color.r += texture2D(u_texture, tx_uv - spacing).r;
color.g += texture2D(u_texture, tx_uv).g;
color.b += texture2D(u_texture, tx_uv + spacing).b;
#endif
#if CHROMATIC_ABERRATION_STYLE == 2
const int num_iter = 4;
const float stepsiz = 1.0 / (float(num_iter) - 1.0);
float rnd =
gold_noise(mod(gl_FragCoord.xy, 128.0), 0.1 + fract(u_time / 512.0));
float t = rnd * stepsiz;
float t2 = t - stepsiz * float(num_iter);
vec3 sumcol = vec3(0.0);
vec3 sumw = vec3(0.0);
vec2 dist_from_center = uv - vec2(0.5);
vec2 max_distort = dist_from_center * u_other_vec2 * 0.04;
vec2 min_distort = max_distort * 0.5;
for (int i = 0; i < num_iter; ++i) {
vec3 w = spectrum_offset(t);
sumw += w;
vec2 dist = mix(min_distort, max_distort, t2);
vec2 tx_uv_2 = tx_uv + dist;
sumcol += w * texture2D(u_texture, tx_uv_2).rgb;
t += stepsiz;
t2 += stepsiz;
sumcol.rgb /= sumw;
color += sumcol.rgb;
#endif
#if BLOOM_ENABLED
#if DIRTY_LENS == 1
vec3 bloom = texture2D(u_texture_2, v_texture_coordinate_2).rgb *
(0.6 * BLOOM_INTENSITY);
color += bloom;
color += texture2D(u_texture_3, v_texture_coordinate_3).rgb * bloom;
#else
color += texture2D(u_texture_2, v_texture_coordinate_2).rgb *
(0.6 * BLOOM_INTENSITY);
#endif
#endif
color *= vec3(color_multiplier);
color += ScreenSpaceDither(gl_FragCoord.xy, u_time);
#if BACKGROUND_COLOR_ENABLED
color += vec3(BACKGROUND_COLOR_R, BACKGROUND_COLOR_G, BACKGROUND_COLOR_B);
#endif
FILTER()
gl_FragColor = vec4(color, 1.0);
attribute vec3 a_position;
attribute vec2 a_texture_coordinate;
attribute vec2 a_texture_coordinate_2;
varying vec2 v_texture_coordinate;
varying vec2 v_texture_coordinate_2;
#if DIRTY_LENS == 1
attribute vec2 a_texture_coordinate_3;
varying vec2 v_texture_coordinate_3;
#endif
void main() {
gl_Position = vec4(a_position, 1.0);
v_texture_coordinate = a_texture_coordinate;
v_texture_coordinate_2 = a_texture_coordinate_2;
#if DIRTY_LENS == 1
v_texture_coordinate_3 = a_texture_coordinate_3;
#endif
uniform sampler2D u_texture;
uniform vec2 u_aspect;
varying vec2 v_texture_coordinate;
#define OFFSET 0.5
void main() {
vec4 d = u_aspect.xyxy * vec4(-OFFSET, -OFFSET, OFFSET, OFFSET);
vec3 s;
s = texture2D(u_texture, v_texture_coordinate + d.xy).rgb;
s += texture2D(u_texture, v_texture_coordinate + d.zy).rgb;
s += texture2D(u_texture, v_texture_coordinate + d.xw).rgb;
s += texture2D(u_texture, v_texture_coordinate + d.zw).rgb;
gl_FragColor = vec4(s * .25, 1.0);
attribute vec3 a_position;
attribute vec2 a_texture_coordinate;
varying vec2 v_texture_coordinate;
void main() {
gl_Position = vec4(a_position, 1.0);
v_texture_coordinate = a_texture_coordinate;
vec3 ScreenSpaceDither(vec2 vScreenPos, float time) {
HIGHP vec2 pos = vScreenPos;
HIGHP vec3 vDither = vec3(dot(vec2(171.0, 231.0), pos.xy + vec2(time)));
vDither.rgb =
fract(vDither.rgb / vec3(103.0, 71.0, 97.0)) - vec3(0.5, 0.5, 0.5);
return (vDither.rgb / 256.0);
uniform sampler2D u_texture;
varying vec2 v_texture_coordinate;
void main() {
gl_FragColor = texture2D(u_texture, v_texture_coordinate);
attribute vec3 a_position;
attribute vec2 a_texture_coordinate;
varying vec2 v_texture_coordinate;
void main() {
gl_Position = vec4(a_position, 1.0);
v_texture_coordinate = a_texture_coordinate;
require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2036%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.1%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.36%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A335.5893782416681%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A15%2C%22frequencyJump1Amount%22%3A80%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A40%2C%22squareDutySweep%22%3A90%2C%22flangerOffset%22%3A7%2C%22flangerOffsetSweep%22%3A-1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
sound
require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%20101%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.05%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.6817094673576072%2C%22tremoloDepth%22%3A30%2C%22tremoloFrequency%22%3A23.08729649167001%2C%22frequency%22%3A10000%2C%22frequencySweep%22%3A-3400%2C%22frequencyDeltaSweep%22%3A-1600%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22brownnoise%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
local sound_small = EditedSound(sound, { decay = sound['decay'] * 0.3, amplification = sound['amplification'] * 0.4})
local sound_medium = EditedSound(sound, { decay = sound['decay'] * 0.8, amplification = sound['amplification'] * 0.6})
local sound_large = EditedSound(sound, { decay = sound['decay'] * 1.2, amplification = sound['amplification'] * 0.8})
local sound_extra_large = EditedSound(sound, { decay = sound['decay'] * 2, amplification = sound['amplification'] * 1.2})
sounds = {
sound_small, sound_small,
sound_medium, sound_medium,
sound_large, sound_large,
sound_extra_large, sound_extra_large
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%2058%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.01261453097629528%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A60%2C%22decay%22%3A0.12%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A6.18237283390571%2C%22frequency%22%3A1205.2018266306693%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A18.1%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A65%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A679%2C%22squareDuty%22%3A0%2C%22squareDutySweep%22%3A75%2C%22flangerOffset%22%3A2%2C%22flangerOffsetSweep%22%3A-1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
sound
require("/static/sounds/sound_parser.lua")
playerJoins = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2041%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.004816889159219073%2C%22sustain%22%3A0.04%2C%22sustainPunch%22%3A40%2C%22decay%22%3A0.32%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A279.2720359175022%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A20%2C%22frequencyJump1Amount%22%3A30%2C%22frequencyJump2Onset%22%3A40%2C%22frequencyJump2Amount%22%3A30%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22breaker%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A35%2C%22squareDutySweep%22%3A-65%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A40%7D')
playerLeaves = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2041%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.004816889159219073%2C%22sustain%22%3A0.04%2C%22sustainPunch%22%3A40%2C%22decay%22%3A0.32%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A279.2720359175022%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A20%2C%22frequencyJump1Amount%22%3A-15%2C%22frequencyJump2Onset%22%3A40%2C%22frequencyJump2Amount%22%3A-25%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22breaker%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A35%2C%22squareDutySweep%22%3A-65%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A40%7D')
blitzStarts = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2040%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.03205091668385762%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A2.2145712571950327%2C%22tremoloDepth%22%3A46%2C%22tremoloFrequency%22%3A114%2C%22frequency%22%3A148.04286440437448%2C%22frequencySweep%22%3A4.702583344186605%2C%22frequencyDeltaSweep%22%3A138.51240829180372%2C%22repeatFrequency%22%3A5.355565485232663%2C%22frequencyJump1Onset%22%3A90%2C%22frequencyJump1Amount%22%3A35%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A4%2C%22harmonicsFalloff%22%3A0.29%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A2.5680861535617225%2C%22vibratoFrequency%22%3A28.78360305453461%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A9%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A1800%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A3600%2C%22compression%22%3A1.6%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
playerJoins,
playerLeaves,
blitzStarts,
require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2080%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.24010368396615567%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.24555655597426052%2C%22tremoloDepth%22%3A100%2C%22tremoloFrequency%22%3A30.042245648760993%2C%22frequency%22%3A890.0211438930963%2C%22frequencySweep%22%3A-19.0995248134328%2C%22frequencyDeltaSweep%22%3A-676.9340599725836%2C%22repeatFrequency%22%3A0.7680799721065139%2C%22frequencyJump1Onset%22%3A50%2C%22frequencyJump1Amount%22%3A-45%2C%22frequencyJump2Onset%22%3A15%2C%22frequencyJump2Amount%22%3A-15%2C%22harmonics%22%3A5%2C%22harmonicsFalloff%22%3A0.02%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A5900%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A6700%2C%22compression%22%3A0.8%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2080%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.36%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.8661717290144741%2C%22tremoloDepth%22%3A100%2C%22tremoloFrequency%22%3A30.042245648760993%2C%22frequency%22%3A1400%2C%22frequencySweep%22%3A-1000%2C%22frequencyDeltaSweep%22%3A-336.9411006391876%2C%22repeatFrequency%22%3A6.016231094608498%2C%22frequencyJump1Onset%22%3A50%2C%22frequencyJump1Amount%22%3A-45%2C%22frequencyJump2Onset%22%3A15%2C%22frequencyJump2Amount%22%3A-15%2C%22harmonics%22%3A5%2C%22harmonicsFalloff%22%3A0.02%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A5900%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A6700%2C%22compression%22%3A0.8%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%2053%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.09125843733649464%2C%22sustain%22%3A0.05%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.42464496839802024%2C%22tremoloDepth%22%3A10%2C%22tremoloFrequency%22%3A39%2C%22frequency%22%3A3689.443513874667%2C%22frequencySweep%22%3A-1600%2C%22frequencyDeltaSweep%22%3A-1812.1381594713928%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22pinknoise%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A3%2C%22flangerOffsetSweep%22%3A2%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A0.7000000000000001%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%2030%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.04700406761695319%2C%22sustain%22%3A0.1%2C%22sustainPunch%22%3A10%2C%22decay%22%3A0.3797596652271855%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1040.829028943892%2C%22frequencySweep%22%3A-1378.9539598672575%2C%22frequencyDeltaSweep%22%3A938.5364466120027%2C%22repeatFrequency%22%3A14.558822107330508%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A100%2C%22frequencyJump2Onset%22%3A100%2C%22frequencyJump2Amount%22%3A-35%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A65%2C%22squareDutySweep%22%3A20%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A40%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%2030%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.008769257937429664%2C%22sustain%22%3A0.1%2C%22sustainPunch%22%3A70%2C%22decay%22%3A0.3797596652271855%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1500%2C%22frequencySweep%22%3A1200%2C%22frequencyDeltaSweep%22%3A1600%2C%22repeatFrequency%22%3A14.558822107330508%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A100%2C%22frequencyJump2Onset%22%3A100%2C%22frequencyJump2Amount%22%3A-35%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A65%2C%22squareDutySweep%22%3A20%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A60%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%2057%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.09%2C%22sustainPunch%22%3A40%2C%22decay%22%3A0.15%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1800%2C%22frequencySweep%22%3A800%2C%22frequencyDeltaSweep%22%3A1500%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A95%2C%22squareDutySweep%22%3A25%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A70%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%203%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.2%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.34%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1000%2C%22frequencySweep%22%3A300%2C%22frequencyDeltaSweep%22%3A800%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A490%2C%22vibratoFrequency%22%3A57%2C%22squareDuty%22%3A35%2C%22squareDutySweep%22%3A-95%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://jfxr.frozenfractal.com/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2011%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.12482334943600515%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A5480.312221238149%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A32.7%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.29%2C%22waveform%22%3A%22sawtooth%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A2900%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A1700%2C%22highPassCutoffSweep%22%3A4800%2C%22compression%22%3A1.9000000000000001%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound.amplification = 0.2
sounds = {
sound,
EditedSound(sound, { frequency = 1.01 * sound['frequency']}),
EditedSound(sound, { frequency = 1.02 * sound['frequency']}),
EditedSound(sound, { frequency = 1.03 * sound['frequency']}),
EditedSound(sound, { frequency = 1.04 * sound['frequency']}),
}require("/static/sounds/sound_parser.lua")
local sound = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2055%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.00847803607312736%2C%22sustain%22%3A0.10117194037542676%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.5882281660646376%2C%22tremoloDepth%22%3A16%2C%22tremoloFrequency%22%3A5.907804237568947%2C%22frequency%22%3A1900%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A95%2C%22squareDutySweep%22%3A-60%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {}
local freqs = {1.5, 1.0, 0.5}
for k, freq in pairs(freqs) do
table.insert(sounds, EditedSound(sound, { frequency = freq * sound['frequency']}))
end
require("/static/sounds/sound_parser.lua")
local sound = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2055%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.00847803607312736%2C%22sustain%22%3A0.04291719558355078%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.04262045289165051%2C%22tremoloDepth%22%3A16%2C%22tremoloFrequency%22%3A5.907804237568947%2C%22frequency%22%3A1900%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A95%2C%22squareDutySweep%22%3A-60%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {}
local freqs = {1.5, 1.55, 1.6, 1.0, 1.05, 1.1, 0.5, 0.55, 0.6}
for k, freq in pairs(freqs) do
table.insert(sounds, EditedSound(sound, { frequency = freq * sound['frequency']}))
end
require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%2030%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.04700406761695319%2C%22sustain%22%3A0.1%2C%22sustainPunch%22%3A10%2C%22decay%22%3A0.3797596652271855%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A591.5631725811928%2C%22frequencySweep%22%3A-1378.9539598672575%2C%22frequencyDeltaSweep%22%3A938.5364466120027%2C%22repeatFrequency%22%3A14.558822107330508%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A100%2C%22frequencyJump2Onset%22%3A100%2C%22frequencyJump2Amount%22%3A-35%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A65%2C%22squareDutySweep%22%3A20%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A40%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20149%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.010395557486256646%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.02753274243674575%2C%22tremoloDepth%22%3A66%2C%22tremoloFrequency%22%3A620%2C%22frequency%22%3A10.000000000000021%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A5%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A8500%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A6400%2C%22highPassCutoffSweep%22%3A6400%2C%22compression%22%3A1.2000000000000002%2C%22normalization%22%3Atrue%2C%22amplification%22%3A10%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound,
EditedSound(sound, { amplification = 2 * sound['amplification']}),
EditedSound(sound, { amplification = 3 * sound['amplification']}),
EditedSound(sound, { amplification = 4 * sound['amplification']}),
EditedSound(sound, { amplification = 5 * sound['amplification']}),
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%2024%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.011645392447177105%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.2531723031001323%2C%22tremoloDepth%22%3A40%2C%22tremoloFrequency%22%3A29.861028141578867%2C%22frequency%22%3A522.7338358975004%2C%22frequencySweep%22%3A4810.088732875569%2C%22frequencyDeltaSweep%22%3A-6211.430186470181%2C%22repeatFrequency%22%3A2.378175646744748%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sawtooth%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A6.45006522619209%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A41%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%2024%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.007549734984274137%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.11362387647780614%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A0%2C%22frequency%22%3A531.8839328327291%2C%22frequencySweep%22%3A-8.070631324724001%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sawtooth%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A999.999999999997%2C%22vibratoFrequency%22%3A3.966784058938268%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A50%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound,
EditedSound(sound, { frequency = 1.1 * sound['frequency']}),
EditedSound(sound, { frequency = 1.2 * sound['frequency']}),
EditedSound(sound, { frequency = 1.3 * sound['frequency']}),
EditedSound(sound, { frequency = 1.4 * sound['frequency']}),
}require("/static/sounds/sound_parser.lua")
buildup_start = parseSound(
'https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Jump%202%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A1.7%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.38%2C%22tremoloDepth%22%3A100%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A74.92993793098033%2C%22frequencySweep%22%3A80.37078440787802%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A70%2C%22squareDutySweep%22%3A-85%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A3000%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
buildup_end = parseSound(
'https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Jump%202%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.4541150478250584%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.38%2C%22tremoloDepth%22%3A100%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A27.900334206385565%2C%22frequencySweep%22%3A-14.633017502355589%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A70%2C%22squareDutySweep%22%3A-85%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A3000%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
blip = parseSound(
'https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Blip%2Fselect%2040%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.027103473098891273%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.02%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A641.3198406557278%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A1%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A75%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A80%7D')
blip2 = parseSound(
'https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Blip%2Fselect%2040%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.027103473098891273%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.02%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1014.0015034059907%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A1%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A75%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A80%7D')
rarity_sound = parseSound(
'https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2020%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.005867105390340299%2C%22sustain%22%3A0.18105782222833677%2C%22sustainPunch%22%3A80%2C%22decay%22%3A0.23%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A200%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A1.4511258080261773%2C%22frequencyJump1Onset%22%3A20%2C%22frequencyJump1Amount%22%3A100%2C%22frequencyJump2Onset%22%3A55%2C%22frequencyJump2Amount%22%3A100%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A-85%2C%22flangerOffset%22%3A7%2C%22flangerOffsetSweep%22%3A1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
buildup_start,
buildup_end,
blip,
blip2,
rarity_sound,
EditedSound(rarity_sound, { frequency = 2 * rarity_sound['frequency'] }),
EditedSound(rarity_sound, { frequency = 3 * rarity_sound['frequency'] }),
EditedSound(rarity_sound, { frequency = 4 * rarity_sound['frequency'] }),
EditedSound(rarity_sound, { frequency = 5 * rarity_sound['frequency'] }),
EditedSound(rarity_sound, { frequency = 6 * rarity_sound['frequency'] }),
EditedSound(rarity_sound, { frequency = 7 * rarity_sound['frequency'] })
require("/static/sounds/sound_parser.lua")
local sound = parseSound('https://jfxr.frozenfractal.com/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%203%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.011980041754348303%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.40748561598957944%2C%22tremoloDepth%22%3A31%2C%22tremoloFrequency%22%3A75.3780044915171%2C%22frequency%22%3A2944.105494158815%2C%22frequencySweep%22%3A-2246.5817293789587%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A23%2C%22frequencyJump1Onset%22%3A85%2C%22frequencyJump1Amount%22%3A80%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A1%2C%22harmonicsFalloff%22%3A0.43%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A130%2C%22vibratoFrequency%22%3A260%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A1000%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A4200%2C%22compression%22%3A2%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
local sound2 = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2061%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.0031388234762279588%2C%22sustain%22%3A0.8%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.4%2C%22tremoloDepth%22%3A94%2C%22tremoloFrequency%22%3A83%2C%22frequency%22%3A5802.953966110877%2C%22frequencySweep%22%3A9999.999999999698%2C%22frequencyDeltaSweep%22%3A1074.8440757272579%2C%22repeatFrequency%22%3A10%2C%22frequencyJump1Onset%22%3A20%2C%22frequencyJump1Amount%22%3A50%2C%22frequencyJump2Onset%22%3A60%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A0%2C%22squareDuty%22%3A5%2C%22squareDutySweep%22%3A-10%2C%22flangerOffset%22%3A17%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A110%7D')
sound.amplification = 0.4
sound2.amplification = 0.4
sounds = {
sound,
sound2
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%2058%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.004187285823794795%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.10494719685166554%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A63.21417625667996%2C%22frequency%22%3A591.9555660616431%2C%22frequencySweep%22%3A-378.5937451966996%2C%22frequencyDeltaSweep%22%3A-225.5296590739646%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A74.1976500939835%2C%22vibratoFrequency%22%3A30.621596746441927%2C%22squareDuty%22%3A5%2C%22squareDutySweep%22%3A-15%2C%22flangerOffset%22%3A6%2C%22flangerOffsetSweep%22%3A-4%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A50%7D')
sounds = {
sound,
EditedSound(sound, { frequency = 1.1 * sound['frequency']}),
EditedSound(sound, { frequency = 1.2 * sound['frequency']}),
EditedSound(sound, { frequency = 1.3 * sound['frequency']}),
require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20143%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.3474092839688123%2C%22sustainPunch%22%3A90%2C%22decay%22%3A0.27791276783770935%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A2220.1109316817992%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A-3200%2C%22repeatFrequency%22%3A84.4%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A380%2C%22vibratoFrequency%22%3A927%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A50%2C%22flangerOffsetSweep%22%3A50%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A4800%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A4900%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound_large = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20143%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.5510870360395992%2C%22sustainPunch%22%3A90%2C%22decay%22%3A0.489631225956775%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A2220.1109316817992%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A-3200%2C%22repeatFrequency%22%3A84.4%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A380%2C%22vibratoFrequency%22%3A927%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A50%2C%22flangerOffsetSweep%22%3A50%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A4800%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A4900%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sound_large['vibratoDepth'] = sound_large['vibratoDepth'] / 100
sounds = {
EditedSound(sound, { frequency = 3.0 * sound['frequency']}),
EditedSound(sound, { frequency = 2.2 * sound['frequency']}),
EditedSound(sound, { frequency = 1.7 * sound['frequency']}),
EditedSound(sound, { frequency = 1.3 * sound['frequency']}),
sound,
EditedSound(sound_large, { frequency = 3.0 * sound_large['frequency']}),
EditedSound(sound_large, { frequency = 2.2 * sound_large['frequency']}),
EditedSound(sound_large, { frequency = 1.7 * sound_large['frequency']}),
EditedSound(sound_large, { frequency = 1.3 * sound_large['frequency']}),
sound_large,
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20143%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.00209003640129235%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.1%2C%22tremoloDepth%22%3A2%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A2400%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A-3500%2C%22repeatFrequency%22%3A86.10000000000001%2C%22frequencyJump1Onset%22%3A30%2C%22frequencyJump1Amount%22%3A5%2C%22frequencyJump2Onset%22%3A70%2C%22frequencyJump2Amount%22%3A5%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.54%2C%22waveform%22%3A%22sawtooth%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A540%2C%22vibratoFrequency%22%3A878%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A4000%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A700%2C%22highPassCutoffSweep%22%3A5300%2C%22compression%22%3A1.2000000000000002%2C%22normalization%22%3Afalse%2C%22amplification%22%3A70%7D')
sound_large = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20143%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.00209003640129235%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.1613601469126562%2C%22tremoloDepth%22%3A23%2C%22tremoloFrequency%22%3A337.4675740124287%2C%22frequency%22%3A2400%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A-4034.673416093027%2C%22repeatFrequency%22%3A86.10000000000001%2C%22frequencyJump1Onset%22%3A30%2C%22frequencyJump1Amount%22%3A5%2C%22frequencyJump2Onset%22%3A70%2C%22frequencyJump2Amount%22%3A5%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0%2C%22waveform%22%3A%22sawtooth%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A540%2C%22vibratoFrequency%22%3A878%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A-38%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A4000%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A700%2C%22highPassCutoffSweep%22%3A5300%2C%22compression%22%3A1.2000000000000002%2C%22normalization%22%3Atrue%2C%22amplification%22%3A150%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sound_large['vibratoDepth'] = sound_large['vibratoDepth'] / 100
sounds = {
EditedSound(sound, { frequency = 3.0 * sound['frequency']}),
EditedSound(sound, { frequency = 2.2 * sound['frequency']}),
EditedSound(sound, { frequency = 1.7 * sound['frequency']}),
EditedSound(sound, { frequency = 1.3 * sound['frequency']}),
sound,
EditedSound(sound_large, { frequency = 3.0 * sound_large['frequency']}),
EditedSound(sound_large, { frequency = 2.2 * sound_large['frequency']}),
EditedSound(sound_large, { frequency = 1.7 * sound_large['frequency']}),
EditedSound(sound_large, { frequency = 1.3 * sound_large['frequency']}),
sound_large,
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20148%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.01530027104102527%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.33645700145261226%2C%22tremoloDepth%22%3A99%2C%22tremoloFrequency%22%3A845%2C%22frequency%22%3A1791.6090355034862%2C%22frequencySweep%22%3A100%2C%22frequencyDeltaSweep%22%3A6800%2C%22repeatFrequency%22%3A34%2C%22frequencyJump1Onset%22%3A5%2C%22frequencyJump1Amount%22%3A50%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.63%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A16%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A2400%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A8800%2C%22highPassCutoffSweep%22%3A8700%2C%22compression%22%3A0.8%2C%22normalization%22%3Atrue%2C%22amplification%22%3A10%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound,
EditedSound(sound, { frequency = 2 * sound['frequency']}),
EditedSound(sound, { frequency = 3 * sound['frequency']}),
EditedSound(sound, { frequency = 4 * sound['frequency']}),
EditedSound(sound, { frequency = 5 * sound['frequency']}),
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%201%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.04046658395212632%2C%22sustain%22%3A0.18313447957526985%2C%22sustainPunch%22%3A70%2C%22decay%22%3A0.25985006734041427%2C%22tremoloDepth%22%3A10%2C%22tremoloFrequency%22%3A24%2C%22frequency%22%3A4000%2C%22frequencySweep%22%3A1100%2C%22frequencyDeltaSweep%22%3A-5400%2C%22repeatFrequency%22%3A14.324796907956067%2C%22frequencyJump1Onset%22%3A35%2C%22frequencyJump1Amount%22%3A-20%2C%22frequencyJump2Onset%22%3A65%2C%22frequencyJump2Amount%22%3A15%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.51%2C%22waveform%22%3A%22tangent%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A652.8071841570139%2C%22vibratoFrequency%22%3A85%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A10%2C%22flangerOffset%22%3A3%2C%22flangerOffsetSweep%22%3A5%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A1%2C%22lowPassCutoff%22%3A22000%2C%22lowPassCutoffSweep%22%3A3000%2C%22highPassCutoff%22%3A2800%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%201%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.04%2C%22sustainPunch%22%3A70%2C%22decay%22%3A0.25985006734041427%2C%22tremoloDepth%22%3A10%2C%22tremoloFrequency%22%3A24%2C%22frequency%22%3A4000%2C%22frequencySweep%22%3A1100%2C%22frequencyDeltaSweep%22%3A-5400%2C%22repeatFrequency%22%3A3.2%2C%22frequencyJump1Onset%22%3A35%2C%22frequencyJump1Amount%22%3A-20%2C%22frequencyJump2Onset%22%3A65%2C%22frequencyJump2Amount%22%3A15%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.51%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A652.8071841570139%2C%22vibratoFrequency%22%3A85%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A10%2C%22flangerOffset%22%3A3%2C%22flangerOffsetSweep%22%3A5%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A1%2C%22lowPassCutoff%22%3A22000%2C%22lowPassCutoffSweep%22%3A3000%2C%22highPassCutoff%22%3A2800%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A40%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
require("/static/sounds/sound_parser.lua")
local sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%204%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.03864843123629602%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.03436250016386322%2C%22tremoloDepth%22%3A26%2C%22tremoloFrequency%22%3A22.76515137304129%2C%22frequency%22%3A5784.541211426664%2C%22frequencySweep%22%3A-1900%2C%22frequencyDeltaSweep%22%3A-1000%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A460%2C%22vibratoFrequency%22%3A19%2C%22squareDuty%22%3A40%2C%22squareDutySweep%22%3A-45%2C%22flangerOffset%22%3A8%2C%22flangerOffsetSweep%22%3A1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A10%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
local sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2097%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.008392105010159634%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.3570486724098314%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A77.38134685268385%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A50.2%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A30%2C%22squareDutySweep%22%3A15%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1.4000000000000001%2C%22normalization%22%3Atrue%2C%22amplification%22%3A50%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
local sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%204%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.07092163118941519%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.03436250016386322%2C%22tremoloDepth%22%3A26%2C%22tremoloFrequency%22%3A22.76515137304129%2C%22frequency%22%3A3222.243443733863%2C%22frequencySweep%22%3A-1900%2C%22frequencyDeltaSweep%22%3A-1000%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A460%2C%22vibratoFrequency%22%3A19%2C%22squareDuty%22%3A40%2C%22squareDutySweep%22%3A-45%2C%22flangerOffset%22%3A8%2C%22flangerOffsetSweep%22%3A1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A10%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
local sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%204%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.03864843123629602%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.03436250016386322%2C%22tremoloDepth%22%3A26%2C%22tremoloFrequency%22%3A22.76515137304129%2C%22frequency%22%3A3222.243443733863%2C%22frequencySweep%22%3A-1900%2C%22frequencyDeltaSweep%22%3A-1000%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sawtooth%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A460%2C%22vibratoFrequency%22%3A19%2C%22squareDuty%22%3A40%2C%22squareDutySweep%22%3A-45%2C%22flangerOffset%22%3A8%2C%22flangerOffsetSweep%22%3A1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A10%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2029%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.09%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.38%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A800%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A20%2C%22frequencyJump1Amount%22%3A95%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A15%2C%22flangerOffset%22%3A7%2C%22flangerOffsetSweep%22%3A5%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sound['amplification'] = sound['amplification'] / 2
sounds = {
EditedSound(sound, { frequency = 1.3 * sound['frequency'], sustain = 0.8 * sound['sustain'], decay = 0.8 * sound['decay']}),
EditedSound(sound, { frequency = 1.6 * sound['frequency']}),
EditedSound(sound, { frequency = 2 * sound['frequency']}),
EditedSound(sound, { frequency = 2.5 * sound['frequency']}),
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://jfxr.frozenfractal.com/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%201%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.011980041754348303%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.17871597382963245%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A130.77633973709217%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A65.12860532570113%2C%22frequencyJump1Onset%22%3A30%2C%22frequencyJump1Amount%22%3A60%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22square%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A5400%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A6100%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1.9000000000000001%2C%22normalization%22%3Atrue%2C%22amplification%22%3A70%7D')
sound.amplification = 0.2
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2074%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.002929262406048405%2C%22sustain%22%3A0.027103473098891273%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.10317873674571576%2C%22tremoloDepth%22%3A100%2C%22tremoloFrequency%22%3A42.70312798727175%2C%22frequency%22%3A1836.2812921322147%2C%22frequencySweep%22%3A-3581.144195028524%2C%22frequencyDeltaSweep%22%3A1899.8747816597383%2C%22repeatFrequency%22%3A44.7%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A2%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A330%2C%22vibratoFrequency%22%3A618%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A10%2C%22flangerOffsetSweep%22%3A-12%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A1900%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A7000%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1.5%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
EditedSound(sound, { frequency = 1.1 * sound['frequency']}),
EditedSound(sound, { frequency = 1.2 * sound['frequency']}),
EditedSound(sound, { frequency = 1.3 * sound['frequency']}),
EditedSound(sound, { frequency = 1.5 * sound['frequency']}),
}require("/static/sounds/sound_parser.lua")
sound = parseSound("https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Hit%2Fhurt%2065%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.04%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.09%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A330.6790617449344%2C%22frequencySweep%22%3A-5.852199042929213%2C%22frequencyDeltaSweep%22%3A-638.7357387013154%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A13500%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D")
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}function split(str, pat)
local t = {}
local fpat = "(.-)" .. pat
local last_end = 1
local s, e, cap = str:find(fpat, 1)
while s do
if s ~= 1 or cap ~= "" then
table.insert(t,cap)
end
last_end = e+1
s, e, cap = str:find(fpat, last_end)
end
if last_end <= #str then
cap = str:sub(last_end)
table.insert(t, cap)
end
return t
end
function parseSound(link)
local parts = split(link, '%%22')
local sound = {}
for i = 2, #parts,2 do
local value = parts[i + 1]:sub(4, -4)
if parts[i] == 'waveform' then
value = parts[i + 2]
end
if parts[i] == 'amplification' then
value = value / 100.0
end
if value == "true" then
value = true
end
if value == "false" then
value = false
end
sound[parts[i]] = value
end
return sound
end
function EditedSound(sound, new_kvs)
local sound_copy = {}
for k,v in pairs(sound) do
sound_copy[k] = v
end
for k,v in pairs(new_kvs) do
sound_copy[k] = v
end
return sound_copy
end
require("/static/sounds/sound_parser.lua")
spawn = parseSound('https://jfxr.frozenfractal.com/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%205%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.03334546882244038%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.729817627027376%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A13.026851976748725%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A283.04349294364454%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A40%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A3%2C%22harmonicsFalloff%22%3A1%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A1.7818092137200097%2C%22squareDuty%22%3A5%2C%22squareDutySweep%22%3A70%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
taken = parseSound('https://jfxr.frozenfractal.com/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Powerup%202%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.06958909458643792%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.5352888926790611%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A132.46190238683764%2C%22frequencySweep%22%3A638.7357387013108%2C%22frequencyDeltaSweep%22%3A1119.6587998542093%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A740%2C%22vibratoFrequency%22%3A794%2C%22squareDuty%22%3A100%2C%22squareDutySweep%22%3A55%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {
spawn,
taken
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%2025%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.016429829069546154%2C%22sustain%22%3A0.07%2C%22sustainPunch%22%3A40%2C%22decay%22%3A0.44412399254043633%2C%22tremoloDepth%22%3A41%2C%22tremoloFrequency%22%3A67%2C%22frequency%22%3A6169.045083325116%2C%22frequencySweep%22%3A-3970.1808853040093%2C%22frequencyDeltaSweep%22%3A-1600%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A4%2C%22flangerOffsetSweep%22%3A2%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%2024%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.007549734984274137%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.0965149082732073%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1595.2910634328282%2C%22frequencySweep%22%3A-1025.187503860259%2C%22frequencyDeltaSweep%22%3A1920.3997896020855%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%2015%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.03%2C%22sustainPunch%22%3A10%2C%22decay%22%3A0.03%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1000%2C%22frequencySweep%22%3A-1600%2C%22frequencyDeltaSweep%22%3A-900%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A60%2C%22vibratoFrequency%22%3A100%2C%22squareDuty%22%3A75%2C%22squareDutySweep%22%3A-25%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Explosion%2024%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.007549734984274137%2C%22sustain%22%3A0.030327369592769493%2C%22sustainPunch%22%3A20%2C%22decay%22%3A0.38734089005229455%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A1773.1731737706202%2C%22frequencySweep%22%3A1735.8966567868467%2C%22frequencyDeltaSweep%22%3A1920.3997896020855%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22triangle%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20143%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.27791276783770935%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A2220.1109316817992%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A-3200%2C%22repeatFrequency%22%3A2.571798538448858%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22breaker%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A335.6405723920322%2C%22vibratoFrequency%22%3A927%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A50%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A4800%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A4900%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2080%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.022179746558918412%2C%22sustain%22%3A0.17159585738270167%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.3216986709000489%2C%22tremoloDepth%22%3A100%2C%22tremoloFrequency%22%3A16.235327747797747%2C%22frequency%22%3A152.48851691082805%2C%22frequencySweep%22%3A-126.75154225454739%2C%22frequencyDeltaSweep%22%3A3.171983246641209%2C%22repeatFrequency%22%3A0.7680799721065139%2C%22frequencyJump1Onset%22%3A50%2C%22frequencyJump1Amount%22%3A-45%2C%22frequencyJump2Onset%22%3A15%2C%22frequencyJump2Amount%22%3A-15%2C%22harmonics%22%3A5%2C%22harmonicsFalloff%22%3A0.02%2C%22waveform%22%3A%22whistle%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A60.4971342890153%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A5900%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A6700%2C%22compression%22%3A0.8%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%2062%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A1.205837728284206%2C%22tremoloDepth%22%3A56%2C%22tremoloFrequency%22%3A500%2C%22frequency%22%3A3250.2779947542112%2C%22frequencySweep%22%3A5190.520498321347%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22breaker%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A580%2C%22vibratoFrequency%22%3A620%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A15%2C%22flangerOffsetSweep%22%3A9%2C%22bitCrush%22%3A4%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A800%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A2800%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2011%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.08%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.12%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A900%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A25%2C%22frequencyJump1Amount%22%3A30%2C%22frequencyJump2Onset%22%3A30%2C%22frequencyJump2Amount%22%3A50%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A15%2C%22squareDutySweep%22%3A80%2C%22flangerOffset%22%3A5%2C%22flangerOffsetSweep%22%3A-2%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Random%20290%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.12741139004919222%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.22465523259925013%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A735.0671774099924%2C%22frequencySweep%22%3A0%2C%22frequencyDeltaSweep%22%3A0%2C%22repeatFrequency%22%3A29.200000000000003%2C%22frequencyJump1Onset%22%3A60%2C%22frequencyJump1Amount%22%3A-70%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A4%2C%22harmonicsFalloff%22%3A0.21%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Afalse%2C%22vibratoDepth%22%3A0%2C%22vibratoFrequency%22%3A10%2C%22squareDuty%22%3A50%2C%22squareDutySweep%22%3A0%2C%22flangerOffset%22%3A0%2C%22flangerOffsetSweep%22%3A0%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A200%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A6700%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sounds = {}
local freq = sound['frequency']
for i = 0,9 do
table.insert(sounds, EditedSound(sound, { frequency = freq}))
freq = freq * 1.15
end
require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%204%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.26560217982318624%2C%22sustainPunch%22%3A80%2C%22decay%22%3A0.06%2C%22tremoloDepth%22%3A33%2C%22tremoloFrequency%22%3A1.2914778194736987%2C%22frequency%22%3A2000%2C%22frequencySweep%22%3A-1900%2C%22frequencyDeltaSweep%22%3A-1000%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A460%2C%22vibratoFrequency%22%3A19%2C%22squareDuty%22%3A40%2C%22squareDutySweep%22%3A-45%2C%22flangerOffset%22%3A8%2C%22flangerOffsetSweep%22%3A1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%204%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0%2C%22sustain%22%3A0.08668806962636477%2C%22sustainPunch%22%3A10%2C%22decay%22%3A0.03436250016386322%2C%22tremoloDepth%22%3A33%2C%22tremoloFrequency%22%3A1.2914778194736987%2C%22frequency%22%3A2000%2C%22frequencySweep%22%3A-1900%2C%22frequencyDeltaSweep%22%3A-1000%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A460%2C%22vibratoFrequency%22%3A19%2C%22squareDuty%22%3A40%2C%22squareDutySweep%22%3A-45%2C%22flangerOffset%22%3A8%2C%22flangerOffsetSweep%22%3A1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/index.html#%7B%22_version%22%3A1%2C%22_name%22%3A%22Laser%2Fshoot%204%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.0032436204310872796%2C%22sustain%22%3A0%2C%22sustainPunch%22%3A10%2C%22decay%22%3A0.03436250016386322%2C%22tremoloDepth%22%3A33%2C%22tremoloFrequency%22%3A1.2914778194736987%2C%22frequency%22%3A2000%2C%22frequencySweep%22%3A-1900%2C%22frequencyDeltaSweep%22%3A-1000%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A33%2C%22frequencyJump1Amount%22%3A0%2C%22frequencyJump2Onset%22%3A66%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A0%2C%22harmonicsFalloff%22%3A0.5%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A460%2C%22vibratoFrequency%22%3A19%2C%22squareDuty%22%3A40%2C%22squareDutySweep%22%3A-45%2C%22flangerOffset%22%3A8%2C%22flangerOffsetSweep%22%3A1%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A70%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
}require("/static/sounds/sound_parser.lua")
sound = parseSound('https://pewpew.live/jfxr/#%7B%22_version%22%3A1%2C%22_name%22%3A%22Pickup%2Fcoin%2058%22%2C%22_locked%22%3A%5B%5D%2C%22sampleRate%22%3A44100%2C%22attack%22%3A0.0063756775039802704%2C%22sustain%22%3A0.015581890432665668%2C%22sustainPunch%22%3A0%2C%22decay%22%3A0.11113993425962443%2C%22tremoloDepth%22%3A0%2C%22tremoloFrequency%22%3A10%2C%22frequency%22%3A159.21748497589118%2C%22frequencySweep%22%3A838.1697854174453%2C%22frequencyDeltaSweep%22%3A4164.93149019925%2C%22repeatFrequency%22%3A0%2C%22frequencyJump1Onset%22%3A20%2C%22frequencyJump1Amount%22%3A35%2C%22frequencyJump2Onset%22%3A4.4291850240000004e-17%2C%22frequencyJump2Amount%22%3A0%2C%22harmonics%22%3A5%2C%22harmonicsFalloff%22%3A0%2C%22waveform%22%3A%22sine%22%2C%22interpolateNoise%22%3Atrue%2C%22vibratoDepth%22%3A58.23218835450737%2C%22vibratoFrequency%22%3A114.9730557578518%2C%22squareDuty%22%3A100%2C%22squareDutySweep%22%3A-30%2C%22flangerOffset%22%3A8%2C%22flangerOffsetSweep%22%3A-3%2C%22bitCrush%22%3A16%2C%22bitCrushSweep%22%3A0%2C%22lowPassCutoff%22%3A22050%2C%22lowPassCutoffSweep%22%3A0%2C%22highPassCutoff%22%3A0%2C%22highPassCutoffSweep%22%3A0%2C%22compression%22%3A1%2C%22normalization%22%3Atrue%2C%22amplification%22%3A100%7D')
sound['vibratoDepth'] = sound['vibratoDepth'] / 100
sounds = {
sound
؃y
؃y
ؓy
=T=
W=
W=
W=
SU
OV=
V=
V=
V=
V=
ɪ{wү>
DU
P=
P=
P=
P=
P=
P=
P=
ɫ{OnU=
nU=
^U
U=
٪;ɪ;yW=
SQ=
WU=
zHBA|