.class public Ldef/oi$d;
.super Ljava/lang/Object;
.source "ResourceLoader.java"

# interfaces
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/oi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "Ljava/lang/Integer;",
        "Landroid/net/Uri;",
        ">;"
    }
.end annotation


# instance fields
.field private final aEf:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;)V
    .locals 0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iput-object p1, p0, Ldef/oi$d;->aEf:Landroid/content/res/Resources;

    return-void
.end method


# virtual methods
.method public a(Ldef/oh;)Ldef/od;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/oh;",
            ")",
            "Ldef/od<",
            "Ljava/lang/Integer;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 146
    new-instance p1, Ldef/oi;

    iget-object v0, p0, Ldef/oi$d;->aEf:Landroid/content/res/Resources;

    invoke-static {}, Ldef/ol;->za()Ldef/ol;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ldef/oi;-><init>(Landroid/content/res/Resources;Ldef/od;)V

    return-object p1
.end method

.method public yM()V
    .locals 0

    return-void
.end method
