// Psych camera offset adaptation.
function onGetCamPos(event) {
    if (isPlayer) event.x -= 2 * cameraOffset.x;
}
