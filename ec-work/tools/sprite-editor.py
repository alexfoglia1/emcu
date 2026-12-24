import os
import struct
import tempfile
import tkinter as tk
from pathlib import Path
from tkinter import filedialog, messagebox

BASE = Path(__file__).resolve().parent
BG, PANEL, FIELD = "#101620", "#1a2433", "#0c121b"
FG, MUTED, MINT = "#f3f6fc", "#a9bbd2", "#53e2c2"
FONT = "Segoe UI" if os.name == "nt" else "DejaVu Sans"
MONO = "Consolas" if os.name == "nt" else "DejaVu Sans Mono"


def rgb(value):
    return "#" + "".join(f"{(value >> shift) & 15:x}" * 2 for shift in (8, 4, 0))


def segment(x, y, x1, y1):
    """Integer line between consecutive mouse samples."""
    dx, dy = abs(x1-x), -abs(y1-y)
    sx, sy = (1 if x < x1 else -1), (1 if y < y1 else -1)
    err = dx + dy
    while True:
        yield x, y
        if (x, y) == (x1, y1):
            break
        twice = 2 * err
        if twice >= dy:
            err += dy
            x += sx
        if twice <= dx:
            err += dx
            y += sy


# Each pair of hex digits is one row of a five-column bitmap.
_GLYPHS = {}
for chars, rows in (
    ("ABCDEFGHIJKLMNOPQRSTUVWXYZ", """
    0e11111f111111 1e11111e11111e 0f10101010100f 1e11111111111e 1f10101e10101f
    1f10101e101010 0f10101711110f 1111111f111111 1f04040404041f 0702020212120c
    11121418141211 1010101010101f 111b1515111111 11191513111111 0e11111111110e
    1e11111e101010 0e11111115120d 1e11111e141211 0f10100e01011e 1f040404040404
    1111111111110e 11111111110a04 1111111515150a 11110a040a1111 11110a04040404
    1f01020408101f"""),
    ("abcdefghijklmnopqrstuvwxyz", """
    00000e010f110f 1010161911111e 00000e1010110e 01010d1311110f 00000e111f100e
    0609081c080808 000f110f01010e 10101619111111 04000c0404040e 0200060202120c
    10101214181412 0c04040404040e 00001a15151515 00001619111111 00000e1111110e
    001e11111e1010 000f11110f0101 00001619101010 00000f100e011e 08081c08080906
    0000111111130d 00001111110a04 0000111115150a 0000110a040a11 0011110f01010e
    00001f0204081f"""),
    ("0123456789", """
    0e11131519110e 040c040404040e 0e11010204081f 1e01010e01011e 02060a121f0202
    1f10101e01011e 0e10101e11110e 1f010204080808 0e11110e11110e 0e11110f01010e"""),
    (" .,:;!?'\u0022-+*/\\=()[]<>_#%&@$^|`~{}", """
    00000000000000 00000000000606 00000000060800 00040400040400 00040400040800
    04040404040004 0e110102040004 04040800000000 0a0a0000000000 0000001f000000
    0004041f040400 00150e1f0e1500 01010204081010 10100804020101 00001f001f0000
    02040808080402 08040202020408 0e08080808080e 0e02020202020e 02040810080402
    08040201020408 0000000000001f 0a0a1f0a1f0a0a 18190204081303 0c12140815120d
    0e11171d16100e 040f140e051e04 040a1100000000 04040404040404 08040200000000
    00000815020000 03040408040403 18040402040418"""),
):
    for char, bits in zip(chars, rows.split()):
        _GLYPHS[char] = bytes.fromhex(bits)

for char, base in zip("àèéìòùáíóú", "aeeiouaiou"):
    accent = (8, 4) if char in "àèìòù" else (2, 4)
    _GLYPHS[char] = bytes(accent) + _GLYPHS[base][2:]
    cap = _GLYPHS[base.upper()]
    _GLYPHS[char.upper()] = bytes(accent) + bytes(cap[i] for i in (0, 1, 3, 5, 6))
_GLYPHS["’"] = _GLYPHS["'"]
_GLYPHS["°"] = bytes.fromhex("06090600000000")


def text_runs(text, x, y, scale, width, height):
    """Visible horizontal runs (x, y, width, height). Leave background intact."""
    start = x
    for char in text.replace(r"\n", "\n"):
        if y >= height:
            break
        if char == "\n":
            x, y = start, y + 8 * scale
            continue
        if x >= width:
            continue
        for row, bits in enumerate(_GLYPHS.get(char, _GLYPHS["?"])):
            top = y + row * scale
            if top >= height:
                break
            col = 0
            while col < 5:
                if not bits & (16 >> col):
                    col += 1
                    continue
                first = col
                while col < 5 and bits & (16 >> col):
                    col += 1
                left = x + first * scale
                if left < width:
                    yield left, top, min(width, x + col * scale) - left, min(scale, height - top)
        x += 6 * scale


def filename(name):
    name = name.strip()
    if name.lower().endswith(".bin"):
        name = name[:-4].strip()
    if not name or name.endswith(".") or any(c in name for c in '/\\:*?"<>|'):
        raise ValueError("Inserisci un nome file valido senza percorso.")
    return name + ".bin"


def write_pair(paths, pixels, palette):
    # Stage both files before replacing any existing output.
    staged = []
    try:
        for path, data in zip(paths, (bytes(pixels), struct.pack("<256H", *palette))):
            with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as f:
                staged.append(Path(f.name))
                f.write(data)
        for temp, path in zip(staged, paths):
            temp.replace(path)
    finally:
        for temp in staged:
            if temp.exists():
                temp.unlink()


def label(parent, text="", color=FG, size=10, bold=False, mono=False, **kw):
    return tk.Label(parent, text=text, fg=color, bg=parent["bg"], bd=0,
                    font=(MONO if mono else FONT, size, "bold" if bold else "normal"), **kw)


def button(parent, text, cmd, accent=False):
    return tk.Button(parent, text=text, command=cmd, relief="flat", bd=0,
                     bg=MINT if accent else "#2b3a50", fg=BG if accent else FG,
                     activebackground="#92f3dd", activeforeground=BG,
                     font=(FONT, 10, "bold"), cursor="hand2", padx=13, pady=6)


def entry(parent, value, width):
    e = tk.Entry(parent, width=width, bg=FIELD, fg=FG, insertbackground=MINT,
                 selectbackground="#265d70", font=(MONO, 11), relief="flat",
                 highlightthickness=1, highlightbackground="#39485d", highlightcolor=MINT)
    e.insert(0, value)
    return e


class Editor(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("EMCU  /  Sprite Editor 2.1")
        self.configure(bg=BG)
        self.geometry("1100x805")
        self.minsize(890, 670)
        self.w = self.h = 16
        self.pixels = bytearray(256)
        self.palette = [i << 4 for i in range(256)]
        self.index = 255
        self.history = []
        self.last = None
        self.started = False
        self.dirty = False
        self.grid_enabled = tk.BooleanVar(value=True)
        self.columnconfigure(0, weight=3)
        self.columnconfigure(1, weight=2)
        self.rowconfigure(2, weight=1)

        top = tk.Frame(self, bg=BG)
        top.grid(row=0, columnspan=2, sticky="ew", padx=18, pady=14)
        label(top, "EMCU", MINT, 15, True).pack(side="left")
        label(top, "Sprite Editor", FG, 14, True).pack(side="left", padx=(6, 18))
        self.width_box = entry(top, 16, 5)
        self.height_box = entry(top, 16, 5)
        for name, box in (("Width", self.width_box), ("Height", self.height_box)):
            label(top, name, MUTED).pack(side="left", padx=(7, 4))
            box.pack(side="left", ipady=5)
            box.bind("<Return>", self.resize_sprite)
        button(top, "Carica Sprite", self.load_sprite).pack(side="left", padx=8)
        button(top, "Carica Palette", self.load_palette).pack(side="left", padx=6)
        button(top, "Applica", self.resize_sprite).pack(side="right", padx=6)
        button(top, "Pulisci", self.clear).pack(side="right", padx=6)
        button(top, "Annulla", self.undo).pack(side="right", padx=6)

        tools = tk.Frame(self, bg=PANEL)
        tools.grid(row=1, columnspan=2, sticky="ew", padx=18, pady=(0, 9))
        tools.columnconfigure(4, weight=1)
        self.tool = tk.StringVar(value="Matita")
        self.anchor = self.hover = None
        self.drag_line = False
        self.scale = tk.IntVar(value=1)
        self.dot = None
        self.buttons = {}
        for col, mode in enumerate(("Matita", "Segmento", "Testo")):
            b = button(tools, mode, lambda m=mode: self.change_tool(m))
            b.grid(row=0, column=col, padx=(5, 0), pady=5)
            self.buttons[mode] = b
        label(tools, "Scrivi qui", MINT, 9, True).grid(row=0, column=3, padx=(14, 5))
        self.caption = entry(tools, "", 8)
        self.caption.grid(row=0, column=4, sticky="ew", padx=(0, 8), ipady=5)
        self.caption.bind("<FocusIn>", self.activate_text)
        self.caption.bind("<Return>", self.apply_text)
        self.value = tk.StringVar()
        self.caption.configure(textvariable=self.value)
        label(tools, "Scala", MUTED, 9).grid(row=0, column=5)
        tk.Spinbox(tools, values=tuple(range(1, 9)), textvariable=self.scale,
                   state="readonly", readonlybackground=FIELD, fg=FG, width=3,
                   buttonbackground="#33465d", relief="flat", font=(MONO, 11)
                   ).grid(row=0, column=6, padx=6, ipady=4)
        self.apply_button = button(tools, "Inserisci", self.apply_text, True)
        self.apply_button.grid(row=0, column=7, padx=(0, 5))
        self.hint = label(tools, color=MUTED, size=9, anchor="w")
        self.hint.grid(row=1, column=0, columnspan=8, sticky="ew", padx=10, pady=(0, 5))
        self.bind("<Escape>", self.cancel_tool)

        left = tk.Frame(self, bg=PANEL, width=405)
        right = tk.Frame(self, bg=PANEL, width=325)
        for col, panel in enumerate((left, right)):
            panel.grid(row=2, column=col, sticky="nsew", padx=(18 if col == 0 else 0, 12 if col == 0 else 18))
            panel.grid_propagate(False)
            panel.columnconfigure(0, weight=1)
            panel.rowconfigure(1, weight=1)
        self.info = label(left, mono=True, bold=True)
        self.info.grid(row=0, sticky="w", padx=14, pady=12)
        tk.Checkbutton(left, text="Griglia", variable=self.grid_enabled, command=self.draw,
                       bg=PANEL, fg=FG, activebackground=PANEL, activeforeground=MINT,
                       selectcolor=FIELD, font=(FONT, 10)).grid(row=0, sticky="e", padx=10)
        self.canvas = tk.Canvas(left, bg=FIELD, highlightthickness=0, cursor="crosshair")
        self.canvas.grid(row=1, sticky="nsew", padx=12)
        self.coords = label(left, "Trascina per disegnare  ·  Destro per campionare", MUTED, 9)
        self.coords.grid(row=2, sticky="w", padx=13, pady=12)
        self.canvas.bind("<Configure>", self.draw)
        self.canvas.bind("<Button-1>", self.press)
        self.canvas.bind("<B1-Motion>", self.drag)
        self.canvas.bind("<ButtonRelease-1>", self.release)
        self.canvas.bind("<Button-3>", self.sample)
        self.canvas.bind("<Motion>", self.position)
        self.canvas.bind("<Double-Button-1>", self.double_click)
        self.canvas.bind("<Leave>", lambda e: self.preview(self.anchor))
        self.value.trace_add("write", self.refresh_preview)
        self.scale.trace_add("write", self.refresh_preview)
        self.change_tool()

        label(right, "Palette", FG, 12, True).grid(row=0, sticky="w", padx=14, pady=11)
        label(right, "256  /  RGB444", MUTED, 10, mono=True).grid(row=0, sticky="e", padx=14)
        self.colors = tk.Canvas(right, bg=PANEL, highlightthickness=0, cursor="hand2")
        self.colors.grid(row=1, sticky="nsew", padx=9)
        self.colors.bind("<Configure>", self.draw_palette)
        self.colors.bind("<Button-1>", self.select)
        self.colors.bind("<Button-3>", self.edit)
        line = tk.Frame(right, bg=PANEL)
        line.grid(row=2, sticky="ew", padx=14, pady=(6, 0))
        self.chip = tk.Label(line, width=4)
        self.chip.pack(side="left", ipady=3)
        self.current = label(line, mono=True, bold=True)
        self.current.pack(side="left", padx=8)
        label(right, "Sinistro per scegliere  ·  Destro per modificare", MUTED, 9).grid(
            row=3, sticky="w", padx=14, pady=10)

        out = tk.Frame(self, bg=BG)
        out.grid(row=3, columnspan=2, sticky="ew", padx=18, pady=(13, 0))
        out.columnconfigure(0, weight=1)
        self.folder = entry(out, "../examples/assets/", 20)
        self.sprite_name = entry(out, "sprite_front", 16)
        self.palette_name = entry(out, "palette", 14)
        for col, name, box in ((0, "Cartella di output", self.folder),
                               (2, "Sprite", self.sprite_name), (3, "Palette", self.palette_name)):
            label(out, name, MUTED, 9).grid(row=0, column=col, sticky="w", pady=(0, 4))
            box.grid(row=1, column=col, sticky="ew", ipady=6, padx=(0, 8))
        button(out, "…", self.browse).grid(row=1, column=1, padx=(0, 12))
        button(out, "Save", self.save, True).grid(row=1, column=4, sticky="ns")
        self.status = label(self, color=MINT, size=9, anchor="w", width=1)
        self.status.grid(row=4, columnspan=2, sticky="ew", padx=18, pady=9)
        self.status.config(text="Ctrl+S  Salva     Ctrl+Z  Annulla     ·     1 byte per pixel")
        self.bind("<Control-s>", self.save)
        self.bind("<Control-z>", self.undo)
        self.protocol("WM_DELETE_WINDOW", self.close)

    def activate_text(self, event=None):
        if self.tool.get() != "Testo":
            self.change_tool("Testo")

    def change_tool(self, mode="Matita"):
        self.tool.set(mode)
        self.reset_preview()
        for name, b in self.buttons.items():
            b.configure(bg=MINT if name == mode else "#2b3a50",
                        fg=BG if name == mode else FG)
        if mode == "Testo":
            self.caption.focus_set()
        else:
            self.canvas.focus_set()

    def update_hint(self):
        mode = self.tool.get()
        if mode == "Matita":
            msg = "Trascina per disegnare   ·   Doppio clic per scrivere   ·   Destro per campionare"
        elif mode == "Segmento":
            msg = ("Scegli il primo punto o trascina da un estremo all’altro" if not self.anchor
                   else f"Inizio {self.anchor}   ·   Clic sul secondo punto per finire   ·   Esc annulla")
        else:
            lines = self.value.get().split(r"\n")
            scale = self.scale.get()
            w = max(0, max(map(len, lines))*6-1)*scale
            h = (len(lines)*8-1)*scale
            x, y = self.anchor or (0, 0)
            msg = ("Clicca sullo sprite per posizionare il testo" if not self.anchor
                   else f"Origine {self.anchor}   ·   Invio conferma   ·   Esc annulla")
            msg += f"   ·   {w}×{h} px"
            if x+w > self.w or y+h > self.h:
                msg += "   ·   Testo tagliato ai bordi"
            else:
                msg += r"   ·   \n per andare a capo"
        self.hint.config(text=msg)

    def reset_preview(self):
        self.canvas.delete("preview", "marker")
        self.last = self.anchor = self.hover = self.dot = None
        self.drag_line = False
        self.update_hint()

    def cancel_tool(self, event=None):
        self.change_tool(self.tool.get() if self.anchor else "Matita")

    def mark(self):
        self.canvas.delete("marker")
        if self.anchor:
            x, y = self.anchor
            z = self.zoom
            x = self.ox + x*z + z//2
            y = self.oy + y*z + z//2
            r = max(4, z//2)
            for color, width in (("black", 3), (MINT, 1)):
                self.canvas.create_rectangle(x-r, y-r, x+r, y+r, outline=color,
                                             width=width, tags="marker")

    def place_text(self, point):
        self.anchor = point
        self.refresh_preview()
        self.caption.focus_set()
        self.caption.icursor("end")

    def apply_text(self, event=None):
        if self.tool.get() != "Testo":
            self.change_tool("Testo")
        if not self.value.get().strip():
            self.caption.focus_set()
            self.hint.config(text="Digita una scritta nel campo accanto a Scrivi qui.")
            return
        point = self.anchor or (0, 0)
        if not any(self.shapes(point)):
            self.hint.config(text="Testo fuori dai bordi. Clicca più in alto o più a sinistra.")
            return
        self.commit(point)
        self.change_tool("Matita")

    def double_click(self, event):
        point = self.cell(event)
        if not point:
            return
        if self.tool.get() == "Segmento":
            if point != self.anchor:
                self.press(event)
            return
        # Tk also sends the first click. Roll back only that isolated pencil dot.
        if self.dot and self.dot[0] == point:
            _, old, self.history, self.dirty, status = self.dot
            self.pixels[point[1]*self.w+point[0]] = old
            self.status.config(text=status)
            self.draw()
        self.change_tool("Testo")
        self.place_text(point)
        self.caption.selection_range(0, "end")

    def shapes(self, point):
        if self.tool.get() == "Segmento" and self.anchor:
            for x, y in segment(*self.anchor, *point):
                yield x, y, 1, 1
        elif self.tool.get() == "Testo":
            yield from text_runs(self.value.get(), *point, self.scale.get(), self.w, self.h)

    def preview(self, point):
        if self.hover == point:
            return
        self.hover = point
        self.canvas.delete("preview")
        if point is None:
            return
        z = self.zoom
        ink = rgb(self.palette[self.index])
        for x, y, w, h in self.shapes(point):
            x0, y0 = self.ox + x*z, self.oy + y*z
            self.canvas.create_rectangle(x0, y0, x0+w*z, y0+h*z,
                                         outline="", fill=ink, tags="preview")
        self.canvas.tag_raise("grid")
        self.canvas.tag_raise("marker")

    def commit(self, point):
        data = self.pixels[:]
        for x, y, w, h in self.shapes(point):
            run = bytes([self.index]) * w
            for row in range(y, y+h):
                offset = row*self.w+x
                data[offset:offset+w] = run
        self.reset_preview()
        if data != self.pixels:
            self.remember()
            self.pixels = data
            self.draw()

    def refresh_preview(self, *_):
        self.update_hint()
        point = self.anchor or self.hover
        if point and self.tool.get() != "Matita":
            self.hover = None
            self.preview(point)
            self.mark()

    def snapshot(self):
        return self.w, self.h, self.pixels[:], self.palette[:]

    def remember(self):
        self.history.append(self.snapshot())
        self.history = self.history[-50:]
        self.dirty = True
        self.status.config(text="Modifiche da salvare")

    def undo(self, event=None):
        if self.anchor:
            self.cancel_tool()
            return
        self.reset_preview()
        if self.history:
            self.w, self.h, self.pixels, self.palette = self.history.pop()
            self.last = None
            self.sync_size()
            self.draw()
            self.draw_palette()
            self.dirty = True
            self.status.config(text="Ultima modifica annullata")

    def sync_size(self):
        for box, value in ((self.width_box, self.w), (self.height_box, self.h)):
            box.delete(0, "end")
            box.insert(0, value)

    def resize_sprite(self, event=None):
        try:
            w, h = int(self.width_box.get()), int(self.height_box.get())
            if not (1 <= w <= 320 and 1 <= h <= 240):
                raise ValueError
        except ValueError:
            messagebox.showerror("Dimensioni", "Width da 1 a 320, Height da 1 a 240.", parent=self)
            return False
        if (w, h) != (self.w, self.h):
            self.remember()
            data = bytearray(w*h)
            n = min(w, self.w)
            for y in range(min(h, self.h)):
                data[y*w:y*w+n] = self.pixels[y*self.w:y*self.w+n]
            self.reset_preview()
            self.w, self.h, self.pixels = w, h, data
            self.draw()
        self.sync_size()
        return True
        
        

    def clear(self):
        self.reset_preview()
        if any(self.pixels):
            self.remember()
            self.pixels = bytearray(self.w*self.h)
            self.draw()

    def draw(self, event=None):
        c = self.canvas
        cw, ch = c.winfo_width(), c.winfo_height()
        self.zoom = z = max(1, min(cw//self.w, ch//self.h))
        self.ox, self.oy = (cw-self.w*z)//2, (ch-self.h*z)//2
        c.delete("all")
        self.hover = None
        table = list(map(rgb, self.palette))
        raw = tk.PhotoImage(master=self, width=self.w, height=self.h)
        raw.put(" ".join("{"+" ".join(table[i] for i in self.pixels[p:p+self.w])+"}"
                         for p in range(0, len(self.pixels), self.w)))
        self.image = raw.zoom(z, z)
        c.create_image(self.ox, self.oy, image=self.image, anchor="nw")
        if z >= 6 and self.grid_enabled.get():
            for x in range(1, self.w):
                c.create_line(self.ox+x*z, self.oy, self.ox+x*z, self.oy+self.h*z, fill="#344052", tags="grid")
            for y in range(1, self.h):
                c.create_line(self.ox, self.oy+y*z, self.ox+self.w*z, self.oy+y*z, fill="#344052", tags="grid")
        self.info.config(text=f"{self.w} × {self.h}   /   {len(self.pixels)} B")
        self.refresh_preview()

    def cell(self, event):
        x, y = (event.x-self.ox)//self.zoom, (event.y-self.oy)//self.zoom
        if 0 <= x < self.w and 0 <= y < self.h:
            return x, y

    def position(self, event):
        point = self.cell(event)
        if self.tool.get() != "Matita" and not (self.tool.get() == "Testo" and self.anchor):
            self.preview(point)
        if point:
            x, y = point
            self.coords.config(text=f"X {x}    Y {y}     ·     Indice 0x{self.pixels[y*self.w+x]:02X}")

    def press(self, event):
        point = self.cell(event)
        if point is None:
            return
        self.canvas.focus_set()
        if self.tool.get() == "Segmento":
            if self.anchor is None:
                self.anchor = point
                self.hover = None
                self.preview(point)
                self.mark()
                self.update_hint()
            elif self.anchor != point:
                self.commit(point)
            return
        if self.tool.get() == "Testo":
            self.place_text(point)
            return
        self.dot = (point, self.pixels[point[1]*self.w+point[0]], self.history[:],
                    self.dirty, self.status["text"])
        self.last = None
        self.started = False
        self.drag(event)

    def drag(self, event):
        point = self.cell(event)
        if self.tool.get() != "Matita":
            if self.tool.get() == "Segmento" and self.anchor and point and point != self.anchor:
                self.drag_line = True
            self.position(event)
            return
        if self.dot and point != self.dot[0]:
            self.dot = None
        if point:
            for x, y in segment(*(self.last or point), *point):
                pos = y*self.w+x
                if self.pixels[pos] != self.index:
                    if not self.started:
                        self.remember()
                        self.started = True
                    self.pixels[pos] = self.index
                    z = self.zoom
                    self.image.put(rgb(self.palette[self.index]), to=(x*z, y*z, (x+1)*z, (y+1)*z))
            self.position(event)
        self.last = point

    def release(self, event):
        if self.tool.get() == "Segmento" and self.anchor and self.drag_line:
            point = self.cell(event)
            if point:
                self.commit(point)
            else:
                self.reset_preview()
        self.last = None

    def sample(self, event):
        point = self.cell(event)
        if point:
            x, y = point
            self.index = self.pixels[y*self.w+x]
            self.draw_palette()

    def draw_palette(self, event=None):
        c = self.colors
        c.delete("all")
        w, h = c.winfo_width(), c.winfo_height()
        self.step = s = max(1, (min(w, h)-6)//16)
        self.px, self.py = (w-16*s)//2, (h-16*s)//2
        for i, value in enumerate(self.palette):
            x, y = self.px+i%16*s, self.py+i//16*s
            c.create_rectangle(x, y, x+s-1, y+s-1, fill=rgb(value), outline="")
        i = self.index
        x, y = self.px+i%16*s, self.py+i//16*s
        c.create_rectangle(x-1, y-1, x+s, y+s, outline="black", width=4)
        c.create_rectangle(x-1, y-1, x+s, y+s, outline="white", width=2)
        self.refresh_preview()
        self.chip.config(bg=rgb(self.palette[i]))
        self.current.config(text=f"#{i:03d}  0x{i:02X}    RGB 0x{self.palette[i]:03X}")

    def select(self, event):
        x, y = (event.x-self.px)//self.step, (event.y-self.py)//self.step
        if 0 <= x < 16 and 0 <= y < 16:
            self.index = y*16+x
            self.draw_palette()
            return True
        return False

    def edit(self, event):
        if not self.select(event):
            return
        i = self.index
        win = tk.Toplevel(self, bg=PANEL)
        win.title(f"RGB444  /  Indice {i}")
        win.transient(self)
        win.resizable(False, False)
        preview = label(win, mono=True, size=14, bold=True)
        preview.pack(fill="x", padx=16, pady=16, ipady=12)
        channels = [tk.IntVar(win, (self.palette[i] >> k) & 15) for k in (8, 4, 0)]

        def value():
            r, g, b = [v.get() for v in channels]
            return r*256 + g*16 + b

        def update(*_):
            r, g, b = [v.get() for v in channels]
            preview.config(text=f"0x{value():03X}", bg=rgb(value()),
                           fg="#101620" if 3*r+6*g+b > 77 else "white")

        def apply(event=None):
            if self.palette[i] != value():
                self.remember()
                self.palette[i] = value()
                self.draw_palette()
                self.draw()
            win.destroy()

        for name, var, color in zip("RGB", channels, ("#ff8086", "#65df9e", "#81b8ff")):
            row = tk.Frame(win, bg=PANEL)
            row.pack(padx=16)
            label(row, name, color, 12, True).pack(side="left", padx=5)
            tk.Scale(row, from_=0, to=15, variable=var, orient="horizontal", length=260,
                     bg=PANEL, fg=FG, activebackground=color, troughcolor=FIELD,
                     highlightthickness=0, command=update).pack(side="left")
        update()
        button(win, "Applica", apply, True).pack(side="right", padx=16, pady=16)
        button(win, "Annulla", win.destroy).pack(side="left", padx=16, pady=16)
        win.bind("<Return>", apply)
        win.bind("<Escape>", lambda e: win.destroy())
        win.grab_set()
        win.focus_set()

    def directory(self):
        text = self.folder.get().strip()
        if not text:
            raise ValueError("Inserisci la cartella di output.")
        return (BASE / Path(text).expanduser()).resolve()

    def browse(self):
        try:
            start = self.directory()
        except (ValueError, OSError):
            start = BASE
        folder = filedialog.askdirectory(parent=self, initialdir=str(start if start.is_dir() else BASE))
        if folder:
            self.folder.delete(0, "end")
            self.folder.insert(0, folder)

    def save(self, event=None):
        if self.tool.get() == "Testo" and self.anchor and self.value.get().strip():
            self.apply_text()
        if not self.resize_sprite():
            return
        try:
            folder = self.directory()
            paths = [folder / filename(box.get()) for box in (self.sprite_name, self.palette_name)]
            if paths[0].name.casefold() == paths[1].name.casefold():
                raise ValueError("Usa due nomi diversi per sprite e palette.")
            folder.mkdir(parents=True, exist_ok=True)
            existing = [str(p) for p in paths if p.exists()]
            if existing and not messagebox.askyesno("Save", "Sovrascrivere?\n"+"\n".join(existing), parent=self):
                return
            write_pair(paths, self.pixels, self.palette)
        except (OSError, ValueError) as err:
            messagebox.showerror("Salvataggio", str(err), parent=self)
            return
        self.dirty = False
        self.status.config(text=f"Salvati   {paths[0].name} ({len(self.pixels)} B)   +   {paths[1].name} (512 B)")
    
    def load_palette(self, event=None):
        try:
            start = self.directory()
        except (ValueError, OSError):
            start = BASE
        try:
            file = filedialog.askopenfile(parent=self, mode="rb", initialdir=str(start if start.is_dir() else BASE), filetypes=[("EMCU Palette", "*.bin")])
            if file is None:
                return
            with file:
                data = file.read()
                
            if len(data) != 512:
                raise ValueError(f"Attesi 512 byte, letti {len(data)}")
                
            palette = list(struct.unpack("<256H", data))
            if any(c > 0xFFF for c in palette):
                raise ValueError("Palette RGB444 non valida")

            self.remember()
            self.palette = palette
            self.draw_palette()
            self.draw()
        except (OSError, ValueError, struct.error) as err:
            messagebox.showerror("Caricamento palette", str(err), parent=self)
        
    def load_sprite(self, event=None):
        try:
            start = self.directory()
        except (ValueError, OSError):
            start = BASE
        try:
            file = filedialog.askopenfile(parent=self, mode="rb", initialdir=str(start if start.is_dir() else BASE), filetypes=[("EMCU Sprite", "*.bin")])
            if file is None:
                return
            with file:
                data = file.read()
            
            N = self.w * self.h
            if len(data) != N:
                raise ValueError(f"Attesi {N} byte, letti {len(data)}")

            self.remember()
            self.reset_preview()
            self.pixels = bytearray(data)
            self.draw()
        except (OSError, ValueError, struct.error) as err:
            messagebox.showerror("Caricamento sprite", str(err), parent=self)

    def close(self):
        if not self.dirty or messagebox.askyesno("Esci", "Chiudere senza salvare le modifiche?", parent=self):
            self.destroy()


if __name__ == "__main__":
    Editor().mainloop()
