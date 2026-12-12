.class final Lcom/android/launcher3/graphics/LauncherIcons$1;
.super Lcom/android/launcher3/util/w;
.source "LauncherIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/launcher3/util/w<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$fallbackIcon:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 335
    iput-object p1, p0, Lcom/android/launcher3/graphics/LauncherIcons$1;->val$fallbackIcon:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Lcom/android/launcher3/util/w;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Landroid/graphics/Bitmap;
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/android/launcher3/graphics/LauncherIcons$1;->val$fallbackIcon:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 335
    invoke-virtual {p0}, Lcom/android/launcher3/graphics/LauncherIcons$1;->get()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
