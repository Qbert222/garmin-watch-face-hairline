import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class FaceApp extends Application.AppBase {

    private var _view as FaceView?;

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        var view = new FaceView();
        _view = view;
        if (WatchUi has :WatchFaceDelegate) {
            return [view, new FaceDelegate(view)];
        }
        return [view];
    }

    // Settings changed in the Connect IQ phone app (fenix 6 / 7).
    function onSettingsChanged() as Void {
        if (_view != null) {
            _view.loadConfig();
        }
    }
}
