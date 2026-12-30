// =====================================================================
//  KuKirin G2 — компактный влагозащищённый корпус платы дисплея  (v2)
//  FDM, PETG, открытый принтер, сопло 0.4. Единицы: мм.
//
//  PART = "body"  -> корпус + гладкий защитный бортик + кабельный хвостовик
//                    + нижняя половина хомута.
//                    Печать: ЭКРАНОМ (бортиком) ВНИЗ, как лежит в модели.
//  PART = "cover" -> задняя крышка с пазом под уплотнитель и упорами.
//                    Печать: наружной стороной вниз (повёрнута в модели).
//  PART = "cap"   -> верхняя половина хомута.
//                    Печать: ось кольца ВЕРТИКАЛЬНО (повёрнута в модели).
//  PART = "all"   -> разнесённый сборочный вид (НЕ для печати):
//                    верхняя половина хомута стоит строго над нижней.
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
LCD_X0  = 3.5;                            // левый край платы -> левый край видимой области
LCD_Y0  = 5.0;                            // нижний край платы -> нижний край видимой области
TOUCH   = [[80.8, 14.0], [80.8, 31.0]];   // центры сенсорных пятен [x, y] (в одном столбце)
TOUCH_S = 7.0;                            // размер сенсорного пятна (квадрат)

CABLE_LEFT = true;    // true: жгут выходит с левого торца платы (X=0), false: с правого
CABLE_Y    = PCB_W/2; // положение жгута по Y (в координатах платы)

// ---------- 2. ПОСАДКИ И СТЕНКИ (по ТЗ) ------------------------------
MIN_WALL   = 1.6;   // минимум для любой стенки/перемычки вокруг вырезов (4 периметра по 0.4)

PCB_CLR    = 0.35;  // зазор под плату на каждую сторону (усадка PETG)
WALL       = 2.2;   // основные стенки и крышка
TOUCH_WALL = 1.1;   // передняя стенка над сенсорами (1.0–1.2)
PRELOAD    = 0.45;  // поджим пружинок (0.4–0.5)
BEZEL_H    = 1.5;   // гладкий защитный бортик: окно утоплено на эту глубину
R_OUT      = 3.0;   // скругление наружных углов (вид сверху)
BACK_CLR   = 1.0;   // воздух между пайкой платы и крышкой
BACK_PAD   = 4.0;   // размер угловых упоров крышки, прижимающих плату

GLASS_T = 1.0;      // прозрачное окно (поликарбонат/акрил), толщина
GLASS_M = 1.2;      // нахлёст окна под бортик на каждую сторону
GLASS_C = 0.2;      // зазор окна в гнезде на сторону

GROOVE_W = 1.5;     // паз под уплотнитель: ширина
GROOVE_D = 1.2;     // паз под уплотнитель: глубина
COVER_T  = 2.2;     // толщина крышки

LUG_D       = 8.0;  // ушки под винты (по углам)
LUG_OFF     = 0.8;  // вынос центра ушка за угол корпуса
INS_D       = 4.0;  // отверстие под латунную втулку M3
INS_DEPTH   = 5.0;  // глубина под втулку
PILOT_D     = 3.0;  // ниже втулки — запас под кончик винта
PILOT_DEPTH = 3.5;
SCREW_CLR_D = 3.4;  // отверстие под M3 в крышке
SCREW_L     = 10.0; // длина винта крышки M3x10

// Кабельный ввод
CABLE_EXTRA = 0.3;  // отверстие = CABLE_D + 0.3
TAIL_L      = 12.0; // длина хвостовика под термоусадку
TAIL_WALL   = 2.2;
POCKET_L    = 8.0;  // карман для жгута внутри корпуса
CABLE_PINCH = 0.4;  // поджим жгута ребром крышки
STOP_T      = 2.4;  // толщина упоров платы в кармане
STOP_W      = 6.0;  // ширина упоров (примыкают к боковым стенкам)

// Дренаж: только в защитном слое, в полость НЕ выходит
DRAIN_W = 1.2;
DRAIN_L = 8.0;
DRAIN_X = [18, 75];   // X щелей окна в модели (вне зоны хомута)

// ---------- 3. ХОМУТ НА РУЛЬ 22.2 ------------------------------------
TUBE_D   = 22.2;
RUBBER_T = 0.5;     // резиновая прокладка 0.5–1.0 (RUBBER_T = 0 -> RING_ID = 22.4 как в ТЗ)
RING_ID  = TUBE_D + 2*RUBBER_T + 0.2;   // внутренний диаметр хомута
RING_WALL= 3.5;     // толщина стенки хомута
CLAMP_L  = 18.0;    // ширина хомута
CLAMP_G  = 0.6;     // преднатяг: при сведённых половинах канал на 0.6 мм ниже круга
FLARE    = 8.0;     // плавное расширение колодки у стенки корпуса (45° в плане)
CAP_FLANGE = 8.0;   // толщина ушей верхней половины

BOLT_L   = 16.0;    // болт M4x16
BOLT_CLR = 4.4;     // отверстие под M4
BOLT_OFF = 3.8;     // ось болта за наружным радиусом кольца (место под головку/ключ)
BOLT_EAR = 6.0;     // запас материала за осью болта
BOLT_HOLE_D = 10.0; // глубина глухого отверстия в нижней половине
NUT_AF   = 7.0;     // гайка M4 под ключ
NUT_TOL  = 0.2;     // запас на печать
NUT_THK  = 3.2;     // толщина гайки M4
NUT_H    = 3.4;     // высота паза под гайку
NUT_CEIL = 3.0;     // материал над гайкой (несёт нагрузку затяжки)

// ---------- Параметры вида "all" -------------------------------------
CAP_LIFT   = 12;    // подъём верхней половины хомута строго по Z
COVER_LIFT = 24;    // подъём крышки по Z

// =====================================================================
//  РАСЧЁТНЫЕ ВЕЛИЧИНЫ (не править)
// =====================================================================
// X в модели зеркален относительно платы (вид с лицевой стороны)
function mx(px, w) = PCB_L - px - w;

sgn = CABLE_LEFT ? 1 : -1;               // +1: хвостовик на +X модели
XC0 = -PCB_CLR - (sgn < 0 ? POCKET_L : 0);
XC1 = PCB_L + PCB_CLR + (sgn > 0 ? POCKET_L : 0);
YC0 = -PCB_CLR;
YC1 = PCB_W + PCB_CLR;
XO0 = XC0 - WALL;  XO1 = XC1 + WALL;
YO0 = YC0 - WALL;  YO1 = YC1 + WALL;
R_IN = max(0.6, R_OUT - WALL);

// стопка по Z (0 = наружная поверхность бортика, лежит на столе)
Z_IN      = BEZEL_H + WALL;              // внутренняя плоскость передней стенки
CAV_FRONT = SPRING_H - PRELOAD;          // от неё до лицевой стороны платы
Z_PCB_TOP = Z_IN + CAV_FRONT;
Z_PCB_BOT = Z_PCB_TOP + PCB_T;
Z_OPEN    = Z_PCB_BOT + COMP_BOTTOM_H + BACK_CLR;   // плоскость стыка с крышкой

XS = sgn > 0 ? PCB_L + PCB_CLR : -PCB_CLR;   // начало кармана жгута
XE = sgn > 0 ? XC1 : XC0;                    // внутренняя грань торцевой стенки
BORE_D  = CABLE_D + CABLE_EXTRA;
TAIL_D  = BORE_D + 2*TAIL_WALL;
CABLE_Z = Z_OPEN - TAIL_D/2 - 0.05;          // верх хвостика не выше плоскости стыка

LUGS = [[XO0-LUG_OFF, YO0-LUG_OFF], [XO1+LUG_OFF, YO0-LUG_OFF],
        [XO0-LUG_OFF, YO1+LUG_OFF], [XO1+LUG_OFF, YO1+LUG_OFF]];

PO  = TOUCH_S + 1.0;                     // окно колодца над сенсорным пятном
GM  = GLASS_M + GLASS_C;                 // гнездо окна шире видимой области на GM
WX0 = mx(LCD_X0, LCD_L);                 // видимая область в модели: X от WX0 до WX1
WX1 = WX0 + LCD_L;

// хомут
R_RING_IN  = RING_ID/2;
R_RING_OUT = R_RING_IN + RING_WALL;
Y_B   = R_RING_OUT + BOLT_OFF;           // ось болта от оси трубы
HW    = Y_B + BOLT_EAR;                  // полуширина колодки
Z_CC  = RING_WALL + R_RING_IN;           // высота оси трубы (под каналом пол = RING_WALL)
CAP_CZ= Z_CC - CLAMP_G - Z_OPEN;         // центр канала верхней половины от плоскости разъёма
Y_C   = YO0 - HW;                        // ось трубы по Y (колодка упирается в стенку)
X_C0  = PCB_L/2 - CLAMP_L/2;             // начало хомута по X
X_CM  = X_C0 + CLAMP_L/2;                // середина хомута
NUT_W = NUT_AF + NUT_TOL;                // ширина паза под гайку
NUT_AC= NUT_AF / cos(30) + NUT_TOL;      // длина паза по диагонали гайки

// ---------- проверки ---------------------------------------------------
assert(PART == "body" || PART == "cover" || PART == "cap" || PART == "all",
       "PART должен быть: body | cover | cap | all");
assert(PRELOAD >= 0.4 && PRELOAD <= 0.5, "Поджим пружин должен быть 0.4-0.5 мм");
assert(TOUCH_WALL >= 1.0 && TOUCH_WALL <= 1.2, "Стенка над сенсорами должна быть 1.0-1.2 мм");
assert(LCD_H + 0.5 <= CAV_FRONT, "Матрица упирается в переднюю стенку");
assert(GLASS_T < WALL, "Окно толще гнезда");
assert(min(WX0 - XO0, XO1 - WX1, LCD_Y0 - YO0, YO1 - (LCD_Y0 + LCD_W)) >= MIN_WALL,
       "Бортик вокруг окна тоньше MIN_WALL");
assert(TOUCH[0][0] - PO/2 - (LCD_X0 + LCD_L + GM) >= MIN_WALL,
       "Перемычка между гнездом окна и колодцем сенсора тоньше MIN_WALL");
assert(PCB_L - TOUCH[0][0] - PO/2 - XO0 >= MIN_WALL,
       "Колодец сенсора слишком близко к наружной грани");
assert(len([for (x = DRAIN_X) if (x - DRAIN_W/2 < WX0 || x + DRAIN_W/2 > WX1) x]) == 0,
       "Дренажная щель окна выходит за край видимой области");
assert(len([for (x = DRAIN_X) if (x + DRAIN_W/2 + MIN_WALL > X_C0 - FLARE
                                 && x - DRAIN_W/2 - MIN_WALL < X_C0 + CLAMP_L + FLARE) x]) == 0,
       "Дренажная щель слишком близко к колодке хомута");
assert(PCB_L - TOUCH[0][0] - DRAIN_W/2 - (LUGS[0][0] + LUG_D/2) >= MIN_WALL,
       "Дренажная щель сенсора слишком близко к ушку под винт");
assert(LUG_D/2 - INS_D/2 >= MIN_WALL, "Стенка ушка вокруг втулки тоньше MIN_WALL");
assert(SCREW_L - COVER_T <= INS_DEPTH + PILOT_DEPTH, "Винт M3 длиннее глубины отверстия");
assert(Z_OPEN - (CABLE_Z + BORE_D/2) >= MIN_WALL, "Над отверстием жгута стенка тоньше MIN_WALL");
assert(BOLT_EAR - NUT_W/2 >= MIN_WALL, "За пазом гайки стенка тоньше MIN_WALL");
assert(Y_B - NUT_W/2 - R_RING_IN >= MIN_WALL, "Между пазом гайки и каналом стенка тоньше MIN_WALL");
assert(CLAMP_L/2 - NUT_AC/2 >= MIN_WALL, "За гайкой по X стенка тоньше MIN_WALL");
assert(BOLT_L - CAP_FLANGE - NUT_CEIL - NUT_THK >= 1.0, "Болт не выступает за гайку минимум на 1 мм");
assert(BOLT_L - CAP_FLANGE <= BOLT_HOLE_D, "Болт упирается в дно глухого отверстия");

echo(str("Z_IN=", Z_IN, "  Z_PCB_TOP=", Z_PCB_TOP, "  Z_PCB_BOT=", Z_PCB_BOT, "  Z_OPEN=", Z_OPEN));
echo(str("Корпус ", XO1 - XO0, " x ", YO1 - YO0, " x ", Z_OPEN, " мм; крышка +", COVER_T));
echo(str("Хомут: ID ", RING_ID, ", сжатие ", (TUBE_D + 2*RUBBER_T) - (RING_ID - CLAMP_G), " мм"));

// =====================================================================
//  ВСПОМОГАТЕЛЬНОЕ
// =====================================================================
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
  h = WALL/2;
  w = GROOVE_W/2;
  difference() {
    rr2d(XC0 - h - w, YC0 - h - w, XC1 + h + w, YC1 + h + w, max(0.6, R_OUT - h + w));
    rr2d(XC0 - h + w, YC0 - h + w, XC1 + h - w, YC1 + h - w, max(0.6, R_OUT - h - w));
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

// Колодка хомута: верх вровень с кромкой корпуса (Z_OPEN), низ вровень со столом,
// торец врастает в стенку на 1 мм; у стенки колодка расширяется на 45° (FLARE).
module clamp_solid() {
  translate([X_C0, Y_C - HW, 0]) cube([CLAMP_L, 2*HW + 1.0, Z_OPEN]);
  linear_extrude(height = Z_OPEN)
    polygon([[X_C0,                  YO0 - FLARE],
             [X_C0 + CLAMP_L,        YO0 - FLARE],
             [X_C0 + CLAMP_L + FLARE, YO0],
             [X_C0 + CLAMP_L + FLARE, YO0 + 1.0],
             [X_C0 - FLARE,          YO0 + 1.0],
             [X_C0 - FLARE,          YO0]]);
}

module window_cut() {
  // сквозное окно в бортике
  translate([WX0, LCD_Y0, -0.1]) cube([LCD_L, LCD_W, BEZEL_H + 0.2]);
  // гнездо под прозрачное окно со стороны полости
  translate([mx(LCD_X0 - GM, LCD_L + 2*GM), LCD_Y0 - GM, BEZEL_H])
    cube([LCD_L + 2*GM, LCD_W + 2*GM, Z_IN - BEZEL_H + 0.1]);
}

module touch_cuts() {
  for (p = TOUCH) {
    // колодец до тонкой стенки TOUCH_WALL
    translate([mx(p[0] - PO/2, PO), p[1] - PO/2, -0.1])
      cube([PO, PO, Z_IN - TOUCH_WALL + 0.1]);
    // слив воды из колодца на нижнюю грань (над щелью остаётся стенка TOUCH_WALL)
    translate([PCB_L - p[0] - DRAIN_W/2, YO0 - 0.2, -0.1])
      cube([DRAIN_W, (p[1] - PO/2) - (YO0 - 0.2) + 0.1, Z_IN - TOUCH_WALL + 0.1]);
  }
}

module drain_cuts() {
  for (x = DRAIN_X)
    translate([x - DRAIN_W/2, LCD_Y0 + 0.25 - DRAIN_L, -0.1])
      cube([DRAIN_W, DRAIN_L, BEZEL_H + 0.1]);
}

module lug_holes() {
  for (c = LUGS) {
    translate([c[0], c[1], Z_OPEN - INS_DEPTH])
      cylinder(d = INS_D, h = INS_DEPTH + 0.1, $fn = 40);
    translate([c[0], c[1], Z_OPEN - INS_DEPTH - PILOT_DEPTH])
      cylinder(d = PILOT_D, h = PILOT_DEPTH + 0.1, $fn = 32);
  }
}

module cable_bore() {
  translate([XE - sgn*1.0, CABLE_Y, CABLE_Z]) rotate([0, sgn*90, 0])
    cylinder(d = BORE_D, h = 1.0 + WALL + TAIL_L + 1.0, $fn = 48);
}

module clamp_cuts() {
  // канал под трубу: центр выше плоскости разъёма (Z_OPEN) — отсюда преднатяг CLAMP_G
  translate([X_C0 - 1, Y_C, Z_CC]) rotate([0, 90, 0])
    cylinder(r = R_RING_IN, h = CLAMP_L + 2, $fn = 96);
  for (s = [-1, 1]) {
    // глухое отверстие под болт M4x16
    translate([X_CM, Y_C + s*Y_B, Z_OPEN - BOLT_HOLE_D])
      cylinder(d = BOLT_CLR, h = BOLT_HOLE_D + 0.1, $fn = 32);
    // паз под закладную гайку M4: гайка заезжает сбоку (со стороны -X) и встаёт под «потолок»
    x0 = X_C0 - FLARE - 1;
    translate([x0, Y_C + s*Y_B - NUT_W/2, Z_OPEN - NUT_CEIL - NUT_H])
      cube([X_CM + NUT_AC/2 - x0, NUT_W, NUT_H]);
  }
}

module cable_support() {
  // колыбель под жгутом
  xbox(2.5, 5.5, CABLE_Y - 4.5, CABLE_Y + 4.5, Z_IN - 0.1, CABLE_Z - CABLE_D/2);
  // упоры, не дающие плате съехать в карман жгута (примыкают к боковым стенкам)
  xbox(0, STOP_T, YC0 - 0.1, YC0 + STOP_W, Z_IN - 0.1, Z_PCB_BOT);
  xbox(0, STOP_T, YC1 - STOP_W, YC1 + 0.1, Z_IN - 0.1, Z_PCB_BOT);
}

module body() {
  difference() {
    union() {
      linear_extrude(height = Z_OPEN) outline2d();
      tail_solid();
      clamp_solid();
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
// профиль (Y,Z): плоскость разъёма Z=0, центр канала на CAP_CZ от неё
module cap2d() {
  difference() {
    union() {
      intersection() {
        translate([0, CAP_CZ]) circle(r = R_RING_OUT, $fn = 96);
        translate([-R_RING_OUT - 1, 0])
          square([2*R_RING_OUT + 2, R_RING_OUT + abs(CAP_CZ) + 2]);
      }
      // уши; со стороны корпуса укорочены на 0.6 — зазор до кромки крышки
      translate([-HW, 0]) square([2*HW - 0.6, CAP_FLANGE]);
    }
    translate([0, CAP_CZ]) circle(r = R_RING_IN, $fn = 96);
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

// в сборочном положении: на плоскости разъёма нижней половины, соосно с ней
module cap_assembled() {
  translate([X_C0, Y_C, Z_OPEN]) cap_local();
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
  translate([0, 0, CAP_LIFT]) cap_assembled();   // строго над нижней половиной
  translate([0, 0, COVER_LIFT]) cover_asm();
}
