package kotlin.internal;

import com.mimikko.servant.beans.ServantFileAction;
import com.umeng.socialize.sina.params.ShareRequestParam;
import def.ber;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import kotlin.DeprecationLevel;
import kotlin.ad;
import kotlin.annotation.AnnotationRetention;
import kotlin.annotation.AnnotationTarget;
import kotlin.s;

/* compiled from: Annotations.kt */
@Target({ElementType.TYPE, ElementType.METHOD, ElementType.CONSTRUCTOR})
@ad(aMJ = ber.VERSION_NAME)
@kotlin.annotation.c(aNb = AnnotationRetention.SOURCE)
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u001b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\b\u0081\u0002\u0018\u00002\u00020\u0001B0\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\nR\t\u0010\t\u001a\u00020\n¢\u0006\u0000R\t\u0010\u0005\u001a\u00020\u0006¢\u0006\u0000R\t\u0010\u0004\u001a\u00020\u0003¢\u0006\u0000R\t\u0010\u0002\u001a\u00020\u0003¢\u0006\u0000R\t\u0010\u0007\u001a\u00020\b¢\u0006\u0000¨\u0006\u000b"}, aMD = {"Lkotlin/internal/RequireKotlin;", "", ShareRequestParam.REQ_PARAM_VERSION, "", "message", ServantFileAction.HANDLER_LEVEL, "Lkotlin/DeprecationLevel;", "versionKind", "Lkotlin/internal/RequireKotlinVersionKind;", "errorCode", "", "kotlin-stdlib"}, k = 1)
@kotlin.annotation.d(aNc = {AnnotationTarget.CLASS, AnnotationTarget.FUNCTION, AnnotationTarget.PROPERTY, AnnotationTarget.CONSTRUCTOR, AnnotationTarget.TYPEALIAS})
@Retention(RetentionPolicy.SOURCE)
/* loaded from: classes.dex */
public @interface o {
    String aMJ();

    DeprecationLevel aMw() default DeprecationLevel.ERROR;

    RequireKotlinVersionKind aNX() default RequireKotlinVersionKind.LANGUAGE_VERSION;

    int aNY() default -1;

    String message() default "";
}
