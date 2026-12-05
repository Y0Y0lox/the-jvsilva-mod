function onPlayerMiss(event) {
    if (event.noteType == "PencilNotes") {
        PlayState.instance.gameOver();
    }
}
