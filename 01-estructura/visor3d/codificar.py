import trimesh, numpy as np, base64, json
# nombre, archivo, color, grupo, tipo de movimiento, desplazamientos z (copias)
PIEZAS = [
  ("Tapa del módulo superior", "tapa", "#c9ced6", "tapa", "fijo", None),
  ("Pared del servo", "pared", "#aab2be", "modulo", "fijo", None),
  ("Tubos guía de la corredera", "tubos", "#e9c46a", "modulo", "fijo", None),
  ("Servo MG996R", "servo", "#3f6bea", "modulo", "fijo", None),
  ("Ejes de las bisagras (varilla Ø3)", "ejes", "#9aa1ab", "modulo", "fijo", None),
  ("Cuerpo: base, rieles e isogrid", "cuerpo", "#b9bfc8", "cuerpo", "fijo", None),
  ("Lateral de detrás (isogrid)", "latYpos", "#c9ced6", "laterales", "fijo", None),
  ("Lateral de delante (isogrid)", "latYneg", "#c9ced6", "laterales", "fijo", None),
  ("Bandeja de potencia: 18650 + cargador y buck", "bandeja18650", "#d99a5b", "bandejas", "fijo", None),
  ("Batería 18650", "bateria", "#2c5f5a", "bandejas", "fijo", None),
  ("Bandeja", "bandeja", "#e5cf9f", "bandejas", "fijo", [55.6, 75.6]),
  ("Traversa de la base", "traversa", "#e9c46a", "cuerpo", "fijo", None),
  ("Soporte del panel −X (con su palanca)", "panelL", "#ff7a4d", "paneles", "panelL", None),
  ("Soporte del panel +X (con su palanca)", "panelR", "#ff7a4d", "paneles", "panelR", None),
  ("Corredera", "corredera", "#3cc47c", "modulo", "corredera", None),
  ("Biela", "biela", "#b3c7e6", "modulo", "biela", None),
  ("Bocina del servo", "bocina", "#f4f5f7", "modulo", "bocina", None),
  ("Pasador M2 (en la ranura)", "pasador", "#8d949e", "modulo", "bocina", None),
]
ESC = 50.0   # 1 unidad = 0,02 mm
b64 = lambda a: base64.b64encode(a.tobytes()).decode()
lineas = []
total = 0
for nombre, arch, color, grupo, mov, copias in PIEZAS:
    m = trimesh.load(f'stl/{arch}.stl', force='mesh')
    m.merge_vertices()
    s = trimesh.graph.smooth_shade(m, angle=np.radians(35))
    v = np.round(s.vertices * ESC).astype(np.int16)
    n = np.round(s.vertex_normals * 127).astype(np.int8)
    f = s.faces.astype(np.uint16 if len(v) < 65536 else np.uint32)
    rec = {"n": nombre, "c": color, "g": grupo, "m": mov, "p": b64(v), "v": b64(n), "i": b64(f), "i32": f.dtype == np.uint32}
    if copias: rec["z"] = copias
    linea = json.dumps(rec, ensure_ascii=False)
    total += len(linea)
    lineas.append(linea)
    print(f'{arch:14s} vértices {len(v):6d}  triángulos {len(f):6d}  {len(linea)/1024:7.1f} KB')
open('geometria.json', 'w').write('[\n' + ',\n'.join(lineas) + '\n]\n')
print(f'total {total/1024:.0f} KB')
