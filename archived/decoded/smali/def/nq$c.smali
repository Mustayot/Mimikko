.class public Ldef/nq$c;
.super Ljava/lang/Object;
.source "AssetUriLoader.java"

# interfaces
.implements Ldef/nq$a;
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/nq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/nq$a<",
        "Ljava/io/InputStream;",
        ">;",
        "Ldef/oe<",
        "Landroid/net/Uri;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field private final hW:Landroid/content/res/AssetManager;


# direct methods
.method public constructor <init>(Landroid/content/res/AssetManager;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Ldef/nq$c;->hW:Landroid/content/res/AssetManager;

    return-void
.end method


# virtual methods
.method public a(Ldef/oh;)Ldef/od;
    .locals 1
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

    .line 73
    new-instance p1, Ldef/nq;

    iget-object v0, p0, Ldef/nq$c;->hW:Landroid/content/res/AssetManager;

    invoke-direct {p1, v0, p0}, Ldef/nq;-><init>(Landroid/content/res/AssetManager;Ldef/nq$a;)V

    return-object p1
.end method

.method public d(Landroid/content/res/AssetManager;Ljava/lang/String;)Ldef/lr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/AssetManager;",
            "Ljava/lang/String;",
            ")",
            "Ldef/lr<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Ldef/ma;

    invoke-direct {v0, p1, p2}, Ldef/ma;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;)V

    return-object v0
.end method

.method public yM()V
    .locals 0

    return-void
.end method
