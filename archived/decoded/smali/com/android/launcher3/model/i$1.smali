.class Lcom/android/launcher3/model/i$1;
.super Lcom/android/launcher3/util/w;
.source "LoaderTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/i;->rD()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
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
.field final synthetic aeB:Lcom/android/launcher3/model/g;

.field final synthetic aeC:Lcom/android/launcher3/bb;

.field final synthetic aeD:Lcom/android/launcher3/model/i;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/i;Lcom/android/launcher3/model/g;Lcom/android/launcher3/bb;)V
    .locals 0

    .line 476
    iput-object p1, p0, Lcom/android/launcher3/model/i$1;->aeD:Lcom/android/launcher3/model/i;

    iput-object p2, p0, Lcom/android/launcher3/model/i$1;->aeB:Lcom/android/launcher3/model/g;

    iput-object p3, p0, Lcom/android/launcher3/model/i$1;->aeC:Lcom/android/launcher3/bb;

    invoke-direct {p0}, Lcom/android/launcher3/util/w;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Landroid/graphics/Bitmap;
    .locals 2

    .line 481
    iget-object v0, p0, Lcom/android/launcher3/model/i$1;->aeB:Lcom/android/launcher3/model/g;

    iget-object v1, p0, Lcom/android/launcher3/model/i$1;->aeC:Lcom/android/launcher3/bb;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/model/g;->j(Lcom/android/launcher3/bb;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 476
    invoke-virtual {p0}, Lcom/android/launcher3/model/i$1;->get()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
