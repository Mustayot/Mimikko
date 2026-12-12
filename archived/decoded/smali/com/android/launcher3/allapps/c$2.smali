.class Lcom/android/launcher3/allapps/c$2;
.super Ljava/lang/Object;
.source "AllAppsFastScrollHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Ov:Lcom/android/launcher3/allapps/c;


# direct methods
.method constructor <init>(Lcom/android/launcher3/allapps/c;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/android/launcher3/allapps/c$2;->Ov:Lcom/android/launcher3/allapps/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/allapps/c$2;->Ov:Lcom/android/launcher3/allapps/c;

    iget-object v1, p0, Lcom/android/launcher3/allapps/c$2;->Ov:Lcom/android/launcher3/allapps/c;

    iget-object v1, v1, Lcom/android/launcher3/allapps/c;->On:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/launcher3/allapps/c;->Om:Ljava/lang/String;

    .line 74
    iget-object v0, p0, Lcom/android/launcher3/allapps/c$2;->Ov:Lcom/android/launcher3/allapps/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/launcher3/allapps/c;->a(Lcom/android/launcher3/allapps/c;Z)Z

    .line 75
    iget-object v0, p0, Lcom/android/launcher3/allapps/c$2;->Ov:Lcom/android/launcher3/allapps/c;

    invoke-static {v0, v1}, Lcom/android/launcher3/allapps/c;->b(Lcom/android/launcher3/allapps/c;Z)Z

    .line 76
    iget-object v0, p0, Lcom/android/launcher3/allapps/c$2;->Ov:Lcom/android/launcher3/allapps/c;

    invoke-static {v0}, Lcom/android/launcher3/allapps/c;->b(Lcom/android/launcher3/allapps/c;)V

    return-void
.end method
