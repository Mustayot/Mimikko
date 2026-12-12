.class public interface abstract annotation Lio/requery/i;
.super Ljava/lang/Object;
.source "ForeignKey.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lio/requery/i;
        aFK = .enum Lio/requery/ReferentialAction;->CASCADE:Lio/requery/ReferentialAction;
        aFL = .enum Lio/requery/ReferentialAction;->CASCADE:Lio/requery/ReferentialAction;
        aFM = ""
        aFN = V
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
.method public abstract aFK()Lio/requery/ReferentialAction;
.end method

.method public abstract aFL()Lio/requery/ReferentialAction;
.end method

.method public abstract aFM()Ljava/lang/String;
.end method

.method public abstract aFN()Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end method
