.class Lcom/android/launcher3/Launcher$26;
.super Lcom/android/launcher3/util/x;
.source "Launcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->d(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bk:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;ILjava/util/ArrayList;)V
    .locals 0

    .line 3947
    iput-object p1, p0, Lcom/android/launcher3/Launcher$26;->AK:Lcom/android/launcher3/Launcher;

    iput-object p3, p0, Lcom/android/launcher3/Launcher$26;->Bk:Ljava/util/ArrayList;

    invoke-direct {p0, p2}, Lcom/android/launcher3/util/x;-><init>(I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3949
    iget-object v0, p0, Lcom/android/launcher3/Launcher$26;->AK:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$26;->Bk:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->d(Ljava/util/ArrayList;)V

    return-void
.end method
