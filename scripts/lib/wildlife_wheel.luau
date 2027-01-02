return function(A,Draw,wheel,petMarks,wheelOps,trickSlots,wheelEn,wheelRu,trickEn,trickRu)
  if not wheel.open or not wheel.pet or not wheel.allowed then return end
  local cx,cy=Draw.width()/2,Draw.height()/2
  local r=math.min(cx,cy)*.56
  local en=wheel.lang~="ru"
  local tricks=wheel.trickPage
  local pack=wheel.packPage
  local slots=pack and A.packOps or tricks and trickSlots or wheelOps
  local labels=pack and (en and {"Follow","Stay","Home","Attack","Fetch","Return"} or {"За мной","Ждать","Домой","Атаковать","Взять","Вернуть"}) or tricks and (en and trickEn or trickRu) or (en and wheelEn or wheelRu)
  local white={245,250,255,1}
  local function textAt(t,x,y,size,c)
   if Draw.need_text(t) then Draw.text(t,x,y-size*.5,{size=size,align="center",color=c or white}) end
  end
  local disc=Draw.picture and Draw.image and Draw.picture("wildlife_disc.png","wildlife_disc_1024")
  local function disk(x,y,radius,color)
   if disc and radius>64 then
    Draw.image(disc,x-radius,y-radius,2*radius,2*radius,color)
    return
   end
   Draw.round_rect(x-radius,y-radius,2*radius,2*radius,radius,color)
  end
  local mint={92,240,201,1}
  local muted={146,162,174,1}
  local dark={9,21,31,1}
  local function fit(t,x,y,size,limit,color)
   textAt(t,x,y,size*math.min(1,limit/math.max(1,Draw.measure(t,size))),color)
  end
  disk(cx,cy,r*1.006,{70,108,124,1})
  disk(cx,cy,r,{15,32,45,1})
  local blue={79,198,255,1}
  for i=1,#slots do
   local angle=(i-1)*2*math.pi/#slots-math.pi/2
   local x,y=cx+math.cos(angle)*r*.714,cy+math.sin(angle)*r*.714
   local enabled=wheel.allowed[i]
   local selected=i==wheel.choice and enabled
   local keyY=y-r*.072
   disk(x,keyY,r*.082,selected and blue or (enabled and (tricks and i==8 and {136,65,45,1} or {44,75,92,1}) or {32,49,63,1}))
   textAt(tostring(i),x,keyY-r*.009,r*.095,selected and dark or (enabled and white or muted))
   local label=not tricks and i==9 and wheel.putDown and (en and "Put down" or "Опустить") or labels[i]
   fit(A.tr(wheel.lang,label,label),x,y+r*.092,r*.09,r*.405,enabled and white or muted)
  end
  disk(cx,cy,r*.432,{65,116,122,1})
  disk(cx,cy,r*.422,dark)
  -- Compact mirrored species pictograms, prepacked as horizontal runs.
  local mark=petMarks[wheel.pet.species] or petMarks.dog or {}
  local unit=math.max(1,math.floor(r*.018+.5))
  local ox,oy=math.floor(cx)+unit%2*.5,math.floor(cy-r*.19)
  for j=1,#mark,4 do
   Draw.rect(math.floor(ox+mark[j]*unit),math.floor(oy+mark[j+1]*unit),mark[j+2]*unit,mark[j+3]*unit,mint)
  end
  fit(pack and A.tr(wheel.lang,"Вся стая","All pets") or wheel.pet.name,cx,cy+r*.015,r*.132,r*.74,white)
  textAt(pack and tostring(wheel.packCount) or wheel.index.." / "..wheel.count,cx,cy+r*.164,r*.085,mint)
  if tricks then fit(A.tr(wheel.lang,wheel.trickStatus,wheel.trickStatus),cx,cy+r*.29,r*.072,r*.65,mint) end
  local hint=pack and (en and "Wheel / 0: page   •   Release G" or "Колесо / 0: страница   •   Отпусти G") or wheel.pad and "LB / RB   •   RS" or
   (en and "Wheel / 0: page   •   PgUp / PgDn: pet   •   Release G" or
    "Колесо / 0: страница   •   PgUp / PgDn: питомец   •   Отпусти G")
  Draw.round_rect(cx-r,cy+r*1.083,2*r,r*.182,r*.091,{9,21,31,.94})
  fit(A.tr(wheel.lang,hint,hint),cx,cy+r*1.174,r*.087,r*1.84,white)
  wheel.drawn=true
 end
