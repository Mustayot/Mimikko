.class public Ldef/om$d;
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
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "Landroid/net/Uri;",
        "Ljava/io/InputStream;",
        ">;",
        "Ldef/om$c<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field private final ayc:Landroid/content/ContentResolver;


# direct methods
.method public constructor <init>(Landroid/content/ContentResolver;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Ldef/om$d;->ayc:Landroid/content/ContentResolver;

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
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 87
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
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 81
    new-instance v0, Ldef/mb;

    iget-object v1, p0, Ldef/om$d;->ayc:Landroid/content/ContentResolver;

    invoke-direct {v0, v1, p1}, Ldef/mb;-><init>(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    return-object v0
.end method

.method public yM()V
    .locals 0

    return-void
.end method
