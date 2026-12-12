.class public interface abstract annotation Lio/requery/aj;
.super Ljava/lang/Object;
.source "Table.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lio/requery/aj;
        aFW = {}
        aFX = {}
        name = ""
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Documented;
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract aFW()[Ljava/lang/String;
.end method

.method public abstract aFX()[Ljava/lang/String;
.end method

.method public abstract name()Ljava/lang/String;
.end method
