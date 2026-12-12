/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cel
 * 原始类名 : Trie
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cel.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.LinkedBlockingDeque;

/* compiled from: Trie.java */
/* loaded from: classes3.dex */
public class Trie {
    private cej dZo;
    private cem dZs;

    private cel(cem cemVar) {
        this.dZs = cemVar;
        this.dZo = new State();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void oZ(String str) {
        if (str == null || str.length() == 0) {
            return;
        }
        cej cejVar = this.dZo;
        for (char c : str.toCharArray()) {
            Character valueOf = Character.valueOf(c);
            if (this.dZs.aVe()) {
                valueOf = Character.valueOf(Character.toLowerCase(valueOf.charValue()));
            }
            cejVar = cejVar.d(valueOf);
        }
        if (this.dZs.aVe()) {
            str = str.toLowerCase();
        }
        cejVar.oY(str);
    }

    public Collection<cek> pa(String str) {
        ArrayList arrayList = new ArrayList();
        int i = -1;
        for (ceg cegVar : ac(str)) {
            if (cegVar.getStart() - i > 1) {
                arrayList.add(a(cegVar, str, i));
            }
            arrayList.add(a(cegVar, str));
            i = cegVar.getEnd();
        }
        if (str.length() - i > 1) {
            arrayList.add(a((ceg) null, str, i));
        }
        return arrayList;
    }

    private cek a(ceg cegVar, String str, int i) {
        return new FragmentToken(str.substring(i + 1, cegVar == null ? str.length() : cegVar.getStart()));
    }

    private cek a(ceg cegVar, String str) {
        return new MatchToken(str.substring(cegVar.getStart(), cegVar.getEnd() + 1), cegVar);
    }

    public Collection<ceg> ac(CharSequence charSequence) {
        cen cenVar = new DefaultEmitHandler();
        a(charSequence, cenVar);
        List<ceg> aVf = cenVar.aVf();
        if (this.dZs.aVc()) {
            a(charSequence, aVf);
        }
        if (this.dZs.aVd()) {
            b(charSequence, aVf);
        }
        if (!this.dZs.aVb()) {
            new org.ahocorasick.interval.b(aVf).ck(aVf);
        }
        return aVf;
    }

    public boolean ad(CharSequence charSequence) {
        return ae(charSequence) != null;
    }

    public void a(CharSequence charSequence, ceo ceoVar) {
        cej cejVar = this.dZo;
        for (int i = 0; i < charSequence.length(); i++) {
            Character valueOf = Character.valueOf(charSequence.charAt(i));
            if (this.dZs.aVe()) {
                valueOf = Character.valueOf(Character.toLowerCase(valueOf.charValue()));
            }
            cejVar = a(cejVar, valueOf);
            if (a(i, cejVar, ceoVar) && this.dZs.aVa()) {
                return;
            }
        }
    }

    public ceg ae(CharSequence charSequence) {
        if (!this.dZs.aVb()) {
            Collection<ceg> ac = ac(charSequence);
            if (ac == null || ac.isEmpty()) {
                return null;
            }
            return ac.iterator().next();
        }
        cej cejVar = this.dZo;
        for (int i = 0; i < charSequence.length(); i++) {
            Character valueOf = Character.valueOf(charSequence.charAt(i));
            if (this.dZs.aVe()) {
                valueOf = Character.valueOf(Character.toLowerCase(valueOf.charValue()));
            }
            cejVar = a(cejVar, valueOf);
            Collection<String> aUO = cejVar.aUO();
            if (aUO != null && !aUO.isEmpty()) {
                for (String str : aUO) {
                    ceg cegVar = new Emit((i - str.length()) + 1, i, str);
                    if (!this.dZs.aVc() || !a(charSequence, cegVar)) {
                        return cegVar;
                    }
                }
            }
        }
        return null;
    }

    private boolean a(CharSequence charSequence, ceg cegVar) {
        if (cegVar.getStart() == 0 || !Character.isAlphabetic(charSequence.charAt(cegVar.getStart() - 1))) {
            return cegVar.getEnd() + 1 != charSequence.length() && Character.isAlphabetic(charSequence.charAt(cegVar.getEnd() + 1));
        }
        return true;
    }

    private void a(CharSequence charSequence, List<ceg> list) {
        ArrayList arrayList = new ArrayList();
        for (ceg cegVar : list) {
            if (a(charSequence, cegVar)) {
                arrayList.add(cegVar);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            list.remove((ceg) it.next());
        }
    }

    private void b(CharSequence charSequence, List<ceg> list) {
        long length = charSequence.length();
        ArrayList arrayList = new ArrayList();
        for (ceg cegVar : list) {
            if ((cegVar.getStart() != 0 && !Character.isWhitespace(charSequence.charAt(cegVar.getStart() - 1))) || (cegVar.getEnd() + 1 != length && !Character.isWhitespace(charSequence.charAt(cegVar.getEnd() + 1)))) {
                arrayList.add(cegVar);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            list.remove((ceg) it.next());
        }
    }

    private cej a(cej cejVar, Character ch) {
        cej b = cejVar.b(ch);
        while (b == null) {
            cejVar = cejVar.aUP();
            b = cejVar.b(ch);
        }
        return b;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aUS() {
        LinkedBlockingDeque linkedBlockingDeque = new LinkedBlockingDeque();
        for (cej cejVar : this.dZo.aUQ()) {
            cejVar.a(this.dZo);
            linkedBlockingDeque.add(cejVar);
        }
        while (!linkedBlockingDeque.isEmpty()) {
            cej cejVar2 = (cej) linkedBlockingDeque.remove();
            for (Character ch : cejVar2.aUR()) {
                cej b = cejVar2.b(ch);
                linkedBlockingDeque.add(b);
                cej aUP = cejVar2.aUP();
                while (aUP.b(ch) == null) {
                    aUP = aUP.aUP();
                }
                cej b2 = aUP.b(ch);
                b.a(b2);
                b.G(b2.aUO());
            }
        }
    }

    private boolean a(int i, cej cejVar, ceo ceoVar) {
        Collection<String> aUO = cejVar.aUO();
        boolean z = false;
        if (aUO != null && !aUO.isEmpty()) {
            for (String str : aUO) {
                ceoVar.a(new Emit((i - str.length()) + 1, i, str));
                z = true;
            }
        }
        return z;
    }

    public static a aUT() {
        return new R();
    }

    /* compiled from: Trie.java */
    public static class R {
        private cem dZs;
        private cel dZt;

        private a() {
            this.dZs = new TrieConfig();
            this.dZt = new Trie(this.dZs);
        }

        public a aUU() {
            this.dZs.gO(true);
            return this;
        }

        public a aUV() {
            this.dZs.gL(false);
            return this;
        }

        public a aUW() {
            this.dZs.gM(true);
            return this;
        }

        public a aUX() {
            this.dZs.gN(true);
            return this;
        }

        public a pb(String str) {
            this.dZt.oZ(str);
            return this;
        }

        public a aUY() {
            this.dZt.dZs.gK(true);
            return this;
        }

        public cel aUZ() {
            this.dZt.aUS();
            return this.dZt;
        }
    }
}
