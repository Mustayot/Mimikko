/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bau
 * 原始类名 : NoteModel
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bau.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.model.FileDownloadModel;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* compiled from: NoteModel.java */
/* loaded from: classes3.dex */
public class NoteModel implements Cloneable {

    @zt("cate")
    public int cate;

    @zt("childNum")
    public int childNum;

    @zt("contentId")
    public long contentId;

    @zt("createTime")
    public long createTime;

    @zt("id")
    public long id;

    @zt("parentId")
    public long parentId;

    @zt("type")
    public int type;

    @zt("updateTime")
    public long updateTime;

    @zt("title")
    public String title = "";

    @zt(FileDownloadModel.bzY)
    public String path = "";

    @zt("locked")
    public boolean locked = false;

    @zt("deleted")
    public boolean deleted = false;

    @zt("content")
    public String content = "";

    @zt("flag")
    public int flag = 0;

    @zt(CommonNetImpl.TAG)
    public String tag = "";

    public boolean isFile() {
        return this.type == 0;
    }

    public boolean aoh() {
        return this.type == 1;
    }

    public boolean isLocked() {
        return this.locked;
    }

    public boolean canWrite() {
        return (this.flag & 1) == 0;
    }

    public boolean aoi() {
        return (this.flag & 2) == 0;
    }

    public boolean aoj() {
        return (this.flag & 4) == 0;
    }

    public boolean aok() {
        return (this.flag & 8) == 0;
    }

    public boolean aol() {
        return (this.flag & 16) == 0;
    }

    public boolean aom() {
        return aoi() || aoj() || aok() || aol();
    }

    public boolean aon() {
        return this.id == -100 && this.cate == 0;
    }

    public boolean aoo() {
        return this.id == -101 && this.cate == 1;
    }

    public boolean aop() {
        return this.id == -102 && this.cate == 2;
    }

    public Object clone() {
        try {
            return super.clone();
        } catch (CloneNotSupportedException e) {
            e.printStackTrace();
            return null;
        }
    }

    public String toString() {
        return "NoteModel{id=" + this.id + ", parentId=" + this.parentId + ", title='" + this.title + "', createTime=" + this.createTime + ", updateTime=" + this.updateTime + ", type=" + this.type + ", cate=" + this.cate + ", childNum=" + this.childNum + ", path='" + this.path + "', locked=" + this.locked + ", deleted=" + this.deleted + ", contentId=" + this.contentId + ", content='" + this.content + "', flag=" + this.flag + ", tag='" + this.tag + "'}";
    }
}
