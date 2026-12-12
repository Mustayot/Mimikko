.class public Ldef/op$a;
.super Ljava/lang/Object;
.source "HttpGlideUrlLoader.java"

# interfaces
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/op;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "Ldef/nw;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field private final aEm:Ldef/oc;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/oc<",
            "Ldef/nw;",
            "Ldef/nw;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ldef/oc;

    const-wide/16 v1, 0x1f4

    invoke-direct {v0, v1, v2}, Ldef/oc;-><init>(J)V

    iput-object v0, p0, Ldef/op$a;->aEm:Ldef/oc;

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
            "Ldef/nw;",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 72
    new-instance p1, Ldef/op;

    iget-object v0, p0, Ldef/op$a;->aEm:Ldef/oc;

    invoke-direct {p1, v0}, Ldef/op;-><init>(Ldef/oc;)V

    return-object p1
.end method

.method public yM()V
    .locals 0

    return-void
.end method
