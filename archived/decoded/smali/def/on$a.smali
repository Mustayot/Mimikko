.class public Ldef/on$a;
.super Ljava/lang/Object;
.source "UrlUriLoader.java"

# interfaces
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/on;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "Landroid/net/Uri;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/oh;)Ldef/od;
    .locals 3
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/oh;",
            ")",
            "Ldef/od<",
            "Landroid/net/Uri;",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 56
    new-instance v0, Ldef/on;

    const-class v1, Ldef/nw;

    const-class v2, Ljava/io/InputStream;

    invoke-virtual {p1, v1, v2}, Ldef/oh;->b(Ljava/lang/Class;Ljava/lang/Class;)Ldef/od;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/on;-><init>(Ldef/od;)V

    return-object v0
.end method

.method public yM()V
    .locals 0

    return-void
.end method
