.class public Ldef/om$b;
.super Ljava/lang/Object;
.source "UriLoader.java"

# interfaces
.implements Ldef/oe;
.implements Ldef/om$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/om;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "Landroid/net/Uri;",
        "Landroid/os/ParcelFileDescriptor;",
        ">;",
        "Ldef/om$c<",
        "Landroid/os/ParcelFileDescriptor;",
        ">;"
    }
.end annotation


# instance fields
.field private final ayc:Landroid/content/ContentResolver;


# direct methods
.method public constructor <init>(Landroid/content/ContentResolver;)V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-object p1, p0, Ldef/om$b;->ayc:Landroid/content/ContentResolver;

    return-void
.end method


# virtual methods
.method public a(Ldef/oh;)Ldef/od;
    .locals 0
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

    .line 117
    new-instance p1, Ldef/om;

    invoke-direct {p1, p0}, Ldef/om;-><init>(Ldef/om$c;)V

    return-object p1
.end method

.method public q(Landroid/net/Uri;)Ldef/lr;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            ")",
            "Ldef/lr<",
            "Landroid/os/ParcelFileDescriptor;",
            ">;"
        }
    .end annotation

    .line 111
    new-instance v0, Ldef/lw;

    iget-object v1, p0, Ldef/om$b;->ayc:Landroid/content/ContentResolver;

    invoke-direct {v0, v1, p1}, Ldef/lw;-><init>(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-object v0
.end method

.method public yM()V
    .locals 0

    return-void
.end method
