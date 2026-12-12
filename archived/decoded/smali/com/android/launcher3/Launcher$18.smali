.class Lcom/android/launcher3/Launcher$18;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic Ba:Ljava/util/ArrayList;

.field final synthetic Bb:Ljava/util/ArrayList;

.field final synthetic Bc:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 0

    .line 3510
    iput-object p1, p0, Lcom/android/launcher3/Launcher$18;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$18;->Ba:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/android/launcher3/Launcher$18;->Bb:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/android/launcher3/Launcher$18;->Bc:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3512
    iget-object v0, p0, Lcom/android/launcher3/Launcher$18;->AK:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/Launcher$18;->Ba:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/launcher3/Launcher$18;->Bb:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/launcher3/Launcher$18;->Bc:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/Launcher;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    return-void
.end method
