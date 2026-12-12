.class public Ldef/nr$a;
.super Ljava/lang/Object;
.source "ByteArrayLoader.java"

# interfaces
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/nr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "[B",
        "Ljava/nio/ByteBuffer;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/oh;)Ldef/od;
    .locals 1
    .param p1    # Ldef/oh;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/oh;",
            ")",
            "Ldef/od<",
            "[B",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    .line 103
    new-instance p1, Ldef/nr;

    new-instance v0, Ldef/nr$a$1;

    invoke-direct {v0, p0}, Ldef/nr$a$1;-><init>(Ldef/nr$a;)V

    invoke-direct {p1, v0}, Ldef/nr;-><init>(Ldef/nr$b;)V

    return-object p1
.end method

.method public yM()V
    .locals 0

    return-void
.end method
