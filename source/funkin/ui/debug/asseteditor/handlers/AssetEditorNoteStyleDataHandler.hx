package funkin.ui.debug.asseteditor.handlers;

#if FEATURE_ASSET_EDITOR
import funkin.data.animation.AnimationData.UnnamedAnimationData;
import funkin.data.notestyle.NoteStyleData.NoteStyleAssetData;
import funkin.data.notestyle.NoteStyleData.NoteStyleAssetsData;

/**
 * Handles the data of characters in the Asset Editor.
 */
@:access(funkin.ui.debug.asseteditor.AssetEditorState)
class AssetEditorNoteStyleDataHandler
{
  public static function newAnimation(?prefix:String):UnnamedAnimationData
  {
    return {
      prefix: prefix ?? '',
      assetPath: null,
      offsets: [0.0, 0.0],
      looped: false,
      flipX: false,
      flipY: false,
      frameRate: 24,
      frameIndices: [],
      animType: 'framelabel',
      renderType: ''
    };
  }

  public static function newAsset<T>(assetPath:String, ?data:T):NoteStyleAssetData<T>
  {
    return {
      assetPath: assetPath,
      scale: 1.0,
      offsets: [0.0, 0.0],
      renderType: 'sparrow',
      isPixel: false,
      alpha: 1.0,
      animated: false,
      data: data
    };
  }

  public static function getIndicesText(anim:UnnamedAnimationData):String
  {
    return AssetEditorCharacterDataHandler.formatFrameIndices(anim.frameIndices);
  }

  /**
   * Returns false without changing the animation if parsing fails.
   */
  public static function setIndices(anim:UnnamedAnimationData, text:String):Bool
  {
    var indices = AssetEditorCharacterDataHandler.parseFrameIndices(text);
    if (indices == null) return false;
    anim.frameIndices = indices;
    return true;
  }

  /**
   * An absent asset uses the fallback. The caller must supply a valid local
   * definition when switching back to local editing.
   */
  public static function usesDefault(assets:NoteStyleAssetsData, key:String):Bool
  {
    return Reflect.field(assets, key) == null;
  }

  public static function setUseDefault(assets:NoteStyleAssetsData, key:String, useDefault:Bool, createLocal:Void->Dynamic):Void
  {
    if (useDefault)
    {
      Reflect.deleteField(assets, key);
    }
    else if (Reflect.field(assets, key) == null)
    {
      Reflect.setField(assets, key, createLocal());
    }
  }

  /**
   * Edit the asset's shared offsets, not the animation's offsets.
   */
  public static function setAssetOffsets<T>(asset:NoteStyleAssetData<T>, x:Float, y:Float):Void
  {
    asset.offsets = [x, y];
  }
}
#end
