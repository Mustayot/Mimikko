.class final Ldef/ih$a$3;
.super Ljava/lang/Object;
.source "BooleanPredicate.java"

# interfaces
.implements Ldef/ih;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ih$a;->b(Ldef/ih;Ldef/ih;)Ldef/ih;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic are:Ldef/ih;

.field final synthetic arf:Ldef/ih;


# direct methods
.method constructor <init>(Ldef/ih;Ldef/ih;)V
    .locals 0

    .line 65
    iput-object p1, p0, Ldef/ih$a$3;->are:Ldef/ih;

    iput-object p2, p0, Ldef/ih$a$3;->arf:Ldef/ih;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bb(Z)Z
    .locals 1

    .line 68
    iget-object v0, p0, Ldef/ih$a$3;->are:Ldef/ih;

    invoke-interface {v0, p1}, Ldef/ih;->bb(Z)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/ih$a$3;->arf:Ldef/ih;

    invoke-interface {v0, p1}, Ldef/ih;->bb(Z)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
