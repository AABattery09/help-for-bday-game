

function _init()
	startscreen()
	map_setup()
	
	t=0
	p=makespr()
	
	p.x=6*8
	p.y=3*8
	
--	p.ox=8
	--p.oy=8
	p.spr=4
	p.sprw=2
	p.sprh=2
	retpol()
	kafka()
	beyblade()
	merry()
	ralsei()
	wind={}
--	talkwind=nil
end



function _update()
t+=1
	if mode=="start" then
		updstart()
		elseif mode=="game" then
			updgame()
		else
	end
end



function _draw()

	if mode=="start" then
		drwstart()
		elseif mode=="game" then
			drwgame()
		else
	end
	--	drawind()

end

--functions?

function startscreen()
	mode="start"
	music(0)

end

function blink(col1,col2,rate)
 if t%rate<rate/2 then
 return col1
 else
 return col2
 end

end


--player & friends

function drwmyspr(myspr)
	spr(myspr.spr,myspr.x,myspr.y,myspr.sprw,myspr.sprh)
end

function makespr()
	local myspr={}
	myspr.x=0
	myspr.y=0
	myspr.flash=0
	myspr.aniframe=1
	myspr.spr=0
	myspr.sprw=1
	myspr.sprh=1
	myspr.colw=8
	myspr.colh=8
	return myspr
end

function retpol()
at=makespr()
at.spr=70
at.x=80
at.y=190
at.sprw=2
at.sprh=2
at.colw=2
at.colh=2
end

function kafka()
--288,148
	jon=makespr()
	jon.spr=72
	jon.x=292
	jon.y=200
	jon.sprw=1
	jon.sprh=1
	jon.colw=1
	jon.colh=1
end

function beyblade()
--444,24
bey=makespr()
	bey.spr=64
	bey.x=442
	bey.y=20
	bey.sprw=2
	bey.sprh=2
	bey.colw=2
	bey.colh=2
end

function merry()
--615,24)
slush=makespr()
	slush.spr=75
	slush.x=600
	slush.y=25
	slush.sprw=1
	slush.sprh=1
	slush.colw=1
	slush.colh=1
end

function ralsei()
	ral=makespr()
	ral.spr=76
	ral.x=76*8
	ral.y=22*8
	ral.sprw=2
	ral.sprh=2
	ral.colw=2
	ral.colh=2
end

function moveplayer()

	lx=p.x
	ly=p.y
	if btn(⬅️) then
		p.x-=1
		p.spr=6
		p.spr+=2
	
		if p.spr>8 then
			p.spr=6
		end
		
		
	end
		
	if btn(➡️) then
		p.x+=1
		p.spr=6

	end
	
	if btn(⬆️) then
		p.y-=1
		p.spr=10
	end
	
	if btn(⬇️) then
		p.y+=1
		p.spr=4
	end
	
--[[	if can_move(p.x,p.y) then
			p.x=mid(0,p.x,127)
			p.y=mid(0,p.y,127)
	end]]
	
	if collide() then p.x=lx end
	
	if collide() then p.y=ly end
end

function collide()
	local tl={x=p.x+7,y=p.y+7}
	local br={x=p.x+7,y=p.y+7}
	
	local c1=fget(mget(tl.x/8,tl.y/8),0)
	local c2=fget(mget(tl.x/8,br.y/8),0)
	local c3=fget(mget(br.x/8,tl.y/8),0)
	local c4=fget(mget(br.x/8,br.y/8),0)
	
	return c1 or c2 or c3 or c4
	
end

--update

function updstart()
	if btn(❎)==false and btn(🅾️)==false then
		btnreleased=true
	end
	
	if btnreleased then
		if btnp(❎) or btnp(🅾️) then
			mode="game"
		
			btnreleased=false
		end
	end
end

function updgame()
--	p.x=p.ox
	--p.y=p.oy

	moveplayer()

	if p.y>=185 and p.y<=198 then
		--if btnp(❎) then

			showmsg({"hello how"})
		if talkwind!=nil then
			if btnp(🅾️) then
				talkwind.dur=0
				talkwind=nil
		--	end
		end
	end
end
end

--draw

function drwstart()
	cls()
	print("happy birthday ryan!",30,40,blink(9,7,12))
	print("❎ or 🅾️ to continue",30,60,7)
	spr(4,64,70,2,2)
end

function drwgame()
	cls()
	
	drawmap()
	drwmyspr(p)
	print(p.y,p.x+5,p.y-5,7)

	drwmyspr(at)
	drwmyspr(jon)
	drwmyspr(bey)
	drwmyspr(slush)
	drwmyspr(ral)
	drawind()	
	


end

--map

function drawmap()
	mapx=flr(p.x/128)*16
	mapy=flr(p.y/128)*16

	camera(mapx*8,mapy*8)
	
	map(0,0,0,0,128,64)
	

end

function map_setup()
	wall=0
	anim1=1
	anim2=2
	win=3
end

--text boxes

function rectfill2(_x,_y,_w,_h,_col)
rectfill(_x,_y,_w-1,_h-1,_col)
end
function addwind(_x,_y,_w,_h,_txt)
	local w={x=_x,
										y=_y,
										w=_w,
										h=_h,
										txt=_txt}
	add(wind,w)
	return w
end

function drawind()
	for w in all(wind) do
		local wx,wy,ww,wh=w.x,w.y,w.w,w.h
		rectfill2(wx,wy,ww,wh,6)
		rectfill2(wx+1,wy+1,ww-2,wh-2,1)
		wx+=4
		wy+=4
		clip(wx,wy,ww-8,wh-8)
		for i=1,#w.txt do
			local txt=w.txt[i]
			print(txt,wx,wy,7)
			wy+=6
		end
		if w.dur!=nil then
			w.dur-=1
			if w.dur<=0 then
				local dif=w.h/4
				w.y+=dif/2
				w.h-=dif
				if w.dur<1 then
					del(wind,w)
					
				end
			end
		end
	end
end


function showmsg(txt)
	talkwind=addwind(p.x-30,p.y+20,p.x+50,p.y+50,txt)
	--talkwind.butt=true
end




