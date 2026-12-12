.class public interface abstract annotation Ldef/cjn;
.super Ljava/lang/Object;
.source "Flow.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Ldef/cjn;
        bab = "The method argument (if parameter was annotated) or this container (if instance method was annotated)"
        bac = false
        bad = "This container (if the parameter was annotated) or the return value (if instance method was annotated)"
        bae = false
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Documented;
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->PARAMETER:Ljava/lang/annotation/ElementType;,
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# static fields
.field public static final eeC:Ljava/lang/String; = "The method argument (if parameter was annotated) or this container (if instance method was annotated)"
    .annotation build Ldef/cjz;
    .end annotation
.end field

.field public static final eeD:Ljava/lang/String; = "this"
    .annotation build Ldef/cjz;
    .end annotation
.end field

.field public static final eeE:Ljava/lang/String; = "This container (if the parameter was annotated) or the return value (if instance method was annotated)"
    .annotation build Ldef/cjz;
    .end annotation
.end field

.field public static final eeF:Ljava/lang/String; = "The return value of this method"
    .annotation build Ldef/cjz;
    .end annotation
.end field

.field public static final eeG:Ljava/lang/String; = "this"
    .annotation build Ldef/cjz;
    .end annotation
.end field


# virtual methods
.method public abstract bab()Ljava/lang/String;
.end method

.method public abstract bac()Z
.end method

.method public abstract bad()Ljava/lang/String;
.end method

.method public abstract bae()Z
.end method
