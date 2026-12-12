.class Lcom/android/launcher3/Launcher$28;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/az;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Bl:Lcom/android/launcher3/az;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/az;)V
    .locals 0

    .line 4013
    iput-object p1, p0, Lcom/android/launcher3/Launcher$28;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$28;->Bl:Lcom/android/launcher3/az;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4015
    iget-object v0, p0, Lcom/android/launcher3/Launcher$28;->AK:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$28;->Bl:Lcom/android/launcher3/az;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/az;)V

    return-void
.end method
