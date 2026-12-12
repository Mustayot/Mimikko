.class Lcom/android/launcher3/LauncherModel$6;
.super Lcom/android/launcher3/util/w;
.source "LauncherModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/LauncherModel;->a(Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/launcher3/util/w<",
        "Lcom/android/launcher3/bb;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic CQ:Lcom/android/launcher3/LauncherModel;

.field final synthetic Dc:Lcom/android/launcher3/shortcuts/e;

.field final synthetic yt:Lcom/android/launcher3/bb;


# direct methods
.method constructor <init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/bb;Lcom/android/launcher3/shortcuts/e;)V
    .locals 0

    .line 730
    iput-object p1, p0, Lcom/android/launcher3/LauncherModel$6;->CQ:Lcom/android/launcher3/LauncherModel;

    iput-object p2, p0, Lcom/android/launcher3/LauncherModel$6;->yt:Lcom/android/launcher3/bb;

    iput-object p3, p0, Lcom/android/launcher3/LauncherModel$6;->Dc:Lcom/android/launcher3/shortcuts/e;

    invoke-direct {p0}, Lcom/android/launcher3/util/w;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 730
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherModel$6;->iL()Lcom/android/launcher3/bb;

    move-result-object v0

    return-object v0
.end method

.method public iL()Lcom/android/launcher3/bb;
    .locals 3

    .line 733
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$6;->yt:Lcom/android/launcher3/bb;

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel$6;->Dc:Lcom/android/launcher3/shortcuts/e;

    iget-object v2, p0, Lcom/android/launcher3/LauncherModel$6;->CQ:Lcom/android/launcher3/LauncherModel;

    iget-object v2, v2, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/bb;->b(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    .line 734
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$6;->yt:Lcom/android/launcher3/bb;

    iget-object v1, p0, Lcom/android/launcher3/LauncherModel$6;->Dc:Lcom/android/launcher3/shortcuts/e;

    iget-object v2, p0, Lcom/android/launcher3/LauncherModel$6;->CQ:Lcom/android/launcher3/LauncherModel;

    iget-object v2, v2, Lcom/android/launcher3/LauncherModel;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v2}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 735
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$6;->yt:Lcom/android/launcher3/bb;

    return-object v0
.end method
