.class final Ldef/ih$a$4;
.super Ljava/lang/Object;
.source "BooleanPredicate.java"

# interfaces
.implements Ldef/ih;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ih$a;->c(Ldef/ih;Ldef/ih;)Ldef/ih;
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

    .line 82
    iput-object p1, p0, Ldef/ih$a$4;->are:Ldef/ih;

    iput-object p2, p0, Ldef/ih$a$4;->arf:Ldef/ih;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bb(Z)Z
    .locals 2

    .line 85
    iget-object v0, p0, Ldef/ih$a$4;->are:Ldef/ih;

    invoke-interface {v0, p1}, Ldef/ih;->bb(Z)Z

    move-result v0

    iget-object v1, p0, Ldef/ih$a$4;->arf:Ldef/ih;

    invoke-interface {v1, p1}, Ldef/ih;->bb(Z)Z

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method
