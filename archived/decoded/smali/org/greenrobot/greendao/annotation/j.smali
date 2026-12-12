.class public interface abstract annotation Lorg/greenrobot/greendao/annotation/j;
.super Ljava/lang/Object;
.source "ToMany.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lorg/greenrobot/greendao/annotation/j;
        aXP = ""
        aXQ = {}
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract aXP()Ljava/lang/String;
.end method

.method public abstract aXQ()[Lorg/greenrobot/greendao/annotation/e;
.end method
