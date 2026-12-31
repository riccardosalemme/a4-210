// ============================================================================
//  Case modulare per SBC MC21-MB-4.0 + display AUO B101EAN01.3 - BOZZA v0.7 (alleggerita)
//
//  [M] = misurata (foto dimensioni.jpg)
//  [S] = letta dallo STEP e verificata con le misure (entro 1 mm)
//  [F] = stimata dalle foto (+/- 3 mm)   [I] = ipotesi, DA MISURARE
//  [P] = scelta di progetto, modificabile
//
//  Assi: vista da DIETRO, case appeso. X = destra, Y = alto, Z = verso il muro.
//  Origine: centro della finestra del display, Z=0 sulla faccia frontale.
//  Stesso verso delle foto: l'HDMI guarda in ALTO.
//  ATTENZIONE: la destra vista da dietro e' la sinistra di chi usa lo schermo.
//
//  Viteria (kit M2, inserti diametro 3.2):
//    piastra    6x  inserto M2x4  vite M2x5
//    chiusura   8x  inserto M2x4  vite M2x8
//    griglie    4x  inserto M2x4  vite M2x6   (per ogni vano)
//    giunte     7x  inserto M2x4  vite M2x10
// ============================================================================

/* [Vista] */
parte = "assieme"; // [assieme, esploso, prova, cornice, cornice_sx, cornice_dx, guscio, guscio_sx, guscio_dx, griglia, stampante_flangia]
griglia_tipo = "alim_hdmi"; // [cieca, aerata, alim, alim_hdmi, alim_lan, alim_usb, usb_lan]
griglia_dx = "alim_hdmi"; // [cieca, aerata, alim, alim_hdmi, alim_lan, alim_usb, usb_lan]
griglia_sx = "aerata"; // [cieca, aerata, alim, alim_hdmi, alim_lan, alim_usb, usb_lan, stampante]
mostra_elettronica = true;
mostra_cornice = true;

/* [Display] */
display_dim = [234, 155]; // [M] a filo delle colonnine sopra e sotto
display_off = [0, -1.68]; // [M] centrato in altezza tra le colonnine
display_s = 8.3;          // [M] spessore fino alla piastra
display_gioco = 0.25;     // [P] aria tra display e colonnine
finestra = [217.4, 135.5];// [M]

/* [Ingombro esterno] */
case_w = 259.4;      // [P]
case_h = 179.5;      // [P]
case_off = [-1, 0];  // [P] centro del case rispetto al centro finestra
raggio = 4;          // [P]
spess = 2;           // [P] pareti laterali
fondo_s = 3;         // [P] bordo posteriore e asole: regge il peso
frontale_s = 2;      // [P] spessore della faccia frontale

/* [Profondita'] */
sporgenza = 25;      // [M] dalla piastra al punto piu' alto, spine e cavi compresi
margine_retro = 2;   // [P] aria tra il punto piu' alto e il muro

/* [Piastra metallica: 6 punti] */
// [S] raddrizzati di 0.32 gradi: interassi 112 / 88.8 sopra, 85.3 / 110.1 sotto
fori = [[-114.80, 78.30], [-2.79, 78.30], [86.05, 78.30],
        [-88.64, -81.65], [-3.35, -81.65], [106.72, -81.65]];
supporti_h = 8.3;    // [M] altezza dei 6 supporti
piastra_s = 1;       // [I]

/* [Viteria M2] */
m2_ins = 2.9;        // [P] foro per inserto M2 diametro 3.2: verificare con 'prova'
m2_ins_l = 6;        // [P] inserto da 4 mm + spazio per la punta della vite
m2_pass = 2.4;       // passaggio vite
m2_testa = 4.6;      // pozzetto per testa e cacciavite

/* [Scheda] */
pcb_min = [-32.5, -52.5]; // [F] angolo basso sx
pcb_dim = [143, 98];     // [F]
pcb_z = 15;              // [I] faccia inferiore del PCB
hdmi_x = 58;             // [F]
sd_y = -19.5;            // [F]

/* [Vani laterali] */
vano_l = 114;        // [P] lunghezza sede griglia
vano_h = 25;         // [P] altezza sede griglia
apert_l = 100;       // [P] luce utile
apert_h = 20;        // [P]
griglia_s = 3;       // [P] spessore griglia
rinforzo = 8;        // [P] spessore parete attorno al vano
vano_viti = [53.5, 7.5]; // [P] semi-interassi delle 4 viti
gioco = 0.25;        // [P] per lato

/* [Connettori da pannello - MISURARE QUELLI ACQUISTATI] */
dc_d = 12;           // [I]
puls_d = 7.2;        // [I]
hdmi_foro = [16.5, 7.5]; // [I]
usb_foro = [15, 16]; // [I] doppia USB sovrapposta
lan_foro = [17, 14.5];   // [I]
hdmi_viti = 30;      // [I] interasse
usb_viti = 30;       // [I]
lan_viti = 27;       // [I]
conn_pass = 3.4;     // [I] viti fornite con i connettori, di solito M3

/* [Montaggio a muro: si usano sempre le due asole in alto] */
muro_orizz = 200;    // [P] distanza tra i tasselli con il case in orizzontale
muro_vert = 120;     // [P] distanza tra i tasselli con il case in verticale
corsa = 11;          // [P] corsa di aggancio
asola_vite = 4.5;    // [P] gambo della vite a muro
asola_testa = 9;     // [P] testa della vite a muro

/* [Retro aperto] */
trav_h = 7;          // [P] spessore della traversa di giunzione
bordo = 10;          // [P] larghezza del bordo che resta sul retro

/* [Divisione per la stampa] */
taglio_x = -40;      // [P] giunta del guscio: la traversa resta fuori dalla scheda
taglio_cornice = 20; // [P] giunta della cornice, sfalsata per irrigidire

/* [Hidden] */
$fn = 40;
e = 0.01;
piastra_z = frontale_s + supporti_h;
cornice_z = piastra_z + piastra_s;
// profondita' totale: comanda la sporgenza, ma i vani laterali hanno un minimo
tot_z = cornice_z + max(sporgenza + margine_retro, vano_h + 2);
fondo_z = tot_z - fondo_s;
vano_z = tot_z - 2 - vano_h/2;
y_basso = case_off[1] - case_h/2;
y_alto = case_off[1] + case_h/2;
x_sx = case_off[0] - case_w/2;
x_dx = case_off[0] + case_w/2;
// viti M2 che chiudono il case, da dietro
// (tutte fuori dall'ingombro del display)
chiusura = [for (x = [x_sx + 7.4, x_dx - 7.4], y = [-80, 80]) [x, y],
            for (x = [-60, 42]) each [[x, 82.7], [x, -83]]];

assert(vano_z - vano_h/2 >= cornice_z - e, "Il vano laterale scende sulla piastra: aumentare tot_z");
assert(display_off[0] + display_dim[0]/2 <= x_dx - spess - 0.5 &&
       display_off[0] - display_dim[0]/2 >= x_sx + spess + 0.5, "Display troppo largo: aumentare case_w");
assert(muro_orizz/2 + corsa + asola_testa/2 <= case_w/2 - rinforzo, "Asole troppo esterne: ridurre muro_orizz");
assert(frontale_s + display_s <= piastra_z + e, "Display troppo spesso: aumentare piastra_z");

// ---------------------------------------------------------------- utilita' --
module sagoma(rientro = 0) {
    r = max(raggio - rientro, 0.5);
    translate(case_off) offset(r = r)
        square([case_w - 2*rientro - 2*r, case_h - 2*rientro - 2*r], center = true);
}
module lastra(z0, z1, rientro = 0)
    translate([0, 0, z0]) linear_extrude(z1 - z0) sagoma(rientro);

// Porta gli oggetti sul vano: x locale = lungo il lato, y = profondita',
// z = verso l'esterno (z=0 sulla superficie). lato = +1 destra, -1 sinistra.
module sul_lato(lato)
    translate([case_off[0] + lato*case_w/2, case_off[1], vano_z])
        multmatrix([[0, 0, lato, 0], [lato, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
            children();

module viti_vano()
    for (x = [-1, 1], y = [-1, 1])
        translate([x*vano_viti[0], y*vano_viti[1], 0]) children();

// vite M2 lungo X: passante a sinistra della giunta, inserto a destra
module vite_giunta(x, y, z) translate([x, y, z]) rotate([0, 90, 0]) {
    translate([0, 0, -10]) cylinder(d = m2_pass, h = 10 + e);
    cylinder(d = m2_ins, h = 10);
}
module meta(x, lato) intersection() {
    children();
    translate([lato < 0 ? x - 500 : x, -250, -10]) cube([500, 500, 200]);
}

// ---------------------------------------------------------------- cornice ---
module sede_display() translate([display_off[0] - display_dim[0]/2 - display_gioco,
                                 display_off[1] - display_dim[1]/2 - display_gioco, frontale_s])
    cube([display_dim[0] + 2*display_gioco, display_dim[1] + 2*display_gioco, 50]);

module cornice() difference() {
    union() {
        difference() {
            lastra(0, cornice_z);
            lastra(frontale_s, cornice_z + 1, spess);
        }
        intersection() {
            lastra(0, piastra_z);
            difference() {
                // colonnine legate alla parete e spianate sul lato del display
                for (p = fori) hull() {
                    translate([p[0], p[1], 0]) cylinder(d = 7, h = piastra_z);
                    translate([p[0] - 3.5, sign(p[1])*(case_h/2 - 1) - 0.5, 0]) cube([7, 1, piastra_z]);
                }
                sede_display();
            }
        }
        for (p = chiusura) translate([p[0], p[1], 0]) cylinder(d = 7, h = cornice_z);
        for (y = [y_basso + spess - e, y_alto - spess - 6.5 + e])
            translate([taglio_cornice - 5, y, frontale_s - e]) cube([10, 6.5, 6]);
    }
    translate([0, 0, -1]) linear_extrude(frontale_s + 2) square(finestra, center = true);
    for (p = fori) translate([p[0], p[1], piastra_z - m2_ins_l]) cylinder(d = m2_ins, h = 10);
    for (p = chiusura) translate([p[0], p[1], cornice_z - m2_ins_l]) cylinder(d = m2_ins, h = 10);
    for (y = [y_basso + spess + 3.2, y_alto - spess - 3.2]) vite_giunta(taglio_cornice, y, frontale_s + 3);
}

// -------------------------------------------------------- guscio posteriore --
// Asola a L in ogni angolo: ingresso unico, scanalatura verso l'alto/basso
// (montaggio orizzontale) e verso l'esterno (montaggio verticale).
module asola() {
    translate([0, 0, -1]) cylinder(d = asola_testa + 0.6, h = fondo_s + 2);
    for (v = [[0, corsa], [corsa, 0]])
        hull() for (k = [0, 1]) translate([k*v[0], k*v[1], -1]) cylinder(d = asola_vite, h = fondo_s + 2);
}
module alle_asole()
    for (x = [0, 1], y = [0, 1]) translate([case_off[0], case_off[1], fondo_z])
        mirror([x, 0, 0]) mirror([0, y, 0]) translate([muro_orizz/2, muro_vert/2, 0]) children();

function libera(x, alto) = abs(x - taglio_x) > 7 &&
    len([for (p = chiusura) if ((p[1] > 0) == alto && abs(p[0] - x) < 6.5) 1]) == 0;

module feritoie()
    for (x = [-116 : 8 : 114]) {
        if (libera(x, true)) translate([x - 1.5, y_alto - spess - 1, 19]) cube([3, spess + 2, 14]);
        if (libera(x, false)) translate([x - 1.5, y_basso - 1, 19]) cube([3, spess + 2, 14]);
    }

module bordo_centraggio() difference() {
    union() {
        lastra(cornice_z - 2.5, cornice_z + e, spess + gioco);
        lastra(cornice_z, cornice_z + 6, spess - 0.1);
    }
    lastra(cornice_z - 3, cornice_z + 1, spess + gioco + 1.6);
    hull() {
        lastra(cornice_z + 0.9, cornice_z + 1, spess + gioco + 1.6);
        lastra(cornice_z + 6, cornice_z + 6.1, spess);
    }
    // spazio per colonnine e linguette della piastra
    for (p = fori) translate([p[0] - 5.5, sign(p[1])*85 - 10, 0]) cube([11, 20, cornice_z + 1]);
    for (p = chiusura) translate([p[0], p[1], 0]) cylinder(d = 9.7, h = cornice_z);
}

module guscio() difference() {
    union() {
        difference() {
            lastra(cornice_z, tot_z);
            lastra(cornice_z - 1, fondo_z, spess);
            // retro aperto: resta un bordo, piu' le piastrine delle asole
            difference() {
                lastra(fondo_z - 1, tot_z + 1, bordo);
                alle_asole() translate([-7, -7, -2]) linear_extrude(fondo_s + 4)
                    offset(r = 4) square([corsa + 18, corsa + 18]);
            }
        }
        bordo_centraggio();
        intersection() {
            lastra(cornice_z, tot_z);
            union() {
                for (s = [-1, 1]) sul_lato(s)
                    translate([-vano_l/2 - 3, cornice_z - vano_z, -rinforzo])
                        cube([vano_l + 6, tot_z - piastra_z, rinforzo]);
                for (p = chiusura) translate([p[0], p[1], cornice_z]) cylinder(d = 7, h = tot_z);
            }
        }
        // traversa di giunzione: unisce le due meta' e irrigidisce il retro
        translate([taglio_x - 5, y_basso + spess - e, tot_z - trav_h])
            cube([10, case_h - 2*spess + 2*e, trav_h]);
    }
    for (s = [-1, 1]) sul_lato(s) {
        // aperti verso la cornice: si stampano senza ponti ne' supporti
        translate([-vano_l/2, -vano_h/2 - 5, -griglia_s]) cube([vano_l, vano_h + 5, griglia_s + 1]);
        translate([-apert_l/2, -vano_h/2 - 5, -rinforzo - 1]) cube([apert_l, vano_h/2 + 5 + apert_h/2, rinforzo + 2]);
        viti_vano() translate([0, 0, -rinforzo - 1]) cylinder(d = m2_ins, h = rinforzo + 1);
    }
    for (p = chiusura) translate([p[0], p[1], 0]) {
        cylinder(d = m2_pass, h = tot_z);
        translate([0, 0, cornice_z + 3]) cylinder(d = m2_testa, h = tot_z);
    }
    for (y = [-78, -40, 0, 40, 78]) vite_giunta(taglio_x, y, tot_z - trav_h/2);
    alle_asole() asola();
    feritoie();
}

// ----------------------------------------------------------------- griglie --
module foro_conn(dim, viti) {
    translate([-dim[0]/2, -dim[1]/2, -5]) cube([dim[0], dim[1], 10]);
    for (x = [-1, 1]) translate([x*viti/2, 0, -5]) cylinder(d = conn_pass, h = 10);
}
module foro(tipo) {
    if (tipo == "dc")   translate([0, 0, -5]) cylinder(d = dc_d, h = 10);
    if (tipo == "puls") translate([0, 0, -5]) cylinder(d = puls_d, h = 10);
    if (tipo == "hdmi") foro_conn(hdmi_foro, hdmi_viti);
    if (tipo == "usb")  foro_conn(usb_foro, usb_viti);
    if (tipo == "lan")  foro_conn(lan_foro, lan_viti);
    if (tipo == "aria") for (x = [-44 : 8 : 44]) translate([x - 1.5, -8, -5]) cube([3, 16, 10]);
}

// Per una nuova variante basta aggiungere una riga: [connettore, posizione]
function contenuto(t) =
    t == "aerata"    ? [["aria", 0]] :
    t == "alim"      ? [["dc", -12], ["puls", 12]] :
    t == "alim_hdmi" ? [["dc", -38], ["puls", -21], ["hdmi", 16]] :
    t == "alim_lan"  ? [["dc", -38], ["puls", -21], ["lan", 16]] :
    t == "alim_usb"  ? [["dc", -38], ["puls", -21], ["usb", 16]] :
    t == "usb_lan"   ? [["usb", -23], ["lan", 23]] :
    [];

module flangia() difference() {
    translate([-vano_l/2 + gioco, -vano_h/2 + gioco, -griglia_s])
        cube([vano_l - 2*gioco, vano_h - 2*gioco, griglia_s]);
    viti_vano() {
        translate([0, 0, -griglia_s - 1]) cylinder(d = m2_pass, h = griglia_s + 2);
        translate([0, 0, -1.5]) cylinder(d = 4.4, h = 2);
    }
}
module griglia(t) difference() {
    flangia();
    for (c = contenuto(t)) translate([c[1], 0, 0]) foro(c[0]);
}

// ----------------------------------------------- stampante (segnaposto) -----
// Usa lo stesso attacco delle griglie; i cavi passano dall'apertura.
module stampante_flangia() difference() {
    flangia();
    translate([-45, -8, -5]) cube([90, 16, 10]);
}
module stampante_ingombro() translate([-70, -vano_z, 0.5]) cube([140, tot_z, 100]);

// ------------------------------------------------- elettronica indicativa ---
module elettronica() {
    color("black") translate([display_off[0] - display_dim[0]/2, display_off[1] - display_dim[1]/2, frontale_s])
        cube([display_dim[0], display_dim[1], display_s]);
    color("silver") difference() {
        union() {
            translate([-112, -70, piastra_z]) cube([222, 142, piastra_s]);
            for (p = fori) hull() {
                translate([p[0], p[1], piastra_z]) cylinder(d = 8, h = piastra_s);
                translate([p[0], sign(p[1])*66, piastra_z]) cylinder(d = 8, h = piastra_s);
            }
        }
        for (p = fori) translate([p[0], p[1], piastra_z - 1]) cylinder(d = m2_pass, h = 4);
    }
    z1 = pcb_z + 1.6;
    yb = pcb_min[1];
    yt = yb + pcb_dim[1];
    color("green") translate([pcb_min[0], yb, pcb_z]) cube([pcb_dim[0], pcb_dim[1], 1.6]);
    color("gainsboro") translate([hdmi_x - 7.5, yt - 9.5, z1]) cube([15, 13, 6]);
    color("gainsboro") translate([pcb_min[0] + pcb_dim[0] - 13.5, sd_y - 7.5, z1]) cube([15, 15, 2]);
    color("ivory") for (x = [2, 17, 32]) translate([x, yt - 8, z1]) cube([13, 6, 7]);
    color("ivory") translate([-25, yt - 8, z1]) cube([24, 6, 7]);
    // spazio disponibile per spina HDMI angolata + cavo
    color("red", 0.5) translate([hdmi_x - 10, yt + 4, z1 - 2.5]) cube([20, 30, 11]);
}

// ----------------------------------------------------------------- viste -----
module sul_vano(t, lato, d = 0) sul_lato(lato) translate([0, 0, d]) {
    if (t == "stampante") {
        color("orange") stampante_flangia();
        %stampante_ingombro();
    } else color("orange") griglia(t);
}
module assieme(d = 0) {
    if (mostra_cornice) color("dimgray") translate([0, 0, -d]) cornice();
    if (mostra_elettronica) elettronica();
    color("steelblue") translate([0, 0, d]) guscio();
    translate([0, 0, d]) { sul_vano(griglia_dx, 1, d/2); sul_vano(griglia_sx, -1, d/2); }
}
// orientamento di stampa del guscio: lato muro sul piatto
module sul_piatto(z) translate([0, 0, z]) rotate([180, 0, 0]) children();

if (parte == "assieme") assieme();
else if (parte == "esploso") assieme(50);
else if (parte == "cornice") cornice();
// angolino: 1 colonnina piastra, 1 chiusura e l'angolo in cui appoggia il display
else if (parte == "prova") intersection() {
    cornice();
    translate([99, y_basso - 1, -1]) cube([50, 21, 50]);
}
else if (parte == "cornice_sx") meta(taglio_cornice, -1) cornice();
else if (parte == "cornice_dx") meta(taglio_cornice, 1) cornice();
else if (parte == "guscio") sul_piatto(tot_z) guscio();
else if (parte == "guscio_sx") sul_piatto(tot_z) meta(taglio_x, -1) guscio();
else if (parte == "guscio_dx") sul_piatto(tot_z) meta(taglio_x, 1) guscio();
else if (parte == "griglia") translate([0, 0, griglia_s]) griglia(griglia_tipo);
else if (parte == "stampante_flangia") translate([0, 0, griglia_s]) stampante_flangia();
