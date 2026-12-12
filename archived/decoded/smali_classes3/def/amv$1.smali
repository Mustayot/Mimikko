.class Ldef/amv$1;
.super Ljava/lang/Object;
.source "FileDownloadLineAsync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/amv;->a(ILandroid/app/Notification;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bvA:Landroid/app/Notification;

.field final synthetic bvG:Ldef/amv;

.field final synthetic bvz:I


# direct methods
.method constructor <init>(Ldef/amv;ILandroid/app/Notification;)V
    .locals 0

    .line 35
    iput-object p1, p0, Ldef/amv$1;->bvG:Ldef/amv;

    iput p2, p0, Ldef/amv$1;->bvz:I

    iput-object p3, p0, Ldef/amv$1;->bvA:Landroid/app/Notification;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 38
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    iget v1, p0, Ldef/amv$1;->bvz:I

    iget-object v2, p0, Ldef/amv$1;->bvA:Landroid/app/Notification;

    invoke-virtual {v0, v1, v2}, Ldef/anh;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method
