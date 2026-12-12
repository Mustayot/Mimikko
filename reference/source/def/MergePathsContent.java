/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.v
 * 原始类名 : MergePathsContent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/v.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.graphics.Path;
import android.os.Build;
import com.airbnb.lottie.model.content.MergePaths;
import java.util.ArrayList;
import java.util.List;
import java.util.ListIterator;

/* compiled from: MergePathsContent.java */
@TargetApi(19)
/* loaded from: classes.dex */
public class MergePathsContent implements GreedyContent, x {
    private final MergePaths gZ;
    private final String name;
    private final Path gX = new Path();
    private final Path gY = new Path();
    private final Path path = new Path();
    private final List<x> gG = new ArrayList();

    public v(MergePaths mergePaths) {
        if (Build.VERSION.SDK_INT < 19) {
            throw new IllegalStateException("Merge paths are not supported pre-KitKat.");
        }
        this.name = mergePaths.getName();
        this.gZ = mergePaths;
    }

    @Override // def.t
    public void a(ListIterator<m> listIterator) {
        while (listIterator.hasPrevious() && listIterator.previous() != this) {
        }
        while (listIterator.hasPrevious()) {
            m previous = listIterator.previous();
            if (previous instanceof PathContent) {
                this.gG.add((x) previous);
                listIterator.remove();
            }
        }
    }

    @Override // def.m
    public void b(List<m> list, List<m> list2) {
        for (int i = 0; i < this.gG.size(); i++) {
            this.gG.get(i).b(list, list2);
        }
    }

    @Override // def.x
    public Path getPath() {
        this.path.reset();
        switch (this.gZ.dc()) {
            case Merge:
                bV();
                break;
            case Add:
                a(Path.Op.UNION);
                break;
            case Subtract:
                a(Path.Op.REVERSE_DIFFERENCE);
                break;
            case Intersect:
                a(Path.Op.INTERSECT);
                break;
            case ExcludeIntersections:
                a(Path.Op.XOR);
                break;
        }
        return this.path;
    }

    @Override // def.m
    public String getName() {
        return this.name;
    }

    private void bV() {
        for (int i = 0; i < this.gG.size(); i++) {
            this.path.addPath(this.gG.get(i).getPath());
        }
    }

    @TargetApi(19)
    private void a(Path.Op op) {
        this.gY.reset();
        this.gX.reset();
        for (int size = this.gG.size() - 1; size >= 1; size--) {
            x xVar = this.gG.get(size);
            if (xVar instanceof ContentGroup) {
                n nVar = (n) xVar;
                List<x> bQ = nVar.bQ();
                for (int size2 = bQ.size() - 1; size2 >= 0; size2--) {
                    Path path = bQ.get(size2).getPath();
                    path.transform(nVar.bR());
                    this.gY.addPath(path);
                }
            } else {
                this.gY.addPath(xVar.getPath());
            }
        }
        x xVar2 = this.gG.get(0);
        if (xVar2 instanceof ContentGroup) {
            n nVar2 = (n) xVar2;
            List<x> bQ2 = nVar2.bQ();
            for (int i = 0; i < bQ2.size(); i++) {
                Path path2 = bQ2.get(i).getPath();
                path2.transform(nVar2.bR());
                this.gX.addPath(path2);
            }
        } else {
            this.gX.set(xVar2.getPath());
        }
        this.path.op(this.gX, this.gY, op);
    }
}
