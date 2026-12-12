.class public final Ldef/oa$a;
.super Ljava/lang/Object;
.source "MediaStoreFileLoader.java"

# interfaces
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/oa;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "Landroid/net/Uri;",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    iput-object p1, p0, Ldef/oa$a;->context:Landroid/content/Context;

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
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 115
    new-instance p1, Ldef/oa;

    iget-object v0, p0, Ldef/oa$a;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Ldef/oa;-><init>(Landroid/content/Context;)V

    return-object p1
.end method

.method public yM()V
    .locals 0

    return-void
.end method
