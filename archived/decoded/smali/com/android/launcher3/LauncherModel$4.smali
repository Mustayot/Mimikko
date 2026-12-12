.class Lcom/android/launcher3/LauncherModel$4;
.super Ljava/lang/Object;
.source "LauncherModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/LauncherModel;->ad(I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CQ:Lcom/android/launcher3/LauncherModel;

.field final synthetic CY:Lcom/android/launcher3/LauncherModel$b;


# direct methods
.method constructor <init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/LauncherModel$b;)V
    .locals 0

    .line 562
    iput-object p1, p0, Lcom/android/launcher3/LauncherModel$4;->CQ:Lcom/android/launcher3/LauncherModel;

    iput-object p2, p0, Lcom/android/launcher3/LauncherModel$4;->CY:Lcom/android/launcher3/LauncherModel$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 564
    iget-object v0, p0, Lcom/android/launcher3/LauncherModel$4;->CY:Lcom/android/launcher3/LauncherModel$b;

    invoke-interface {v0}, Lcom/android/launcher3/LauncherModel$b;->jX()V

    return-void
.end method
