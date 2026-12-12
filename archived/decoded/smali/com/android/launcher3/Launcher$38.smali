.class Lcom/android/launcher3/Launcher$38;
.super Lcom/android/launcher3/ar;
.source "Launcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->jn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 0

    .line 1470
    iput-object p1, p0, Lcom/android/launcher3/Launcher$38;->AK:Lcom/android/launcher3/Launcher;

    invoke-direct {p0}, Lcom/android/launcher3/ar;-><init>()V

    return-void
.end method


# virtual methods
.method public l(Landroid/view/View;)V
    .locals 1

    .line 1473
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/launcher_settings/main"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/Launcher$38;->AK:Lcom/android/launcher3/Launcher;

    .line 1474
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method
