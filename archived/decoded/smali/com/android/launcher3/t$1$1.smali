.class Lcom/android/launcher3/t$1$1;
.super Ljava/lang/Object;
.source "IconCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/t$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic xz:Lcom/android/launcher3/t$1;


# direct methods
.method constructor <init>(Lcom/android/launcher3/t$1;)V
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/android/launcher3/t$1$1;->xz:Lcom/android/launcher3/t$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 433
    iget-object v0, p0, Lcom/android/launcher3/t$1$1;->xz:Lcom/android/launcher3/t$1;

    iget-object v0, v0, Lcom/android/launcher3/t$1;->xx:Lcom/android/launcher3/t$e;

    iget-object v1, p0, Lcom/android/launcher3/t$1$1;->xz:Lcom/android/launcher3/t$1;

    iget-object v1, v1, Lcom/android/launcher3/t$1;->xw:Lcom/android/launcher3/ab;

    invoke-interface {v0, v1}, Lcom/android/launcher3/t$e;->a(Lcom/android/launcher3/ab;)V

    return-void
.end method
