package funkin.ui.debug.asseteditor.commands;

#if FEATURE_ASSET_EDITOR
import funkin.data.notestyle.NoteStyleData;
import funkin.ui.debug.asseteditor.handlers.AssetEditorToolboxHandler;
import funkin.ui.debug.asseteditor.toolboxes.AssetEditorObjectsToolbox;

/**
 * Adds a Note Style created through the Asset Editor.
 */
@:access(funkin.ui.debug.asseteditor.AssetEditorState)
class CreateNoteStyleCommand implements AssetEditorCommand
{
  var noteStyleId:String;
  var data:NoteStyleData;

  public function new(noteStyleId:String, data:NoteStyleData)
  {
    this.noteStyleId = noteStyleId;
    this.data = data;
  }

  public function execute(state:AssetEditorState):Void
  {
    state.createNoteStyle(noteStyleId, data);

    var objectsToolbox:Null<AssetEditorObjectsToolbox> =
      AssetEditorToolboxHandler.getObjectsToolbox(state);

    if (objectsToolbox != null)
    {
      objectsToolbox.reloadEntries();
      objectsToolbox.selectEntry(NOTESTYLE, noteStyleId);
    }
  }

  public function undo(state:AssetEditorState):Void
  {
    state.removeCreatedNoteStyle(noteStyleId);

    AssetEditorToolboxHandler
      .getObjectsToolbox(state)?.reloadEntries();
  }

  public function shouldAddToHistory(
    state:AssetEditorState
  ):Bool
  {
    return true;
  }

  public function mergeWith(
    next:AssetEditorCommand
  ):Bool
  {
    return false;
  }

  public function toString():String
  {
    return 'Create Note Style "$noteStyleId"';
  }
}
#end
