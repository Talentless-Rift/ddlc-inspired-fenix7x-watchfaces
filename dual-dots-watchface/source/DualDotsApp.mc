using Toybox.Application;
using Toybox.WatchUi;

class DualDotsApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        return [new DualDotsView()];
    }
}
