.class public interface abstract annotation Lio/requery/Entity;
.super Ljava/lang/Object;
.source "Entity.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lio/requery/Entity;
        builder = V
        cacheable = true
        copyable = false
        extendable = true
        immutable = false
        model = ""
        name = ""
        propertyNameStyle = .enum Lio/requery/PropertyNameStyle;->BEAN:Lio/requery/PropertyNameStyle;
        propertyVisibility = .enum Lio/requery/PropertyVisibility;->PRIVATE:Lio/requery/PropertyVisibility;
        stateless = false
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
.method public abstract builder()Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end method

.method public abstract cacheable()Z
.end method

.method public abstract copyable()Z
.end method

.method public abstract extendable()Z
.end method

.method public abstract immutable()Z
.end method

.method public abstract model()Ljava/lang/String;
.end method

.method public abstract name()Ljava/lang/String;
.end method

.method public abstract propertyNameStyle()Lio/requery/PropertyNameStyle;
.end method

.method public abstract propertyVisibility()Lio/requery/PropertyVisibility;
.end method

.method public abstract stateless()Z
.end method
