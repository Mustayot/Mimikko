.class Lcom/android/launcher3/LauncherModel$8;
.super Lcom/android/launcher3/model/b;
.source "LauncherModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/LauncherModel;->c(Lcom/android/launcher3/util/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CQ:Lcom/android/launcher3/LauncherModel;

.field final synthetic De:Lcom/android/launcher3/util/u;


# direct methods
.method constructor <init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/util/u;)V
    .locals 0

    .line 756
    iput-object p1, p0, Lcom/android/launcher3/LauncherModel$8;->CQ:Lcom/android/launcher3/LauncherModel;

    iput-object p2, p0, Lcom/android/launcher3/LauncherModel$8;->De:Lcom/android/launcher3/util/u;

    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 1

    .line 759
    iget-object p3, p2, Lcom/android/launcher3/model/c;->adb:Lcom/android/launcher3/model/q;

    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$8;->De:Lcom/android/launcher3/util/u;

    invoke-virtual {p3, p1, v0}, Lcom/android/launcher3/model/q;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/util/u;)V

    .line 760
    invoke-virtual {p0, p2}, Lcom/android/launcher3/LauncherModel$8;->b(Lcom/android/launcher3/model/c;)V

    return-void
.end method
