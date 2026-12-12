.class public Lcom/mimikko/mimikkoui/launcher3/customization/model/e;
.super Lcom/android/launcher3/model/g;
.source "MimikkoLoaderCursor.java"


# instance fields
.field private final cqV:I


# direct methods
.method public constructor <init>(Landroid/database/Cursor;Lcom/android/launcher3/ad;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/model/g;-><init>(Landroid/database/Cursor;Lcom/android/launcher3/ad;)V

    const-string p1, "curversion"

    .line 23
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->cqV:I

    return-void
.end method


# virtual methods
.method public rq()Lcom/android/launcher3/bb;
    .locals 3

    .line 29
    new-instance v0, Lcom/android/launcher3/bb;

    invoke-direct {v0}, Lcom/android/launcher3/bb;-><init>()V

    .line 31
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->yl:Landroid/os/UserHandle;

    iput-object v1, v0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 32
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->ze:I

    iput v1, v0, Lcom/android/launcher3/bb;->ze:I

    .line 33
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 34
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->j(Lcom/android/launcher3/bb;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 36
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->cqV:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->getInt(I)I

    move-result v1

    if-lez v1, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->rp()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 40
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 41
    iput-object v1, v0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 42
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->pk:Lcom/android/launcher3/t;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    .line 48
    :cond_0
    iget-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    .line 49
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/e;->pk:Lcom/android/launcher3/t;

    iget-object v2, v0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    :cond_1
    return-object v0
.end method
