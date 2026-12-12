.class Ldef/bds$a;
.super Ljava/lang/Object;
.source "BitmapLoadTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bds;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field final cJk:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

.field final fC:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Ldef/bds$a;->fC:Landroid/graphics/Bitmap;

    .line 45
    iput-object p2, p0, Ldef/bds$a;->cJk:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    return-void
.end method
