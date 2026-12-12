.class public interface abstract annotation Lio/requery/b;
.super Ljava/lang/Object;
.source "Column.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lio/requery/b;
        aFD = true
        aFE = false
        aFF = false
        aFG = ""
        aFH = ""
        aFI = {}
        length = 0x0
        name = ""
        value = ""
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Documented;
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;,
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract aFD()Z
.end method

.method public abstract aFE()Z
.end method

.method public abstract aFF()Z
.end method

.method public abstract aFG()Ljava/lang/String;
.end method

.method public abstract aFH()Ljava/lang/String;
.end method

.method public abstract aFI()[Lio/requery/i;
.end method

.method public abstract length()I
.end method

.method public abstract name()Ljava/lang/String;
.end method

.method public abstract value()Ljava/lang/String;
.end method
