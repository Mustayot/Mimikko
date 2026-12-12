.class public Ldef/nq$b;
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
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/nq$a<",
        "Landroid/os/ParcelFileDescriptor;",
        ">;",
        "Ldef/oe<",
        "Landroid/net/Uri;",
        "Landroid/os/ParcelFileDescriptor;",
        ">;"
    }
.end annotation


# instance fields
.field private final hW:Landroid/content/res/AssetManager;


# direct methods
.method public constructor <init>(Landroid/content/res/AssetManager;)V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Ldef/nq$b;->hW:Landroid/content/res/AssetManager;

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
            "Landroid/os/ParcelFileDescriptor;",
            ">;"
        }
    .end annotation

    .line 103
    new-instance p1, Ldef/nq;

    iget-object v0, p0, Ldef/nq$b;->hW:Landroid/content/res/AssetManager;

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
            "Landroid/os/ParcelFileDescriptor;",
            ">;"
        }
    .end annotation

    .line 114
    new-instance v0, Ldef/lv;

    invoke-direct {v0, p1, p2}, Ldef/lv;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;)V

    return-object v0
.end method

.method public yM()V
    .locals 0

    return-void
.end method
