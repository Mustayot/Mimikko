.class public interface abstract annotation Ldef/lb;
.super Ljava/lang/Object;
.source "GlideOption.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Ldef/lb;
        wn = 0x0
        wo = ""
        wp = false
        wq = false
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# static fields
.field public static final avN:I = 0x0

.field public static final avO:I = 0x1

.field public static final avP:I = 0x2


# virtual methods
.method public abstract wn()I
.end method

.method public abstract wo()Ljava/lang/String;
.end method

.method public abstract wp()Z
.end method

.method public abstract wq()Z
.end method
