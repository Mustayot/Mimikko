.class Lcom/android/launcher3/Launcher$33;
.super Lcom/android/launcher3/util/x;
.source "Launcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->b(Lcom/android/launcher3/util/r;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Br:Lcom/android/launcher3/util/r;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;ILcom/android/launcher3/util/r;)V
    .locals 0

    .line 4119
    iput-object p1, p0, Lcom/android/launcher3/Launcher$33;->AK:Lcom/android/launcher3/Launcher;

    iput-object p3, p0, Lcom/android/launcher3/Launcher$33;->Br:Lcom/android/launcher3/util/r;

    invoke-direct {p0, p2}, Lcom/android/launcher3/util/x;-><init>(I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4122
    iget-object v0, p0, Lcom/android/launcher3/Launcher$33;->AK:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$33;->Br:Lcom/android/launcher3/util/r;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->b(Lcom/android/launcher3/util/r;)V

    return-void
.end method
