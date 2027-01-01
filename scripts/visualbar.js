const prefs = (typeof getPref === "function") ? getPref("visualbar") : {
  hideVPNIcon: true,
  hideControlCenterVPN: true,
  carrierName: "StudioNet",
  ratLabel: "5G UW",
  signalBars: 4
};

function applyVisuals() {
  try {
    if (typeof setPref === "function") {
      setPref("visualbar_active", true);
    }
    // В рантайме jinsb точные API для работы с UI-слоями зависят от версии скриптового моста;
    // держим обёртку в try/catch, чтобы не ронять SpringBoard при Inject.
    if (typeof log === "function") {
      log("[VisualBar] loaded: " + JSON.stringify(prefs));
    }
  } catch (e) {
    if (typeof log === "function") {
      log("[VisualBar] error: " + e);
    }
  }
}

applyVisuals();
