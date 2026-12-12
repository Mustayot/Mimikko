package kotlin;

import com.mimikko.servant.beans.ServantFileAction;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import kotlin.annotation.AnnotationRetention;
import kotlin.annotation.AnnotationTarget;

/* compiled from: Experimental.kt */
@Target({ElementType.ANNOTATION_TYPE})
@ad(aMJ = "1.3")
@kotlin.annotation.c(aNb = AnnotationRetention.BINARY)
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u001b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0087\u0002\u0018\u00002\u00020\u0001:\u0002\u0007\bB\u001a\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005R\u000f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0000R\t\u0010\u0002\u001a\u00020\u0003¢\u0006\u0000¨\u0006\t"}, aMD = {"Lkotlin/Experimental;", "", ServantFileAction.HANDLER_LEVEL, "Lkotlin/Experimental$Level;", "changesMayBreak", "", "Lkotlin/Experimental$Impact;", "Impact", "Level", "kotlin-stdlib-experimental"}, aMG = 2, k = 1)
@kotlin.annotation.d(aNc = {AnnotationTarget.ANNOTATION_CLASS})
@Retention(RetentionPolicy.CLASS)
/* loaded from: classes.dex */
public @interface Experimental {

    /* compiled from: Experimental.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0005\b\u0086\u0001\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002j\u0002\b\u0003j\u0002\b\u0004j\u0002\b\u0005¨\u0006\u0006"}, aMD = {"Lkotlin/Experimental$Impact;", "", "(Ljava/lang/String;I)V", "COMPILATION", "LINKAGE", "RUNTIME", "kotlin-stdlib-experimental"}, aMG = 2, k = 1)
    public enum Impact {
        COMPILATION,
        LINKAGE,
        RUNTIME
    }

    /* compiled from: Experimental.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0004\b\u0086\u0001\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002j\u0002\b\u0003j\u0002\b\u0004¨\u0006\u0005"}, aMD = {"Lkotlin/Experimental$Level;", "", "(Ljava/lang/String;I)V", "WARNING", "ERROR", "kotlin-stdlib-experimental"}, aMG = 2, k = 1)
    public enum Level {
        WARNING,
        ERROR
    }

    Level aMx() default Level.ERROR;

    Impact[] aMy() default {Impact.COMPILATION, Impact.LINKAGE, Impact.RUNTIME};
}
