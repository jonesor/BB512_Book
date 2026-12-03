# Builds the combined photo panels for the coevolution lecture (Figure & Bullets picture, 5.567 x 4.25 in at 300 dpi).
from PIL import Image
W, H, G = 1670, 1275, 24
BG = (0xFB, 0xFA, 0xF6)
S = "source/"

def cell(path, w, h, cx=0.5, cy=0.5, zoom=1.0):
    im = Image.open(S + path).convert("RGB")
    iw, ih = im.size
    scale = max(w / iw, h / ih) * zoom
    cw, ch = w / scale, h / scale
    left = min(max(cx * iw - cw / 2, 0), iw - cw)
    top = min(max(cy * ih - ch / 2, 0), ih - ch)
    return im.crop((round(left), round(top), round(left + cw), round(top + ch))).resize((w, h), Image.LANCZOS)

def fit(path, w, h, fill=(0, 0, 0)):
    """Scale the whole photo to fit the cell and pad with a plain colour (for photos on plain backgrounds)."""
    im = Image.open(S + path).convert("RGB")
    im.thumbnail((w, h), Image.LANCZOS)
    out = Image.new("RGB", (w, h), fill)
    out.paste(im, ((w - im.width) // 2, (h - im.height) // 2))
    return out

def save(name, parts):
    out = Image.new("RGB", (W, H), BG)
    for im, xy in parts:
        out.paste(im, xy)
    out.save(name, quality=92, dpi=(300, 300))

hw, hh = (W - G) // 2, (H - G) // 2
# Crabs and snails: green crab over flat periwinkles
save("crab_periwinkle_pair.jpg", [
    (cell("green_crab_HansHillewaert.jpg", W, hh, 0.5, 0.45), (0, 0)),
    (cell("flat_periwinkle_HZell.jpg", W, hh, 0.5, 0.5), (0, H - hh))])
# Bats and moths: luna moth (left), barbastelle and Bertholdia (right)
save("bats_moths_panel.jpg", [
    (cell("luna_moth_DavidnotMD.jpg", hw, H, 0.5, 0.5), (0, 0)),
    (cell("barbastelle_Robiller.jpg", hw, hh, 0.5, 0.5, 1.15), (W - hw, 0)),
    (cell("bertholdia_trigona_Ajcoyote.jpg", hw, hh, 0.5, 0.5), (W - hw, H - hh))])
# Invaders: lionfish over cane toad (alternative)
save("invaders_pair_toad.jpg", [
    (fit("lionfish_MichaelGaebler.jpg", W, hh, (19, 20, 18)), (0, 0)),
    (cell("cane_toad_Benjamint444.jpg", W, hh, 0.5, 0.45), (0, H - hh))])
# Invaders: feral cat over lionfish (as used)
save("invaders_pair.jpg", [
    (cell("feral_cat_BrisbaneCityCouncil.jpg", W, hh, 0.5, 0.36), (0, 0)),
    (fit("lionfish_MichaelGaebler.jpg", W, hh, (19, 20, 18)), (0, H - hh))])
# Anachronisms: avocado | ground sloth / tambalacoque seeds | dodo
save("anachronisms_grid.jpg", [
    (cell("avocado_IvarLeidus.jpg", hw, hh, 0.5, 0.5), (0, 0)),
    (cell("megatherium_skeleton_APK.jpg", hw, hh, 0.45, 0.35), (W - hw, 0)),
    (cell("tambalacoque_seeds_PeterMaas.jpg", hw, hh, 0.42, 0.8, 1.7), (0, H - hh)),
    (cell("dodo_skeleton_KKPCW.jpg", hw, hh, 0.5, 0.36), (W - hw, H - hh))])
print("done")
# Which interactions can coevolve?: mutualism (bumblebee on columbine) | brood parasitism (reed warbler feeding a cuckoo chick)
save("interactions_pair.jpg", [
    (cell("bumblebee_aquilegia_Roo72.jpg", hw, H, 0.36, 0.5), (0, 0)),
    (cell("reed_warbler_cuckoo_PerHaraldOlsen.jpg", hw, H, 0.5, 0.5), (W - hw, 0))])
# 30 cm hook: Wallace's 1867 illustration of a hawkmoth feeding at Angraecum | a 30 cm spur against a tape measure
PW, PH, pw = 1700, 1400, (1700 - G) // 2
out = Image.new("RGB", (PW, PH), BG)
out.paste(cell("wallace_1867_moth_angraecum_TWWood.jpg", pw, PH, 0.5, 0.45), (0, 0))
out.paste(cell("angraecum_spur_ruler_Orchideen100.jpg", pw, PH, 0.5, 0.5), (PW - pw, 0))
out.save("darwin_orchid_pair.jpg", quality=92, dpi=(300, 300))
