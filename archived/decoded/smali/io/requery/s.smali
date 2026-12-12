.class public interface abstract annotation Lio/requery/s;
.super Ljava/lang/Object;
.source "OneToMany.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lio/requery/s;
        aFP = ""
        aFQ = {
            .enum Lio/requery/CascadeAction;->SAVE:Lio/requery/CascadeAction;
        }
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
.method public abstract aFP()Ljava/lang/String;
.end method

.method public abstract aFQ()[Lio/requery/CascadeAction;
.end method
