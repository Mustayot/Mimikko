.class public Ldef/oi$b;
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
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "Ljava/lang/Integer;",
        "Landroid/os/ParcelFileDescriptor;",
        ">;"
    }
.end annotation


# instance fields
.field private final aEf:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>(Landroid/content/res/Resources;)V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput-object p1, p0, Ldef/oi$b;->aEf:Landroid/content/res/Resources;

    return-void
.end method


# virtual methods
.method public a(Ldef/oh;)Ldef/od;
    .locals 4
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/oh;",
            ")",
            "Ldef/od<",
            "Ljava/lang/Integer;",
            "Landroid/os/ParcelFileDescriptor;",
            ">;"
        }
    .end annotation

    .line 98
    new-instance v0, Ldef/oi;

    iget-object v1, p0, Ldef/oi$b;->aEf:Landroid/content/res/Resources;

    const-class v2, Landroid/net/Uri;

    const-class v3, Landroid/os/ParcelFileDescriptor;

    .line 99
    invoke-virtual {p1, v2, v3}, Ldef/oh;->b(Ljava/lang/Class;Ljava/lang/Class;)Ldef/od;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ldef/oi;-><init>(Landroid/content/res/Resources;Ldef/od;)V

    return-object v0
.end method

.method public yM()V
    .locals 0

    return-void
.end method
