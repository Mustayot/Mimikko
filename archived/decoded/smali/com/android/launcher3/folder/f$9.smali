.class Lcom/android/launcher3/folder/f$9;
.super Ljava/lang/Object;
.source "PreviewBackground.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/f;->qL()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aaZ:Lcom/android/launcher3/folder/f;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/f;)V
    .locals 0

    .line 482
    iput-object p1, p0, Lcom/android/launcher3/folder/f$9;->aaZ:Lcom/android/launcher3/folder/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 485
    iget-object v0, p0, Lcom/android/launcher3/folder/f$9;->aaZ:Lcom/android/launcher3/folder/f;

    invoke-static {v0}, Lcom/android/launcher3/folder/f;->e(Lcom/android/launcher3/folder/f;)V

    return-void
.end method
