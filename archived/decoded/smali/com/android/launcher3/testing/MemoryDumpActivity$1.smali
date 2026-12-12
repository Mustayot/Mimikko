.class Lcom/android/launcher3/testing/MemoryDumpActivity$1;
.super Ljava/lang/Object;
.source "MemoryDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/testing/MemoryDumpActivity;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ajz:Lcom/android/launcher3/testing/MemoryDumpActivity;


# direct methods
.method constructor <init>(Lcom/android/launcher3/testing/MemoryDumpActivity;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/android/launcher3/testing/MemoryDumpActivity$1;->ajz:Lcom/android/launcher3/testing/MemoryDumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/android/launcher3/testing/MemoryDumpActivity$1;->ajz:Lcom/android/launcher3/testing/MemoryDumpActivity;

    invoke-virtual {v0}, Lcom/android/launcher3/testing/MemoryDumpActivity;->finish()V

    return-void
.end method
