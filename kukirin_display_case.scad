// =====================================================================
//  KuKirin G2 — компактный влагозащищённый корпус платы дисплея
//  FDM, PETG, открытый принтер. Единицы: мм.
//
//  PART = "body"  -> корпус + защитный бортик/решётка + кабельный хвостовик
//                    + нижняя половина хомута (печатать ЭКРАНОМ ВНИЗ)
//  PART = "cover" -> задняя крышка с пазом под уплотнитель (печатать наружной стороной вниз)
//  PART = "cap"   -> верхняя половина хомута (печатать как в модели, ось кольца вертикально)
//  PART = "all"   -> общий вид для проверки (не для печати)
// =====================================================================
PART = "all";

// ---------- 1. ЗАМЕРЫ ПЛАТЫ (ЗАМЕНИТЬ НА СВОИ) ------------------------
PCB_L         = 85.0;   // длина платы
PCB_W         = 45.0;   // ширина платы
PCB_T         = 1.6;    // толщина текстолита
LCD_L         = 70.0;   // видимая область матрицы, длина
LCD_W         = 35.0;   // видимая область матрицы, ширина
LCD_H         = 4.5;    // высота матрицы над платой
COMP_BOTTOM_H = 3.0;    // макс. высота элементов/пайки с обратной стороны
SPRING_H      = 6.0;    // высота сенсорных пружинок над платой
CABLE_D       = 4.2;    // диаметр жгута

// Положение элементов на плате (ЗАМЕНИТЬ НА СВОИ).
// Плата смотрит на вас ЭКРАНОМ: начало координат — левый нижний угол платы,
// X вправо, Y вверх. (В модели ось X зеркалится сама: деталь печатается экраном вниз.)
LCD_X0  = 3.5;                       // от левого края платы до левого края видимой области
LCD_Y0  = 5.0;                       // от нижнего края платы до нижнего края видимой области
TOUCH   = [[80.2, 14.0], [80.2, 31.0]];  // центры сенсорных пятен [x, y]
TOUCH_S = 7.0;                       // размер сенсорного пятна (квадрат)

CABLE_LEFT = true;   // true: жгут выходит с левого торца платы (X=0), false: с правого
CABLE_Y    = PCB_W/2;// положение жгута по Y (в координатах платы)

// ---------- 2. ПОСАДКИ И СТЕНКИ (по ТЗ) ------------------------------
PCB_CLR    = 0.35;  // зазор под плату на каждую сторону (усадка PETG)
WALL       = 2.2;   // основные стенки и крышка
TOUCH_WALL = 1.1;   // передняя стенка над сенсорами (1.0–1.2)
PRELOAD    = 0.45;  // поджим пружинок (0.4–0.5)
GUARD_H    = 1.5;   // выступ защитного бортика над стеклом
GUARD_BAR  = 1.6;   // ширина перемычек решётки
GUARD_PITCH= 4.5;   // шаг ячеек решётки (4.0–5.0)
GUARD_ON_LCD = false; // true: решётка поверх матрицы (перекрывает часть цифр!)
R_OUT      = 3.0;   // скругление наружных углов (вид сверху)
BACK_CLR   = 1.0;   // воздух между пайкой платы и крышкой
BACK_PAD   = 4.0;   // размер угловых упоров крышки, прижимающих плату

GLASS_T = 1.0;      // прозрачное окно (поликарбонат/акрил), толщина
GLASS_M = 1.2;      // нахлёст окна под бортик на каждую сторону
GLASS_C = 0.2;      // зазор окна в гнезде на сторону

GROOVE_W = 1.5;     // паз под уплотнитель: ширина
GROOVE_D = 1.2;     // паз под уплотнитель: глубина
COVER_T  = 2.2;     // толщина крышки

LUG_D      = 8.0;   // ушки под винты (по углам)
LUG_OFF    = 0.8;   // вынос центра ушка за угол корпуса
INS_D      = 4.0;   // отверстие под латунную втулку M3
INS_DEPTH  = 5.0;   // глубина под втулку
PILOT_D    = 3.0;   // ниже втулки — запас под кончик винта M3x10
PILOT_DEPTH= 3.5;
SCREW_CLR_D= 3.4;   // отверстие под M3 в крышке

// Кабельный ввод
CABLE_EXTRA = 0.3;  // отверстие = CABLE_D + 0.3
TAIL_L      = 12.0; // длина хвостовика под термоусадку
TAIL_WALL   = 2.2;
POCKET_L    = 8.0;  // карман для жгута внутри корпуса
CABLE_PINCH = 0.4;  // поджим жгута ребром крышки

// Дренаж (только в защитном слое, в полость НЕ выходит)
DRAIN_W = 1.2;
DRAIN_L = 8.0;
DRAIN_X = [16, 24, 62, 70];   // X щелей в модели (мимо хомута)

// ---------- 3. ХОМУТ НА РУЛЬ 22.2 ------------------------------------
TUBE_D   = 22.2;
RUBBER_T = 0.5;     // резиновая прокладка 0.5–1.0 (RUBBER_T=0 -> RING_ID=22.4 как в ТЗ)
RING_ID  = TUBE_D + 2*RUBBER_T + 0.2;   // внутренний диаметр хомута
RING_WALL= 3.5;     // толщина стенки хомута
CLAMP_L  = 18.0;    // ширина хомута
CLAMP_G  = 0.6;     // преднатяг: две половины сведены на 0.6 мм меньше полного круга
CAP_FLANGE = 8.0;   // толщина ушей верхней половины
BOLT_CLR = 4.4;     // отверстие под M4
NUT_AF   = 7.0;     // под ключ
NUT_TOL  = 0.2;     // запас на печать
NUT_H    = 3.4;     // высота паза под гайку
NUT_CEIL = 3.0;     // материал над гайкой (несёт нагрузку затяжки)
BOLT_EAR = 6.0;     // запас материала за болтом

// =====================================================================
//  РАСЧЁТНЫЕ ВЕЛИЧИНЫ (не править)
// =====================================================================
sgn = CABLE_LEFT ? 1 : -1;               // +1: хвостовик на +X модели
XC0 = -PCB_CLR - (sgn < 0 ? POCKET_L : 0);
XC1 = PCB_L + PCB_CLR + (sgn > 0 ? POCKET_L : 0);
YC0 = -PCB_CLR;
YC1 = PCB_W + PCB_CLR;
XO0 = XC0 - WALL;  XO1 = XC1 + WALL;
YO0 = YC0 - WALL;  YO1 = YC1 + WALL;
R_IN = max(0.6, R_OUT - WALL);

// стопка по Z (0 = наружная поверхность защитного бортика, лежит на столе)
Z_IN      = GUARD_H + WALL;              // внутренняя плоскость передней стенки
CAV_FRONT = SPRING_H - PRELOAD;          // от неё до лицевой стороны платы
Z_PCB_TOP = Z_IN + CAV_FRONT;
Z_PCB_BOT = Z_PCB_TOP + PCB_T;
Z_OPEN    = Z_PCB_BOT + COMP_BOTTOM_H + BACK_CLR;   // плоскость стыка с крышкой

XS = sgn > 0 ? PCB_L + PCB_CLR : -PCB_CLR;   // начало кармана жгута
XE = sgn > 0 ? XC1 : XC0;                    // внутренняя грань торцевой стенки
TAIL_D  = CABLE_D + CABLE_EXTRA + 2*TAIL_WALL;
CABLE_Z = Z_OPEN - TAIL_D/2 - 0.05;          // верх хвостика не выше плоскости стыка

LUGS = [[XO0-LUG_OFF, YO0-LUG_OFF], [XO1+LUG_OFF, YO0-LUG_OFF],
        [XO0-LUG_OFF, YO1+LUG_OFF], [XO1+LUG_OFF, YO1+LUG_OFF]];

// хомут
R_RING_IN  = RING_ID/2;
R_RING_OUT = R_RING_IN + RING_WALL;
Y_B  = R_RING_OUT + 2.5;                 // ось болта от оси трубы
HW   = Y_B + BOLT_EAR;                   // полуширина колодки
Z_C  = R_RING_OUT - CLAMP_G/2;           // плоскость разъёма хомута
Y_C  = YO0 - HW;                         // ось трубы по Y
X_C0 = PCB_L/2 - CLAMP_L/2;              // начало хомута по X
X_CM = X_C0 + CLAMP_L/2;                 // середина хомута

// ---------- проверки ---------------------------------------------------
assert(PRELOAD >= 0.4 && PRELOAD <= 0.5, "Поджим пружин должен быть 0.4-0.5 мм");
assert(TOUCH_WALL >= 1.0 && TOUCH_WALL <= 1.2, "Стенка над сенсорами 1.0-1.2 мм");
assert(LCD_H + 0.5 <= CAV_FRONT, "Матрица упирается в переднюю стенку");
assert(GLASS_T < WALL + 0.5, "Окно слишком толстое для гнезда");
assert(LCD_Y0 + 0.25 - DRAIN_L <= YO0, "Дренажные щели не выходят на наружную грань");
assert(TOUCH[0][0] - (TOUCH_S+1)/2 - (LCD_X0 + LCD_L + GLASS_M + GLASS_C) >= 1.0,
       "Гнездо окна слишком близко к сенсорному пятну (перемычка < 1 мм)");
echo(str("Z_IN=", Z_IN, "  Z_PCB_TOP=", Z_PCB_TOP, "  Z_PCB_BOT=", Z_PCB_BOT, "  Z_OPEN=", Z_OPEN));
echo(str("Корпус ", XO1-XO0, " x ", YO1-YO0, " x ", Z_OPEN, "; крышка +", COVER_T));
echo(str("Хомут: ID ", RING_ID, ", сжатие ", (TUBE_D + 2*RUBBER_T) - (RING_ID - CLAMP_G), " мм"));

// =====================================================================
//  ВСПОМОГАТЕЛЬНОЕ
// =====================================================================
// X в модели зеркален относительно платы (вид с лицевой стороны)
function mx(px, w) = PCB_L - px - w;

module rr2d(x0, y0, x1, y1, r) {
  hull() for (x = [x0 + r, x1 - r], y = [y0 + r, y1 - r])
    translate([x, y]) circle(r = r, $fn = 48);
}

module outline2d() {
  union() {
    rr2d(XO0, YO0, XO1, YO1, R_OUT);
    for (c = LUGS) translate(c) circle(d = LUG_D, $fn = 48);
  }
}

module groove2d() {
  h = WALL/2;  w = GROOVE_W/2;
  difference() {
    rr2d(XC0-h-w, YC0-h-w, XC1+h+w, YC1+h+w, max(0.6, R_OUT-h+w));
    rr2d(XC0-h+w, YC0-h+w, XC1+h-w, YC1+h-w, max(0.6, R_OUT-h-w));
  }
}

// параллелепипед в кармане жгута: a0..a1 — расстояние от начала кармана к торцу
module xbox(a0, a1, y0, y1, z0, z1) {
  lo = sgn > 0 ? XS + a0 : XS - a1;
  translate([lo, y0, z0]) cube([a1 - a0, y1 - y0, z1 - z0]);
}

// =====================================================================
//  ДЕТАЛЬ 1: КОРПУС
// =====================================================================
module tail_solid() {
  translate([XE + sgn*0.5, CABLE_Y, CABLE_Z]) rotate([0, sgn*90, 0])
    cylinder(d = TAIL_D, h = WALL - 0.5 + TAIL_L, $fn = 64);
}

module clamp_block() {
  // основная колодка (верх чуть отодвинут от кромки крышки на 0.6)
  translate([X_C0, Y_C - HW, 0]) cube([CLAMP_L, 2*HW - 0.6, Z_C]);
  // перемычка, врастающая в стенку корпуса
  translate([X_C0, YO0 - 0.7, 0]) cube([CLAMP_L, 1.7, Z_OPEN - 0.2]);
}

module window_cut() {
  m = GLASS_M + GLASS_C;
  // сквозное окно в защитном слое
  translate([mx(LCD_X0, LCD_L), LCD_Y0, -0.1]) cube([LCD_L, LCD_W, GUARD_H + 0.2]);
  // гнездо под прозрачное окно со стороны полости
  translate([mx(LCD_X0 - m, LCD_L + 2*m), LCD_Y0 - m, GUARD_H])
    cube([LCD_L + 2*m, LCD_W + 2*m, Z_IN - GUARD_H + 0.1]);
}

module touch_cuts() {
  po = TOUCH_S + 1.0;
  for (p = TOUCH) {
    // колодец до тонкой стенки TOUCH_WALL
    translate([mx(p[0] - po/2, po), p[1] - po/2, -0.1])
      cube([po, po, Z_IN - TOUCH_WALL + 0.1]);
    // слив воды из колодца на нижнюю грань (стенка остаётся целой)
    translate([PCB_L - p[0] - DRAIN_W/2, YO0 - 0.2, -0.1])
      cube([DRAIN_W, (p[1] - po/2) - (YO0 - 0.2) + 0.1, Z_IN - TOUCH_WALL + 0.1]);
  }
}

module drain_cuts() {
  for (x = DRAIN_X)
    translate([x - DRAIN_W/2, LCD_Y0 + 0.25 - DRAIN_L, -0.1])
      cube([DRAIN_W, DRAIN_L, GUARD_H + 0.1]);
}

module lug_holes() {
  for (c = LUGS) {
    translate([c[0], c[1], Z_OPEN - INS_DEPTH]) cylinder(d = INS_D, h = INS_DEPTH + 0.1, $fn = 40);
    translate([c[0], c[1], Z_OPEN - INS_DEPTH - PILOT_DEPTH]) cylinder(d = PILOT_D, h = PILOT_DEPTH + 0.1, $fn = 32);
  }
}

module cable_bore() {
  translate([XE - sgn*1.0, CABLE_Y, CABLE_Z]) rotate([0, sgn*90, 0])
    cylinder(d = CABLE_D + CABLE_EXTRA, h = 1.0 + WALL + TAIL_L + 1.0, $fn = 48);
}

module clamp_cuts() {
  // канал под трубу (центр выше плоскости разъёма на CLAMP_G/2 — это и даёт преднатяг)
  translate([X_C0 - 1, Y_C, Z_C + CLAMP_G/2]) rotate([0, 90, 0])
    cylinder(r = R_RING_IN, h = CLAMP_L + 2, $fn = 96);
  for (s = [-1, 1]) {
    // глухое отверстие под болт M4x16
    translate([X_CM, Y_C + s*Y_B, Z_C - 10]) cylinder(d = BOLT_CLR, h = 10.1, $fn = 32);
    // паз под закладную гайку M4: вход со стороны канала, гайка садится под «потолок»
    ya = s*8.0;
    yb = s*(Y_B + 4.2);
    translate([X_CM - (NUT_AF + NUT_TOL)/2, Y_C + min(ya, yb), Z_C - NUT_CEIL - NUT_H])
      cube([NUT_AF + NUT_TOL, abs(yb - ya), NUT_H]);
  }
}

module grille() {
  if (GUARD_ON_LCD) {
    wx = mx(LCD_X0, LCD_L);
    nx = round(LCD_L / GUARD_PITCH);
    ny = round(LCD_W / GUARD_PITCH);
    for (i = [1 : nx - 1])
      translate([wx + i*LCD_L/nx - GUARD_BAR/2, LCD_Y0 - 0.3, 0])
        cube([GUARD_BAR, LCD_W + 0.6, GUARD_H]);
    for (j = [1 : ny - 1])
      translate([wx - 0.3, LCD_Y0 + j*LCD_W/ny - GUARD_BAR/2, 0])
        cube([LCD_L + 0.6, GUARD_BAR, GUARD_H]);
  }
}

module cable_support() {
  // колыбель под жгутом
  xbox(2.5, 5.5, CABLE_Y - 4.5, CABLE_Y + 4.5, Z_IN - 0.1, CABLE_Z - CABLE_D/2);
  // упоры, не дающие плате съехать в карман жгута
  for (yy = [1.0, PCB_W - 5.0])
    xbox(0, 1.5, yy, yy + 4.0, Z_IN - 0.1, Z_PCB_BOT);
}

module body() {
  difference() {
    union() {
      linear_extrude(height = Z_OPEN) outline2d();
      tail_solid();
      clamp_block();
    }
    // полость: от внутренней плоскости передней стенки до стыка
    translate([0, 0, Z_IN]) linear_extrude(height = Z_OPEN - Z_IN + 0.1)
      rr2d(XC0, YC0, XC1, YC1, R_IN);
    window_cut();
    touch_cuts();
    drain_cuts();
    lug_holes();
    cable_bore();
    clamp_cuts();
  }
  grille();
  cable_support();
}

// =====================================================================
//  ДЕТАЛЬ 2: ЗАДНЯЯ КРЫШКА (в сборочном положении)
// =====================================================================
module cover_asm() {
  difference() {
    union() {
      translate([0, 0, Z_OPEN]) linear_extrude(height = COVER_T) outline2d();
      // угловые упоры: прижимают плату к пружинкам с обратной стороны
      for (x = [0, PCB_L - BACK_PAD], y = [0, PCB_W - BACK_PAD])
        translate([x, y, Z_PCB_BOT]) cube([BACK_PAD, BACK_PAD, Z_OPEN - Z_PCB_BOT + 0.01]);
      // ребро, прижимающее жгут к колыбели (защита от выдёргивания)
      xbox(2.5, 5.5, CABLE_Y - 4.5, CABLE_Y + 4.5,
           CABLE_Z + CABLE_D/2 - CABLE_PINCH, Z_OPEN + 0.01);
    }
    // паз под шнур/герметик на внутренней стороне
    translate([0, 0, Z_OPEN - 0.01]) linear_extrude(height = GROOVE_D + 0.01) groove2d();
    // отверстия под винты M3
    for (c = LUGS)
      translate([c[0], c[1], Z_OPEN - 1]) cylinder(d = SCREW_CLR_D, h = COVER_T + 2, $fn = 32);
  }
}

// положение для печати: наружная сторона на столе
module cover_print() {
  rotate([180, 0, 0]) translate([0, 0, -(Z_OPEN + COVER_T)]) cover_asm();
}

// =====================================================================
//  ДЕТАЛЬ 3: ВЕРХНЯЯ ПОЛОВИНА ХОМУТА
// =====================================================================
module cap2d() {   // профиль (Y,Z): плоскость разъёма Z=0, центр канала ниже неё на CLAMP_G/2
  g = CLAMP_G/2;
  difference() {
    union() {
      intersection() {
        translate([0, -g]) circle(r = R_RING_OUT, $fn = 96);
        translate([-R_RING_OUT - 1, 0]) square([2*R_RING_OUT + 2, R_RING_OUT + 1]);
      }
      translate([-HW, 0]) square([2*HW - 0.6, CAP_FLANGE]);
    }
    translate([0, -g]) circle(r = R_RING_IN, $fn = 96);
  }
}

module cap_local() {   // ось трубы вдоль X, X от 0 до CLAMP_L
  difference() {
    rotate([90, 0, 90]) linear_extrude(height = CLAMP_L) cap2d();
    for (s = [-1, 1])
      translate([CLAMP_L/2, s*Y_B, -1]) cylinder(d = BOLT_CLR, h = CAP_FLANGE + 2, $fn = 32);
  }
}

// для печати: ось кольца вертикально, слои идут вдоль окружности хомута
module cap_print() {
  translate([0, 0, CLAMP_L]) rotate([0, 90, 0]) cap_local();
}

module cap_assembled() {
  translate([X_C0, Y_C, Z_C]) cap_local();
}

// =====================================================================
//  ВЫВОД
// =====================================================================
if (PART == "body") {
  body();
} else if (PART == "cover") {
  cover_print();
} else if (PART == "cap") {
  cap_print();
} else {
  body();
  translate([0, -115, 0]) cover_print();
  translate([XO1 + 25, 20, 0]) cap_print();
}
