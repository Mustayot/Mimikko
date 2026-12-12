.class final Ldef/ih$a$5;
.super Ljava/lang/Object;
.source "BooleanPredicate.java"

# interfaces
.implements Ldef/ih;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ih$a;->d(Ldef/ih;)Ldef/ih;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic are:Ldef/ih;


# direct methods
.method constructor <init>(Ldef/ih;)V
    .locals 0

    .line 98
    iput-object p1, p0, Ldef/ih$a$5;->are:Ldef/ih;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bb(Z)Z
    .locals 1

    .line 101
    iget-object v0, p0, Ldef/ih$a$5;->are:Ldef/ih;

    invoke-interface {v0, p1}, Ldef/ih;->bb(Z)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
