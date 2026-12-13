var windows = workspace.stackingOrder;
for (var i = windows.length - 1; i >= 0; i--) {
    var w = windows[i];
    if (w.resourceClass === "com.github.th-ch.youtube-music") {
        if (!w.minimized && workspace.activeWindow === w) {
            w.minimized = true;
        } else {
            w.minimized = false;
            w.desktops = [workspace.currentDesktop];
            workspace.activeWindow = w;
        }
        break;
    }
}
