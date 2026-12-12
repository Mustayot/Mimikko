.class Lcom/android/launcher3/Launcher$31;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/k;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bp:Lcom/android/launcher3/util/k;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/util/k;)V
    .locals 0

    .line 4087
    iput-object p1, p0, Lcom/android/launcher3/Launcher$31;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$31;->Bp:Lcom/android/launcher3/util/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4089
    iget-object v0, p0, Lcom/android/launcher3/Launcher$31;->AK:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$31;->Bp:Lcom/android/launcher3/util/k;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/util/k;)V

    return-void
.end method
