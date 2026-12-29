"""A könyv számítógépes jelenetei Blenderrel (Cycles): felvágott hengerzár, hét színes csappal.
Futtatás: blender -b -P render3d.py -- nev1 nev2 [--gyors]"""

import math
import os
import random
import sys

import bpy
from mathutils import Matrix, Vector

KOD = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(os.path.dirname(os.path.dirname(KOD)), "03_KEPEK_RENDEREK")
ARG = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
GYORS = "--gyors" in ARG
rnd = random.Random(7)


# ---------- alapok ----------
def uj(w=1760, h=2460, minta=96):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = "CYCLES"
    try:
        p = bpy.context.preferences.addons["cycles"].preferences
        p.compute_device_type = "METAL"
        p.get_devices()
        for d in p.devices:
            d.use = d.type == "METAL"
        s.cycles.device = "GPU"
    except Exception as e:
        print("CPU:", e)
    s.cycles.samples = 32 if GYORS else minta
    s.cycles.use_denoising = True
    s.cycles.max_bounces = 8
    s.cycles.transparent_max_bounces = 16
    s.cycles.volume_bounces = 1
    s.cycles.sample_clamp_indirect = 4
    s.render.resolution_x, s.render.resolution_y = w, h
    s.render.resolution_percentage = 40 if GYORS else 100
    s.render.image_settings.file_format = "JPEG"
    s.render.image_settings.quality = 94
    s.view_settings.view_transform = "AgX"
    s.view_settings.look = "AgX - Medium High Contrast"
    s.world = bpy.data.worlds.new("V")
    s.world.use_nodes = True
    rnd.seed(7)
    return s


def anyag(nev, szin, durva=0.85, zaj=0.0, skala=3.0, szin2=None, bump=0.0, fem=0.0, emi=None, ero=0.0, nyujt=(1, 1, 1), tav=0.1):
    """Fizikai anyag zajos színnel és domborzattal; nyujt: a zaj tengelyenkénti sűrűsége."""
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    b = n["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*szin, 1)
    b.inputs["Roughness"].default_value = durva
    b.inputs["Metallic"].default_value = fem
    if emi:
        b.inputs["Emission Color"].default_value = (*emi, 1)
        b.inputs["Emission Strength"].default_value = ero
    if zaj or bump:
        tc, mp = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeMapping")
        mp.inputs["Scale"].default_value = nyujt
        li.new(tc.outputs["Object"], mp.inputs["Vector"])
    if zaj:
        t = n.new("ShaderNodeTexNoise")
        t.inputs["Scale"].default_value = skala
        t.inputs["Detail"].default_value = 9
        t.inputs["Roughness"].default_value = 0.65
        li.new(mp.outputs["Vector"], t.inputs["Vector"])
        r = n.new("ShaderNodeValToRGB")
        r.color_ramp.elements[0].position = 0.5 - zaj / 2
        r.color_ramp.elements[1].position = 0.5 + zaj / 2
        r.color_ramp.elements[0].color = (*(szin2 or [c * 0.5 for c in szin]), 1)
        r.color_ramp.elements[1].color = (*szin, 1)
        li.new(t.outputs["Fac"], r.inputs["Fac"])
        li.new(r.outputs["Color"], b.inputs["Base Color"])
    if bump:
        t2 = n.new("ShaderNodeTexNoise")
        t2.inputs["Scale"].default_value = skala * 5
        t2.inputs["Detail"].default_value = 8
        li.new(mp.outputs["Vector"], t2.inputs["Vector"])
        bu = n.new("ShaderNodeBump")
        bu.inputs["Strength"].default_value = bump
        bu.inputs["Distance"].default_value = tav
        li.new(t2.outputs["Fac"], bu.inputs["Height"])
        li.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


def halo(nev, v, f, m, sima=False):
    me = bpy.data.meshes.new(nev)
    me.from_pydata([tuple(map(float, x)) for x in v], [], f)
    me.update()
    if sima:
        for p in me.polygons:
            p.use_smooth = True
    o = bpy.data.objects.new(nev, me)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def kocka(x, y, z, a, b, h, m, w=0.0):
    v = [(x + s * a / 2, y + t * b / 2, zz) for zz in (z, z + h) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    o = halo("kocka", v, [(3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)], m)
    if w:
        k = o.modifiers.new("b", "BEVEL")
        k.width, k.segments = w, 2
    return o


def henger(x, y, z, r, h, m, r2=None, n=32, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=h, location=(x, y, z + h / 2), rotation=rot)
    o = bpy.context.object
    o.data.materials.append(m)
    for p in o.data.polygons:
        p.use_smooth = len(p.vertices) == 4
    return o


def rudak(nev, vonalak, r, m):
    """Sok vékony rúd egyetlen görbeként."""
    c = bpy.data.curves.new(nev, "CURVE")
    c.dimensions, c.bevel_depth, c.bevel_resolution = "3D", r, 1
    for L in vonalak:
        s = c.splines.new("POLY")
        s.points.add(len(L) - 1)
        for p, q in zip(s.points, L, strict=True):
            p.co = (*q, 1)
    o = bpy.data.objects.new(nev, c)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def nap(az, mag, ero=4.0, szin=(1, 0.95, 0.85), szog=0.5):
    """az: azimut a +y iránytól jobbra, fok; mag: magasság, fok."""
    d = bpy.data.lights.new("nap", "SUN")
    d.energy, d.color, d.angle = ero, szin, math.radians(szog)
    o = bpy.data.objects.new("nap", d)
    a, e = math.radians(az), math.radians(mag)
    v = Vector((math.sin(a) * math.cos(e), math.cos(a) * math.cos(e), math.sin(e)))
    o.rotation_euler = v.to_track_quat("Z", "Y").to_euler()
    o.visible_glossy = szog < 20  # a széles kitöltő fény ne látsszon korongként az üvegen
    bpy.context.scene.collection.objects.link(o)


def pont(x, y, z, w, szin=(1, 0.6, 0.3), r=0.1, tukor=True):
    d = bpy.data.lights.new("l", "POINT")
    d.energy, d.color, d.shadow_soft_size = w, szin, r
    o = bpy.data.objects.new("l", d)
    o.location = (x, y, z)
    o.visible_camera, o.visible_transmission, o.visible_glossy = False, False, tukor
    bpy.context.scene.collection.objects.link(o)


def kamera(hely, cel, mm=35, fst=None, tav=None, fel=0.0, old=0.0):
    d = bpy.data.cameras.new("k")
    d.lens, d.clip_end, d.sensor_fit, d.shift_y, d.shift_x = mm, 200000, "HORIZONTAL", fel, old
    if fst:
        d.dof.use_dof = True
        d.dof.aperture_fstop = fst
        d.dof.focus_distance = tav or (Vector(hely) - Vector(cel)).length
    o = bpy.data.objects.new("k", d)
    o.location = hely
    o.rotation_euler = (Vector(hely) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    bpy.context.scene.camera = o


# ---------- a felvágott zár ----------
# A zár a hátán fekszik, a metszet síkja z = 0. A kulcs +y irányban megy be, a csapok +x irányban állnak.
R = 1.0  # a henger sugara: x = R a nyírási vonal
KOZ, ELSO = 0.82, 0.95  # csapok köze, az első csap helye
HOSSZ = ELSO + 6 * KOZ + 0.85
FURAT, MELY = 0.235, 3.15  # a csapfuratok sugara és mélysége
VAGAS = (0.30, -0.02, 0.22, 0.40, 0.06, 0.34, 0.14)  # a kulcs bevágásainak magassága csaponként
SZINEK = ((0.012, 0.20, 0.24), (0.46, 0.055, 0.016), (0.72, 0.36, 0.02), (0.035, 0.085, 0.42), (0.17, 0.05, 0.34), (0.36, 0.028, 0.15), (0.16, 0.27, 0.025))


def logikai(o, L, muv="DIFFERENCE"):
    """Kivonás a megadott testekkel; a segédtestek utána eltűnnek."""
    for q in L:
        m = o.modifiers.new("l", "BOOLEAN")
        m.operation, m.solver, m.object = muv, "EXACT", q
        bpy.context.view_layer.objects.active = o
        bpy.ops.object.modifier_apply(modifier=m.name)
        bpy.data.objects.remove(q)


def eltorve(o, w=0.02):
    k = o.modifiers.new("b", "BEVEL")
    k.width, k.segments, k.limit_method, k.angle_limit = w, 3, "ANGLE", math.radians(40)


def rud(x0, x1, y, r, m, n=64):
    """x irányú henger x0 és x1 között."""
    return henger((x0 + x1) / 2, y, -(x1 - x0) / 2, r, x1 - x0, m, n=n, rot=(0, math.pi / 2, 0))


def hasab(P, z0, z1, m):
    """Zárt sokszög az xy síkban, z0 és z1 között kihúzva."""
    n = len(P)
    v = [(x, y, z) for z in (z0, z1) for x, y in P]
    return halo("hasab", v, [tuple(range(n - 1, -1, -1)), tuple(range(n, 2 * n))] + [(i, (i + 1) % n, n + (i + 1) % n, n + i) for i in range(n)], m)


def iv(cx, cy, r, a, b, n=40):
    return [(cx + r * math.cos(math.radians(a + (b - a) * i / n)), cy + r * math.sin(math.radians(a + (b - a) * i / n))) for i in range(n + 1)]


def zar(M, be=0.0):
    """be: mennyire van még kijjebb a kulcs. Ha kint van, a csapok lecsúsznak, és elzárják a hengert."""
    mag = -1.35
    keret = [(-1.55, 0), (3.55, 0), (3.55, HOSSZ), (-1.55, HOSSZ)]
    haz = hasab(keret, mag, 0, M["haz"])
    logikai(haz, [henger(0, HOSSZ / 2, -HOSSZ / 2 - 0.5, R + 0.012, HOSSZ + 1, M["haz"], n=128, rot=(math.pi / 2, 0, 0))])
    csap = [ELSO + KOZ * i for i in range(7)]
    logikai(haz, [rud(0.5, MELY, y, FURAT, M["haz"]) for y in csap])
    eltorve(haz, 0.035)
    # a henger: félbevágva, csapfuratokkal és kulcscsatornával
    dug = henger(0, HOSSZ / 2 - 0.05, -(HOSSZ + 0.3) / 2, R, HOSSZ + 0.3, M["henger"], n=128, rot=(math.pi / 2, 0, 0))
    logikai(dug, [kocka(0, HOSSZ / 2, 0, 4, HOSSZ + 4, 3, M["henger"])])
    logikai(dug, [rud(-0.2, 1.6, y, FURAT, M["henger"]) for y in csap])
    logikai(dug, [kocka(-0.14, HOSSZ / 2 - 0.6, -0.11, 1.32, HOSSZ + 0.6, 0.6, M["henger"])])
    eltorve(dug, 0.018)
    # a csapok: alul a színes, fölötte az ellencsap és a rugó
    for i, y in enumerate(csap):
        also = VAGAS[i] if be < 0.1 else -0.42
        hossz = R - VAGAS[i]
        o = rud(also + 0.13, also + hossz, y, FURAT - 0.02, M["csap"][i])
        eltorve(o, 0.03)
        k = henger(0, 0, 0, FURAT - 0.02, 0.15, M["csap"][i], 0.07, n=64, rot=(0, -math.pi / 2, 0))
        k.location = (also + 0.055, y, 0)
        a = also + hossz + 0.012
        o = rud(a, a + 0.72, y, FURAT - 0.02, M["ellen"])
        eltorve(o, 0.03)
        t = MELY - 0.02 - (a + 0.72)
        L = [((a + 0.74) + t * q / 260, y + 0.165 * math.cos(q / 260 * 2 * math.pi * 6.5), 0.165 * math.sin(q / 260 * 2 * math.pi * 6.5)) for q in range(261)]
        rudak("rugo", [L], 0.026, M["rugo"])
    kulcs(M, -be)


def kulcs(M, dy=0.0, hely=None):
    """A kulcs: fogazott szár, váll, kerek fej lyukkal. A fogak a csapok helyén mélyednek be."""
    veg = ELSO + 6 * KOZ + 0.62
    P = [(-0.72, -0.55), (-0.72, veg - 0.25), (-0.40, veg)]
    fel = 0.62
    F = [(0.02, veg)]
    for i in range(6, -1, -1):
        y, x = ELSO + KOZ * i, VAGAS[i]
        F += [(x, y + 0.13), (x, y - 0.13)]
        if i:
            x2 = VAGAS[i - 1]
            F.append((min(fel, max(x, x2) + 0.17), y - KOZ / 2 + (x - x2) * 0.35))
    F += [(fel, 0.28), (fel, -0.18), (0.98, -0.18), (0.98, -0.55)]
    P += F
    # a fej: lekerekített háromkaréj egyetlen körvonalként
    fej = iv(0.13, -2.95, 1.95, 68, -248, 110)
    P = P + [(0.62, -0.95)] + fej + [(-0.40, -0.95)]
    o = hasab([(x, y + dy) for x, y in P], -0.085, 0.085, M["kulcs"])
    logikai(o, [henger(0.13, -4.22 + dy, -1, 0.36, 2, M["kulcs"], n=64)])
    logikai(o, [kocka(-0.36, 2.6 + dy, 0.045, 0.16, 6.4, 0.2, M["kulcs"])])  # horony a szár hosszában
    for x, y, a, b in ((-0.42, -2.6, 0.2, 1.5), (0.16, -2.6, 1.05, 0.2)):  # a ⊢ jel a fejen
        logikai(o, [kocka(x, y + dy, 0.03, a, b, 0.2, M["kulcs"])])
        kocka(x, y + dy, 0.02, a - 0.01, b - 0.01, 0.035 - 0.004 * (a > b), M["csap"][1])
    eltorve(o, 0.022)
    if hely:
        o.location, o.rotation_euler = hely
    return o


def szinpad(w, h, minta, ero=0.5):
    uj(w, h, minta)
    w = bpy.context.scene.world.node_tree.nodes["Background"]
    w.inputs[0].default_value, w.inputs[1].default_value = (0.16, 0.24, 0.27, 1), ero
    M = {
        "asztal": anyag("asztal", (0.010, 0.060, 0.070), 0.88, 0.7, 0.5, (0.006, 0.040, 0.048), 0.22, tav=0.02),
        "haz": anyag("haz", (0.78, 0.50, 0.17), 0.30, 0.4, 1.2, (0.70, 0.43, 0.135), 0.10, fem=1.0, nyujt=(1.2, 26, 1.2), tav=0.004),
        "henger": anyag("henger", (0.90, 0.66, 0.30), 0.22, 0.4, 1.2, (0.82, 0.57, 0.23), 0.08, fem=1.0, nyujt=(26, 1.2, 1.2), tav=0.004),
        "ellen": anyag("ellen", (0.62, 0.62, 0.60), 0.22, fem=1.0),
        "rugo": anyag("rugo", (0.75, 0.76, 0.78), 0.20, fem=1.0),
        "kulcs": anyag("kulcs", (0.74, 0.75, 0.74), 0.24, 0.4, 1.4, (0.64, 0.65, 0.65), 0.07, fem=1.0, nyujt=(1.2, 22, 1.2), tav=0.004),
        "csap": [anyag(f"csap{i}", c, 0.20) for i, c in enumerate(SZINEK)],
    }
    kocka(0, 0, -1.85, 900, 900, 0.5, M["asztal"])
    return M


def lampa(x, y, z, w, meret, szin, cel=(0, 2, 0)):
    """Puha fényű lap, amely a fémen hosszú, tiszta csillogást ad."""
    d = bpy.data.lights.new("lap", "AREA")
    d.energy, d.color, d.shape, d.size, d.size_y = w, szin, "RECTANGLE", *meret
    o = bpy.data.objects.new("lap", d)
    o.location = (x, y, z)
    o.rotation_euler = (Vector((x, y, z)) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    o.visible_camera = False
    bpy.context.scene.collection.objects.link(o)


def fenyek(folso=(-3, 9, 21, 1500, (7, 7))):
    """folso: a kamera tükörirányába tett nagy lap, ettől fénylik a metszet lapja."""
    nap(-58, 32, 3.0, (1.0, 0.80, 0.56), 1.5)
    lampa(-9, 8, 10, 900, (3, 12), (1.0, 0.84, 0.62))
    lampa(10, -4, 9, 420, (2.5, 9), (0.62, 0.84, 1.0))
    lampa(1, 14, 7, 380, (10, 2), (1.0, 0.92, 0.8))
    lampa(*folso, (1.0, 0.93, 0.82))


def boritokep():
    M = szinpad(1760, 2460, 160)
    zar(M)
    fenyek()
    kamera_forgatva((1.7, -3.7, 15.4), (0.85, 0.62, -0.3), 50, -24, fel=0.115)


def hatkep():
    """Hátsó borító: a csapok közelről."""
    M = szinpad(1760, 2460, 140, 0.4)
    zar(M)
    fenyek()
    kamera_forgatva((4.3, 1.7, 11.4), (1.0, 2.2, 0.0), 50, 0, 4.0, 11.4, 0.40, 0.0)


def cimkep():
    """Címoldal: a kulcs még kívül, a csapok lent."""
    M = szinpad(1760, 2460, 140)
    zar(M, 6.3)
    fenyek()
    kamera_forgatva((0.9, -7.4, 19.4), (0.75, -2.3, -0.3), 46, 0)


def narancs():
    """Harminc narancs négyzetes gúlában: a Kepler-sejtés rakása."""
    uj(1800, 1240, 150)
    w = bpy.context.scene.world.node_tree.nodes["Background"]
    w.inputs[0].default_value, w.inputs[1].default_value = (0.42, 0.50, 0.55, 1), 0.5
    lap = anyag("lap", (0.018, 0.085, 0.10), 0.8, 0.6, 0.6, (0.010, 0.055, 0.066), 0.15, tav=0.02)
    kocka(0, 0, -0.5, 900, 900, 0.5, lap)
    csutka = anyag("csutka", (0.12, 0.16, 0.03), 0.7)
    r = 1.0
    for sz in range(4):
        n = 4 - sz
        for i in range(n):
            for j in range(n):
                x, y, z = (2 * i - n + 1) * r, (2 * j - n + 1) * r, r + sz * r * math.sqrt(2)
                f = rnd.uniform(0.86, 1.06)
                h = anyag("hej", (0.86 * f, 0.24 * f * rnd.uniform(0.85, 1.2), 0.012), 0.40, 0.5, 7.0, (0.80 * f, 0.19 * f, 0.008), 0.5, tav=0.012)
                b = h.node_tree.nodes["Principled BSDF"]
                b.inputs["Subsurface Weight"].default_value = 0.12
                b.inputs["Subsurface Radius"].default_value = (0.25, 0.08, 0.02)
                bpy.ops.mesh.primitive_uv_sphere_add(segments=96, ring_count=48, radius=r * 0.998, location=(x, y, z))
                o = bpy.context.object
                for v in o.data.vertices:  # behorpadás a szár helyén
                    t = math.hypot(v.co.x, v.co.y)
                    if v.co.z > 0 and t < 0.28:
                        v.co.z -= 0.05 * (1 - t / 0.28) ** 2
                for p in o.data.polygons:
                    p.use_smooth = True
                o.data.materials.append(h)
                c = henger(0, 0, 0.93, 0.055, 0.035, csutka, 0.04, n=9)
                c.parent = o
                o.rotation_euler = (rnd.uniform(-1.3, 1.3), rnd.uniform(-1.3, 1.3), rnd.uniform(0, 6.28))
    nap(-128, 36, 5.6, (1.0, 0.88, 0.72), 3)
    lampa(-9, -6, 9, 420, (5, 5), (1.0, 0.92, 0.8), (0, 0, 2))
    lampa(9, -7, 8, 260, (4, 6), (0.70, 0.88, 1.0), (0, 0, 2))
    kamera((5.2, -15.5, 7.4), (0.1, 0, 2.15), 46, 8.0, 15)


def kamera_forgatva(hely, cel, mm, fok, fst=None, tav=None, fel=0.0, old=0.0):
    """Kamera, amely a saját tengelye körül is el van forgatva."""
    kamera(hely, cel, mm, fst, tav, fel, old)
    o = bpy.context.scene.camera
    o.rotation_euler = (o.rotation_euler.to_matrix() @ Matrix.Rotation(math.radians(fok), 3, "Z")).to_euler()


for nev in [a for a in ARG if not a.startswith("--")]:
    globals()[nev]()
    ut = os.path.join(KI, nev + ("_proba" if GYORS else "") + ".jpg")
    bpy.context.scene.render.filepath = ut
    bpy.ops.render.render(write_still=True)
    print("KESZ", ut)
