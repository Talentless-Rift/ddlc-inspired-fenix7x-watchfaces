using Toybox.Application;
using Toybox.WatchUi;

class PinkDotsApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        return [new PinkDotsView()];
    }
}
