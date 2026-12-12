.class Lcom/android/launcher3/Launcher$24;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->c(Lcom/android/launcher3/util/ah;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bj:Lcom/android/launcher3/util/ah;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/util/ah;)V
    .locals 0

    .line 3848
    iput-object p1, p0, Lcom/android/launcher3/Launcher$24;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$24;->Bj:Lcom/android/launcher3/util/ah;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 3851
    iget-object v0, p0, Lcom/android/launcher3/Launcher$24;->Bj:Lcom/android/launcher3/util/ah;

    if-eqz v0, :cond_0

    .line 3852
    iget-object v0, p0, Lcom/android/launcher3/Launcher$24;->Bj:Lcom/android/launcher3/util/ah;

    invoke-virtual {v0}, Lcom/android/launcher3/util/ah;->tg()V

    :cond_0
    return-void
.end method
