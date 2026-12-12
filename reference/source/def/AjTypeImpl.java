/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cex
 * 原始类名 : AjTypeImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cex.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.annotation.Annotation;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.EnumSet;
import java.util.List;
import java.util.Set;
import org.aspectj.lang.reflect.AdviceKind;
import org.aspectj.lang.reflect.DeclareAnnotation;
import org.aspectj.lang.reflect.PerClauseKind;

/* compiled from: AjTypeImpl.java */
/* loaded from: classes3.dex */
public class AjTypeImpl<T> implements org.aspectj.lang.reflect.c<T> {
    private static final String dZJ = "ajc$";
    private Class<T> clazz;
    private org.aspectj.lang.reflect.x[] dZK = null;
    private org.aspectj.lang.reflect.x[] dZL = null;
    private org.aspectj.lang.reflect.a[] dZM = null;
    private org.aspectj.lang.reflect.a[] dZN = null;
    private org.aspectj.lang.reflect.q[] dZO = null;
    private org.aspectj.lang.reflect.q[] dZP = null;
    private org.aspectj.lang.reflect.p[] dZQ = null;
    private org.aspectj.lang.reflect.p[] dZR = null;
    private org.aspectj.lang.reflect.n[] dZS = null;
    private org.aspectj.lang.reflect.n[] dZT = null;

    private void f(List<org.aspectj.lang.reflect.p> list, boolean z) {
    }

    public cex(Class<T> cls) {
        this.clazz = cls;
    }

    @Override // org.aspectj.lang.reflect.c
    public String getName() {
        return this.clazz.getName();
    }

    @Override // org.aspectj.lang.reflect.c
    public Package getPackage() {
        return this.clazz.getPackage();
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.c<?>[] aVu() {
        return d(this.clazz.getInterfaces());
    }

    @Override // org.aspectj.lang.reflect.c
    public int getModifiers() {
        return this.clazz.getModifiers();
    }

    @Override // org.aspectj.lang.reflect.c
    public Class<T> aVv() {
        return this.clazz;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.c<? super T> aVw() {
        Class<? super T> superclass = this.clazz.getSuperclass();
        if (superclass == null) {
            return null;
        }
        return new AjTypeImpl(superclass);
    }

    @Override // org.aspectj.lang.reflect.c
    public Type aVx() {
        return this.clazz.getGenericSuperclass();
    }

    @Override // org.aspectj.lang.reflect.c
    public Method getEnclosingMethod() {
        return this.clazz.getEnclosingMethod();
    }

    @Override // org.aspectj.lang.reflect.c
    public Constructor getEnclosingConstructor() {
        return this.clazz.getEnclosingConstructor();
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.c<?> aVy() {
        Class<?> enclosingClass = this.clazz.getEnclosingClass();
        if (enclosingClass != null) {
            return new AjTypeImpl(enclosingClass);
        }
        return null;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.c<?> aVp() {
        Class<?> declaringClass = this.clazz.getDeclaringClass();
        if (declaringClass != null) {
            return new AjTypeImpl(declaringClass);
        }
        return null;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.w aVz() {
        if (!aVR()) {
            return null;
        }
        String value = ((cgb) this.clazz.getAnnotation(cgb.class)).value();
        if (value.equals("")) {
            if (aVw().aVR()) {
                return aVw().aVz();
            }
            return new PerClauseImpl(PerClauseKind.SINGLETON);
        }
        if (value.startsWith("perthis(")) {
            return new PointcutBasedPerClauseImpl(PerClauseKind.PERTHIS, value.substring("perthis(".length(), value.length() - 1));
        }
        if (value.startsWith("pertarget(")) {
            return new PointcutBasedPerClauseImpl(PerClauseKind.PERTARGET, value.substring("pertarget(".length(), value.length() - 1));
        }
        if (value.startsWith("percflow(")) {
            return new PointcutBasedPerClauseImpl(PerClauseKind.PERCFLOW, value.substring("percflow(".length(), value.length() - 1));
        }
        if (value.startsWith("percflowbelow(")) {
            return new PointcutBasedPerClauseImpl(PerClauseKind.PERCFLOWBELOW, value.substring("percflowbelow(".length(), value.length() - 1));
        }
        if (value.startsWith("pertypewithin")) {
            return new TypePatternBasedPerClauseImpl(PerClauseKind.PERTYPEWITHIN, value.substring("pertypewithin(".length(), value.length() - 1));
        }
        throw new IllegalStateException("Per-clause not recognized: " + value);
    }

    @Override // java.lang.reflect.AnnotatedElement
    public boolean isAnnotationPresent(Class<? extends Annotation> cls) {
        return this.clazz.isAnnotationPresent(cls);
    }

    @Override // java.lang.reflect.AnnotatedElement
    public <A extends Annotation> A getAnnotation(Class<A> cls) {
        return (A) this.clazz.getAnnotation(cls);
    }

    @Override // java.lang.reflect.AnnotatedElement
    public Annotation[] getAnnotations() {
        return this.clazz.getAnnotations();
    }

    @Override // java.lang.reflect.AnnotatedElement
    public Annotation[] getDeclaredAnnotations() {
        return this.clazz.getDeclaredAnnotations();
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.c<?>[] aVA() {
        return d(this.clazz.getClasses());
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.c<?>[] aVB() {
        return d(this.clazz.getDeclaredClasses());
    }

    @Override // org.aspectj.lang.reflect.c
    public Constructor a(org.aspectj.lang.reflect.c<?>... cVarArr) throws NoSuchMethodException {
        return this.clazz.getConstructor(c(cVarArr));
    }

    @Override // org.aspectj.lang.reflect.c
    public Constructor[] getConstructors() {
        return this.clazz.getConstructors();
    }

    @Override // org.aspectj.lang.reflect.c
    public Constructor b(org.aspectj.lang.reflect.c<?>... cVarArr) throws NoSuchMethodException {
        return this.clazz.getDeclaredConstructor(c(cVarArr));
    }

    @Override // org.aspectj.lang.reflect.c
    public Constructor[] getDeclaredConstructors() {
        return this.clazz.getDeclaredConstructors();
    }

    @Override // org.aspectj.lang.reflect.c
    public Field getDeclaredField(String str) throws NoSuchFieldException {
        Field declaredField = this.clazz.getDeclaredField(str);
        if (declaredField.getName().startsWith(dZJ)) {
            throw new NoSuchFieldException(str);
        }
        return declaredField;
    }

    @Override // org.aspectj.lang.reflect.c
    public Field[] getDeclaredFields() {
        Field[] declaredFields = this.clazz.getDeclaredFields();
        ArrayList arrayList = new ArrayList();
        for (Field field : declaredFields) {
            if (!field.getName().startsWith(dZJ) && !field.isAnnotationPresent(cgi.class) && !field.isAnnotationPresent(cge.class)) {
                arrayList.add(field);
            }
        }
        Field[] fieldArr = new Field[arrayList.size()];
        arrayList.toArray(fieldArr);
        return fieldArr;
    }

    @Override // org.aspectj.lang.reflect.c
    public Field getField(String str) throws NoSuchFieldException {
        Field field = this.clazz.getField(str);
        if (field.getName().startsWith(dZJ)) {
            throw new NoSuchFieldException(str);
        }
        return field;
    }

    @Override // org.aspectj.lang.reflect.c
    public Field[] getFields() {
        Field[] fields = this.clazz.getFields();
        ArrayList arrayList = new ArrayList();
        for (Field field : fields) {
            if (!field.getName().startsWith(dZJ) && !field.isAnnotationPresent(cgi.class) && !field.isAnnotationPresent(cge.class)) {
                arrayList.add(field);
            }
        }
        Field[] fieldArr = new Field[arrayList.size()];
        arrayList.toArray(fieldArr);
        return fieldArr;
    }

    @Override // org.aspectj.lang.reflect.c
    public Method a(String str, org.aspectj.lang.reflect.c<?>... cVarArr) throws NoSuchMethodException {
        Method declaredMethod = this.clazz.getDeclaredMethod(str, c(cVarArr));
        if (d(declaredMethod)) {
            return declaredMethod;
        }
        throw new NoSuchMethodException(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public Method b(String str, org.aspectj.lang.reflect.c<?>... cVarArr) throws NoSuchMethodException {
        Method method = this.clazz.getMethod(str, c(cVarArr));
        if (d(method)) {
            return method;
        }
        throw new NoSuchMethodException(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public Method[] getDeclaredMethods() {
        Method[] declaredMethods = this.clazz.getDeclaredMethods();
        ArrayList arrayList = new ArrayList();
        for (Method method : declaredMethods) {
            if (d(method)) {
                arrayList.add(method);
            }
        }
        Method[] methodArr = new Method[arrayList.size()];
        arrayList.toArray(methodArr);
        return methodArr;
    }

    @Override // org.aspectj.lang.reflect.c
    public Method[] getMethods() {
        Method[] methods = this.clazz.getMethods();
        ArrayList arrayList = new ArrayList();
        for (Method method : methods) {
            if (d(method)) {
                arrayList.add(method);
            }
        }
        Method[] methodArr = new Method[arrayList.size()];
        arrayList.toArray(methodArr);
        return methodArr;
    }

    private boolean d(Method method) {
        if (method.getName().startsWith(dZJ)) {
            return false;
        }
        if (method.getAnnotations().length == 0) {
            return true;
        }
        return (method.isAnnotationPresent(cgj.class) || method.isAnnotationPresent(cgc.class) || method.isAnnotationPresent(cfx.class) || method.isAnnotationPresent(cfy.class) || method.isAnnotationPresent(cfz.class) || method.isAnnotationPresent(cga.class)) ? false : true;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.x pc(String str) throws org.aspectj.lang.reflect.v {
        for (org.aspectj.lang.reflect.x xVar : aVC()) {
            if (xVar.getName().equals(str)) {
                return xVar;
            }
        }
        throw new org.aspectj.lang.reflect.v(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.x pd(String str) throws org.aspectj.lang.reflect.v {
        for (org.aspectj.lang.reflect.x xVar : aVD()) {
            if (xVar.getName().equals(str)) {
                return xVar;
            }
        }
        throw new org.aspectj.lang.reflect.v(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.x[] aVC() {
        if (this.dZK != null) {
            return this.dZK;
        }
        ArrayList arrayList = new ArrayList();
        for (Method method : this.clazz.getDeclaredMethods()) {
            org.aspectj.lang.reflect.x e = e(method);
            if (e != null) {
                arrayList.add(e);
            }
        }
        org.aspectj.lang.reflect.x[] xVarArr = new org.aspectj.lang.reflect.x[arrayList.size()];
        arrayList.toArray(xVarArr);
        this.dZK = xVarArr;
        return xVarArr;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.x[] aVD() {
        if (this.dZL != null) {
            return this.dZL;
        }
        ArrayList arrayList = new ArrayList();
        for (Method method : this.clazz.getMethods()) {
            org.aspectj.lang.reflect.x e = e(method);
            if (e != null) {
                arrayList.add(e);
            }
        }
        org.aspectj.lang.reflect.x[] xVarArr = new org.aspectj.lang.reflect.x[arrayList.size()];
        arrayList.toArray(xVarArr);
        this.dZL = xVarArr;
        return xVarArr;
    }

    private org.aspectj.lang.reflect.x e(Method method) {
        int indexOf;
        cgj cgjVar = (cgj) method.getAnnotation(cgj.class);
        if (cgjVar == null) {
            return null;
        }
        String name = method.getName();
        if (name.startsWith(dZJ) && (indexOf = (name = name.substring(name.indexOf(gg.nw) + 2, name.length())).indexOf("$")) != -1) {
            name = name.substring(0, indexOf);
        }
        return new PointcutImpl(name, cgjVar.value(), method, org.aspectj.lang.reflect.d.aQ(method.getDeclaringClass()), cgjVar.aWu());
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.a[] a(AdviceKind... adviceKindArr) {
        EnumSet enumSet;
        if (adviceKindArr.length == 0) {
            enumSet = EnumSet.allOf(AdviceKind.class);
        } else {
            EnumSet noneOf = EnumSet.noneOf(AdviceKind.class);
            noneOf.addAll(Arrays.asList(adviceKindArr));
            enumSet = noneOf;
        }
        return p(enumSet);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.a[] b(AdviceKind... adviceKindArr) {
        EnumSet enumSet;
        if (adviceKindArr.length == 0) {
            enumSet = EnumSet.allOf(AdviceKind.class);
        } else {
            EnumSet noneOf = EnumSet.noneOf(AdviceKind.class);
            noneOf.addAll(Arrays.asList(adviceKindArr));
            enumSet = noneOf;
        }
        return q(enumSet);
    }

    private org.aspectj.lang.reflect.a[] p(Set set) {
        if (this.dZM == null) {
            aVE();
        }
        ArrayList arrayList = new ArrayList();
        for (org.aspectj.lang.reflect.a aVar : this.dZM) {
            if (set.contains(aVar.aVs())) {
                arrayList.add(aVar);
            }
        }
        org.aspectj.lang.reflect.a[] aVarArr = new org.aspectj.lang.reflect.a[arrayList.size()];
        arrayList.toArray(aVarArr);
        return aVarArr;
    }

    private void aVE() {
        Method[] declaredMethods = this.clazz.getDeclaredMethods();
        ArrayList arrayList = new ArrayList();
        for (Method method : declaredMethods) {
            org.aspectj.lang.reflect.a f = f(method);
            if (f != null) {
                arrayList.add(f);
            }
        }
        this.dZM = new org.aspectj.lang.reflect.a[arrayList.size()];
        arrayList.toArray(this.dZM);
    }

    private org.aspectj.lang.reflect.a[] q(Set set) {
        if (this.dZN == null) {
            aVF();
        }
        ArrayList arrayList = new ArrayList();
        for (org.aspectj.lang.reflect.a aVar : this.dZN) {
            if (set.contains(aVar.aVs())) {
                arrayList.add(aVar);
            }
        }
        org.aspectj.lang.reflect.a[] aVarArr = new org.aspectj.lang.reflect.a[arrayList.size()];
        arrayList.toArray(aVarArr);
        return aVarArr;
    }

    private void aVF() {
        Method[] methods = this.clazz.getMethods();
        ArrayList arrayList = new ArrayList();
        for (Method method : methods) {
            org.aspectj.lang.reflect.a f = f(method);
            if (f != null) {
                arrayList.add(f);
            }
        }
        this.dZN = new org.aspectj.lang.reflect.a[arrayList.size()];
        arrayList.toArray(this.dZN);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.a pe(String str) throws org.aspectj.lang.reflect.u {
        if (str.equals("")) {
            throw new IllegalArgumentException("use getAdvice(AdviceType...) instead for un-named advice");
        }
        if (this.dZN == null) {
            aVF();
        }
        for (org.aspectj.lang.reflect.a aVar : this.dZN) {
            if (aVar.getName().equals(str)) {
                return aVar;
            }
        }
        throw new org.aspectj.lang.reflect.u(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.a pf(String str) throws org.aspectj.lang.reflect.u {
        if (str.equals("")) {
            throw new IllegalArgumentException("use getAdvice(AdviceType...) instead for un-named advice");
        }
        if (this.dZM == null) {
            aVE();
        }
        for (org.aspectj.lang.reflect.a aVar : this.dZM) {
            if (aVar.getName().equals(str)) {
                return aVar;
            }
        }
        throw new org.aspectj.lang.reflect.u(str);
    }

    private org.aspectj.lang.reflect.a f(Method method) {
        if (method.getAnnotations().length == 0) {
            return null;
        }
        cgc cgcVar = (cgc) method.getAnnotation(cgc.class);
        if (cgcVar != null) {
            return new AdviceImpl(method, cgcVar.value(), AdviceKind.BEFORE);
        }
        cfx cfxVar = (cfx) method.getAnnotation(cfx.class);
        if (cfxVar != null) {
            return new AdviceImpl(method, cfxVar.value(), AdviceKind.AFTER);
        }
        cfy cfyVar = (cfy) method.getAnnotation(cfy.class);
        if (cfyVar != null) {
            String aVi = cfyVar.aVi();
            if (aVi.equals("")) {
                aVi = cfyVar.value();
            }
            return new AdviceImpl(method, aVi, AdviceKind.AFTER_RETURNING, cfyVar.aWv());
        }
        cfz cfzVar = (cfz) method.getAnnotation(cfz.class);
        if (cfzVar != null) {
            String aVi2 = cfzVar.aVi();
            if (aVi2 == null) {
                aVi2 = cfzVar.value();
            }
            return new AdviceImpl(method, aVi2, AdviceKind.AFTER_THROWING, cfzVar.aWw());
        }
        cga cgaVar = (cga) method.getAnnotation(cga.class);
        if (cgaVar != null) {
            return new AdviceImpl(method, cgaVar.value(), AdviceKind.AROUND);
        }
        return null;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.q a(String str, org.aspectj.lang.reflect.c<?> cVar, org.aspectj.lang.reflect.c<?>... cVarArr) throws NoSuchMethodException {
        for (org.aspectj.lang.reflect.q qVar : aVG()) {
            try {
                if (qVar.getName().equals(str) && qVar.aWe().equals(cVar)) {
                    org.aspectj.lang.reflect.c<?>[] aVq = qVar.aVq();
                    if (aVq.length == cVarArr.length) {
                        for (int i = 0; i < aVq.length; i++) {
                            if (!aVq[i].equals(cVarArr[i])) {
                                break;
                            }
                        }
                        return qVar;
                    }
                    continue;
                }
            } catch (ClassNotFoundException unused) {
            }
        }
        throw new NoSuchMethodException(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.q[] aVG() {
        if (this.dZO == null) {
            List<org.aspectj.lang.reflect.q> arrayList = new ArrayList<>();
            for (Method method : this.clazz.getDeclaredMethods()) {
                if (method.getName().contains("ajc$interMethodDispatch1$") && method.isAnnotationPresent(ceu.class)) {
                    ceu ceuVar = (ceu) method.getAnnotation(ceu.class);
                    arrayList.add(new InterTypeMethodDeclarationImpl(this, ceuVar.aVo(), ceuVar.aVn(), ceuVar.name(), method));
                }
            }
            e(arrayList, false);
            this.dZO = new org.aspectj.lang.reflect.q[arrayList.size()];
            arrayList.toArray(this.dZO);
        }
        return this.dZO;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.q b(String str, org.aspectj.lang.reflect.c<?> cVar, org.aspectj.lang.reflect.c<?>... cVarArr) throws NoSuchMethodException {
        for (org.aspectj.lang.reflect.q qVar : aVH()) {
            try {
                if (qVar.getName().equals(str) && qVar.aWe().equals(cVar)) {
                    org.aspectj.lang.reflect.c<?>[] aVq = qVar.aVq();
                    if (aVq.length == cVarArr.length) {
                        for (int i = 0; i < aVq.length; i++) {
                            if (!aVq[i].equals(cVarArr[i])) {
                                break;
                            }
                        }
                        return qVar;
                    }
                    continue;
                }
            } catch (ClassNotFoundException unused) {
            }
        }
        throw new NoSuchMethodException(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.q[] aVH() {
        if (this.dZP == null) {
            List<org.aspectj.lang.reflect.q> arrayList = new ArrayList<>();
            for (Method method : this.clazz.getDeclaredMethods()) {
                if (method.getName().contains("ajc$interMethod$") && method.isAnnotationPresent(ceu.class)) {
                    ceu ceuVar = (ceu) method.getAnnotation(ceu.class);
                    if (Modifier.isPublic(ceuVar.aVn())) {
                        arrayList.add(new InterTypeMethodDeclarationImpl(this, ceuVar.aVo(), ceuVar.aVn(), ceuVar.name(), method));
                    }
                }
            }
            e(arrayList, true);
            this.dZP = new org.aspectj.lang.reflect.q[arrayList.size()];
            arrayList.toArray(this.dZP);
        }
        return this.dZP;
    }

    private void e(List<org.aspectj.lang.reflect.q> list, boolean z) {
        if (aVR()) {
            for (Field field : this.clazz.getDeclaredFields()) {
                if (field.getType().isInterface() && field.isAnnotationPresent(cgg.class) && ((cgg) field.getAnnotation(cgg.class)).aWy() != cgg.class) {
                    for (Method method : field.getType().getDeclaredMethods()) {
                        if (Modifier.isPublic(method.getModifiers()) || !z) {
                            list.add(new InterTypeMethodDeclarationImpl(this, org.aspectj.lang.reflect.d.aQ(field.getType()), method, 1));
                        }
                    }
                }
            }
        }
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.n a(org.aspectj.lang.reflect.c<?> cVar, org.aspectj.lang.reflect.c<?>... cVarArr) throws NoSuchMethodException {
        for (org.aspectj.lang.reflect.n nVar : aVI()) {
            try {
                if (nVar.aWe().equals(cVar)) {
                    org.aspectj.lang.reflect.c<?>[] aVq = nVar.aVq();
                    if (aVq.length == cVarArr.length) {
                        for (int i = 0; i < aVq.length; i++) {
                            if (!aVq[i].equals(cVarArr[i])) {
                                break;
                            }
                        }
                        return nVar;
                    }
                    continue;
                } else {
                    continue;
                }
            } catch (ClassNotFoundException unused) {
            }
        }
        throw new NoSuchMethodException();
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.n[] aVI() {
        if (this.dZT == null) {
            ArrayList arrayList = new ArrayList();
            for (Method method : this.clazz.getDeclaredMethods()) {
                if (method.getName().contains("ajc$postInterConstructor") && method.isAnnotationPresent(ceu.class)) {
                    ceu ceuVar = (ceu) method.getAnnotation(ceu.class);
                    arrayList.add(new InterTypeConstructorDeclarationImpl(this, ceuVar.aVo(), ceuVar.aVn(), method));
                }
            }
            this.dZT = new org.aspectj.lang.reflect.n[arrayList.size()];
            arrayList.toArray(this.dZT);
        }
        return this.dZT;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.n b(org.aspectj.lang.reflect.c<?> cVar, org.aspectj.lang.reflect.c<?>... cVarArr) throws NoSuchMethodException {
        for (org.aspectj.lang.reflect.n nVar : aVJ()) {
            try {
                if (nVar.aWe().equals(cVar)) {
                    org.aspectj.lang.reflect.c<?>[] aVq = nVar.aVq();
                    if (aVq.length == cVarArr.length) {
                        for (int i = 0; i < aVq.length; i++) {
                            if (!aVq[i].equals(cVarArr[i])) {
                                break;
                            }
                        }
                        return nVar;
                    }
                    continue;
                } else {
                    continue;
                }
            } catch (ClassNotFoundException unused) {
            }
        }
        throw new NoSuchMethodException();
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.n[] aVJ() {
        if (this.dZS == null) {
            ArrayList arrayList = new ArrayList();
            for (Method method : this.clazz.getMethods()) {
                if (method.getName().contains("ajc$postInterConstructor") && method.isAnnotationPresent(ceu.class)) {
                    ceu ceuVar = (ceu) method.getAnnotation(ceu.class);
                    if (Modifier.isPublic(ceuVar.aVn())) {
                        arrayList.add(new InterTypeConstructorDeclarationImpl(this, ceuVar.aVo(), ceuVar.aVn(), method));
                    }
                }
            }
            this.dZS = new org.aspectj.lang.reflect.n[arrayList.size()];
            arrayList.toArray(this.dZS);
        }
        return this.dZS;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.p a(String str, org.aspectj.lang.reflect.c<?> cVar) throws NoSuchFieldException {
        for (org.aspectj.lang.reflect.p pVar : aVK()) {
            if (pVar.getName().equals(str)) {
                try {
                    if (pVar.aWe().equals(cVar)) {
                        return pVar;
                    }
                } catch (ClassNotFoundException unused) {
                    continue;
                }
            }
        }
        throw new NoSuchFieldException(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.p[] aVK() {
        List<org.aspectj.lang.reflect.p> arrayList = new ArrayList<>();
        if (this.dZQ == null) {
            for (Method method : this.clazz.getDeclaredMethods()) {
                if (method.isAnnotationPresent(ceu.class) && method.getName().contains("ajc$interFieldInit")) {
                    ceu ceuVar = (ceu) method.getAnnotation(ceu.class);
                    try {
                        Method declaredMethod = this.clazz.getDeclaredMethod(method.getName().replace("FieldInit", "FieldGetDispatch"), method.getParameterTypes());
                        arrayList.add(new InterTypeFieldDeclarationImpl(this, ceuVar.aVo(), ceuVar.aVn(), ceuVar.name(), org.aspectj.lang.reflect.d.aQ(declaredMethod.getReturnType()), declaredMethod.getGenericReturnType()));
                    } catch (NoSuchMethodException unused) {
                        throw new IllegalStateException("Can't find field get dispatch method for " + method.getName());
                    }
                }
            }
            f(arrayList, false);
            this.dZQ = new org.aspectj.lang.reflect.p[arrayList.size()];
            arrayList.toArray(this.dZQ);
        }
        return this.dZQ;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.p b(String str, org.aspectj.lang.reflect.c<?> cVar) throws NoSuchFieldException {
        for (org.aspectj.lang.reflect.p pVar : aVL()) {
            if (pVar.getName().equals(str)) {
                try {
                    if (pVar.aWe().equals(cVar)) {
                        return pVar;
                    }
                } catch (ClassNotFoundException unused) {
                    continue;
                }
            }
        }
        throw new NoSuchFieldException(str);
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.p[] aVL() {
        List<org.aspectj.lang.reflect.p> arrayList = new ArrayList<>();
        if (this.dZR == null) {
            for (Method method : this.clazz.getMethods()) {
                if (method.isAnnotationPresent(ceu.class)) {
                    ceu ceuVar = (ceu) method.getAnnotation(ceu.class);
                    if (method.getName().contains("ajc$interFieldInit") && Modifier.isPublic(ceuVar.aVn())) {
                        try {
                            Method declaredMethod = method.getDeclaringClass().getDeclaredMethod(method.getName().replace("FieldInit", "FieldGetDispatch"), method.getParameterTypes());
                            arrayList.add(new InterTypeFieldDeclarationImpl(this, ceuVar.aVo(), ceuVar.aVn(), ceuVar.name(), org.aspectj.lang.reflect.d.aQ(declaredMethod.getReturnType()), declaredMethod.getGenericReturnType()));
                        } catch (NoSuchMethodException unused) {
                            throw new IllegalStateException("Can't find field get dispatch method for " + method.getName());
                        }
                    }
                }
            }
            f(arrayList, true);
            this.dZR = new org.aspectj.lang.reflect.p[arrayList.size()];
            arrayList.toArray(this.dZR);
        }
        return this.dZR;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.h[] aVM() {
        ArrayList arrayList = new ArrayList();
        for (Field field : this.clazz.getDeclaredFields()) {
            try {
                if (field.isAnnotationPresent(cgi.class)) {
                    cgi cgiVar = (cgi) field.getAnnotation(cgi.class);
                    if (Modifier.isPublic(field.getModifiers()) && Modifier.isStatic(field.getModifiers())) {
                        arrayList.add(new DeclareErrorOrWarningImpl(cgiVar.value(), (String) field.get(null), false, this));
                    }
                } else if (field.isAnnotationPresent(cge.class)) {
                    cge cgeVar = (cge) field.getAnnotation(cge.class);
                    if (Modifier.isPublic(field.getModifiers()) && Modifier.isStatic(field.getModifiers())) {
                        arrayList.add(new DeclareErrorOrWarningImpl(cgeVar.value(), (String) field.get(null), true, this));
                    }
                }
            } catch (IllegalAccessException | IllegalArgumentException unused) {
            }
        }
        for (Method method : this.clazz.getDeclaredMethods()) {
            if (method.isAnnotationPresent(ceq.class)) {
                ceq ceqVar = (ceq) method.getAnnotation(ceq.class);
                arrayList.add(new DeclareErrorOrWarningImpl(ceqVar.aVi(), ceqVar.message(), ceqVar.isError(), this));
            }
        }
        org.aspectj.lang.reflect.h[] hVarArr = new org.aspectj.lang.reflect.h[arrayList.size()];
        arrayList.toArray(hVarArr);
        return hVarArr;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.i[] aVN() {
        List<org.aspectj.lang.reflect.i> arrayList = new ArrayList<>();
        for (Method method : this.clazz.getDeclaredMethods()) {
            if (method.isAnnotationPresent(cer.class)) {
                cer cerVar = (cer) method.getAnnotation(cer.class);
                arrayList.add(new DeclareParentsImpl(cerVar.aVj(), cerVar.aVk(), cerVar.aVl(), this));
            }
        }
        cl(arrayList);
        if (aVw().aVR()) {
            arrayList.addAll(Arrays.asList(aVw().aVN()));
        }
        org.aspectj.lang.reflect.i[] iVarArr = new org.aspectj.lang.reflect.i[arrayList.size()];
        arrayList.toArray(iVarArr);
        return iVarArr;
    }

    private void cl(List<org.aspectj.lang.reflect.i> list) {
        for (Field field : this.clazz.getDeclaredFields()) {
            if (field.isAnnotationPresent(cgg.class) && field.getType().isInterface()) {
                list.add(new DeclareParentsImpl(((cgg) field.getAnnotation(cgg.class)).value(), field.getType().getName(), false, this));
            }
        }
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.k[] aVO() {
        ArrayList arrayList = new ArrayList();
        for (Method method : this.clazz.getDeclaredMethods()) {
            if (method.isAnnotationPresent(cet.class)) {
                cet cetVar = (cet) method.getAnnotation(cet.class);
                arrayList.add(new DeclareSoftImpl(this, cetVar.aVi(), cetVar.aVm()));
            }
        }
        if (aVw().aVR()) {
            arrayList.addAll(Arrays.asList(aVw().aVO()));
        }
        org.aspectj.lang.reflect.k[] kVarArr = new org.aspectj.lang.reflect.k[arrayList.size()];
        arrayList.toArray(kVarArr);
        return kVarArr;
    }

    @Override // org.aspectj.lang.reflect.c
    public DeclareAnnotation[] aVP() {
        Annotation annotation;
        ArrayList arrayList = new ArrayList();
        for (Method method : this.clazz.getDeclaredMethods()) {
            if (method.isAnnotationPresent(cep.class)) {
                cep cepVar = (cep) method.getAnnotation(cep.class);
                Annotation[] annotations = method.getAnnotations();
                int length = annotations.length;
                int i = 0;
                while (true) {
                    if (i >= length) {
                        annotation = null;
                        break;
                    }
                    Annotation annotation2 = annotations[i];
                    if (annotation2.annotationType() != cep.class) {
                        annotation = annotation2;
                        break;
                    }
                    i++;
                }
                arrayList.add(new DeclareAnnotationImpl(this, cepVar.aVh(), cepVar.pattern(), annotation, cepVar.aVg()));
            }
        }
        if (aVw().aVR()) {
            arrayList.addAll(Arrays.asList(aVw().aVP()));
        }
        DeclareAnnotation[] declareAnnotationArr = new DeclareAnnotation[arrayList.size()];
        arrayList.toArray(declareAnnotationArr);
        return declareAnnotationArr;
    }

    @Override // org.aspectj.lang.reflect.c
    public org.aspectj.lang.reflect.j[] aVQ() {
        ArrayList arrayList = new ArrayList();
        if (this.clazz.isAnnotationPresent(cgh.class)) {
            arrayList.add(new DeclarePrecedenceImpl(((cgh) this.clazz.getAnnotation(cgh.class)).value(), this));
        }
        for (Method method : this.clazz.getDeclaredMethods()) {
            if (method.isAnnotationPresent(ces.class)) {
                arrayList.add(new DeclarePrecedenceImpl(((ces) method.getAnnotation(ces.class)).value(), this));
            }
        }
        if (aVw().aVR()) {
            arrayList.addAll(Arrays.asList(aVw().aVQ()));
        }
        org.aspectj.lang.reflect.j[] jVarArr = new org.aspectj.lang.reflect.j[arrayList.size()];
        arrayList.toArray(jVarArr);
        return jVarArr;
    }

    @Override // org.aspectj.lang.reflect.c
    public T[] getEnumConstants() {
        return this.clazz.getEnumConstants();
    }

    @Override // org.aspectj.lang.reflect.c
    public TypeVariable<Class<T>>[] getTypeParameters() {
        return this.clazz.getTypeParameters();
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean isEnum() {
        return this.clazz.isEnum();
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean isInstance(Object obj) {
        return this.clazz.isInstance(obj);
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean isInterface() {
        return this.clazz.isInterface();
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean isLocalClass() {
        return this.clazz.isLocalClass() && !aVR();
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean isMemberClass() {
        return this.clazz.isMemberClass() && !aVR();
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean isArray() {
        return this.clazz.isArray();
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean isPrimitive() {
        return this.clazz.isPrimitive();
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean aVR() {
        return this.clazz.getAnnotation(cgb.class) != null;
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean aVS() {
        return this.clazz.isMemberClass() && aVR();
    }

    @Override // org.aspectj.lang.reflect.c
    public boolean aVT() {
        return aVR() && this.clazz.isAnnotationPresent(cev.class);
    }

    public boolean equals(Object obj) {
        if (obj instanceof AjTypeImpl) {
            return ((cex) obj).clazz.equals(this.clazz);
        }
        return false;
    }

    public int hashCode() {
        return this.clazz.hashCode();
    }

    private org.aspectj.lang.reflect.c<?>[] d(Class<?>[] clsArr) {
        org.aspectj.lang.reflect.c<?>[] cVarArr = new org.aspectj.lang.reflect.c[clsArr.length];
        for (int i = 0; i < cVarArr.length; i++) {
            cVarArr[i] = org.aspectj.lang.reflect.d.aQ(clsArr[i]);
        }
        return cVarArr;
    }

    private Class<?>[] c(org.aspectj.lang.reflect.c<?>[] cVarArr) {
        Class<?>[] clsArr = new Class[cVarArr.length];
        for (int i = 0; i < clsArr.length; i++) {
            clsArr[i] = cVarArr[i].aVv();
        }
        return clsArr;
    }

    public String toString() {
        return getName();
    }
}
