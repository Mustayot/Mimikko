.class final Lcom/android/launcher3/dynamicui/c$1;
.super Ljava/lang/Object;
.source "ExtractionUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dynamicui/c;->av(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/android/launcher3/dynamicui/c$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/c$1;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/dynamicui/c;->ay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 59
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/c$1;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/dynamicui/c;->aw(Landroid/content/Context;)V

    :cond_0
    return-void
.end method
