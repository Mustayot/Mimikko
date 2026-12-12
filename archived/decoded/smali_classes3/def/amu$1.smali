.class Ldef/amu$1;
.super Ljava/lang/Object;
.source "FileDownloadLine.java"

# interfaces
.implements Ldef/amu$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/amu;->startForeground(ILandroid/app/Notification;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bvA:Landroid/app/Notification;

.field final synthetic bvB:Ldef/amu;

.field final synthetic bvz:I


# direct methods
.method constructor <init>(Ldef/amu;ILandroid/app/Notification;)V
    .locals 0

    .line 44
    iput-object p1, p0, Ldef/amu$1;->bvB:Ldef/amu;

    iput p2, p0, Ldef/amu$1;->bvz:I

    iput-object p3, p0, Ldef/amu$1;->bvA:Landroid/app/Notification;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Sv()V
    .locals 3

    .line 47
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    iget v1, p0, Ldef/amu$1;->bvz:I

    iget-object v2, p0, Ldef/amu$1;->bvA:Landroid/app/Notification;

    invoke-virtual {v0, v1, v2}, Ldef/anh;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
