.class public interface abstract annotation Ldef/cep;
.super Ljava/lang/Object;
.source "ajcDeclareAnnotation.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract aVg()Ljava/lang/String;
.end method

.method public abstract aVh()Ljava/lang/String;
.end method

.method public abstract pattern()Ljava/lang/String;
.end method
