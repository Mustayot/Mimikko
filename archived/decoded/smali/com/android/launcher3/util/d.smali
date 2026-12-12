.class public Lcom/android/launcher3/util/d;
.super Ljava/lang/Object;
.source "ContentWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/util/d$a;
    }
.end annotation


# instance fields
.field private alQ:Lcom/android/launcher3/util/d$a;

.field private final mContext:Landroid/content/Context;

.field private mIcon:Landroid/graphics/Bitmap;

.field private final rb:Landroid/content/ContentValues;

.field private xA:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(Landroid/content/ContentValues;Landroid/content/Context;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/android/launcher3/util/d;->rb:Landroid/content/ContentValues;

    .line 54
    iput-object p2, p0, Lcom/android/launcher3/util/d;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 49
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/util/d;-><init>(Landroid/content/ContentValues;Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/util/d$a;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/android/launcher3/util/d;-><init>(Landroid/content/Context;)V

    .line 45
    iput-object p2, p0, Lcom/android/launcher3/util/d;->alQ:Lcom/android/launcher3/util/d$a;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/content/Intent;)Lcom/android/launcher3/util/d;
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/util/d;->rb:Landroid/content/ContentValues;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/android/launcher3/util/d;->rb:Landroid/content/ContentValues;

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/android/launcher3/util/d;->rb:Landroid/content/ContentValues;

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    return-object p0
.end method

.method public aO(Landroid/content/Context;)Landroid/content/ContentValues;
    .locals 2

    .line 97
    invoke-static {}, Lcom/android/launcher3/util/v;->tb()V

    .line 98
    iget-object v0, p0, Lcom/android/launcher3/util/d;->mIcon:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/util/d;->mIcon:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/android/launcher3/util/d;->xA:Landroid/os/UserHandle;

    .line 99
    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/t;->a(Landroid/graphics/Bitmap;Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 100
    iget-object p1, p0, Lcom/android/launcher3/util/d;->rb:Landroid/content/ContentValues;

    const-string v0, "icon"

    iget-object v1, p0, Lcom/android/launcher3/util/d;->mIcon:Landroid/graphics/Bitmap;

    invoke-static {v1}, Lcom/android/launcher3/bf;->i(Landroid/graphics/Bitmap;)[B

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    const/4 p1, 0x0

    .line 101
    iput-object p1, p0, Lcom/android/launcher3/util/d;->mIcon:Landroid/graphics/Bitmap;

    .line 103
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/util/d;->rb:Landroid/content/ContentValues;

    return-object p1
.end method

.method public b(Landroid/graphics/Bitmap;Landroid/os/UserHandle;)Lcom/android/launcher3/util/d;
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/android/launcher3/util/d;->mIcon:Landroid/graphics/Bitmap;

    .line 84
    iput-object p2, p0, Lcom/android/launcher3/util/d;->xA:Landroid/os/UserHandle;

    return-object p0
.end method

.method public b(Ljava/lang/String;Ljava/lang/CharSequence;)Lcom/android/launcher3/util/d;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/util/d;->rb:Landroid/content/ContentValues;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public commit()I
    .locals 5

    .line 107
    iget-object v0, p0, Lcom/android/launcher3/util/d;->alQ:Lcom/android/launcher3/util/d$a;

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/android/launcher3/util/d;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/util/d;->alQ:Lcom/android/launcher3/util/d$a;

    iget-object v1, v1, Lcom/android/launcher3/util/d$a;->mUri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/launcher3/util/d;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v2}, Lcom/android/launcher3/util/d;->aO(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object v2

    iget-object v3, p0, Lcom/android/launcher3/util/d;->alQ:Lcom/android/launcher3/util/d$a;

    iget-object v3, v3, Lcom/android/launcher3/util/d$a;->alR:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/launcher3/util/d;->alQ:Lcom/android/launcher3/util/d$a;

    iget-object v4, v4, Lcom/android/launcher3/util/d$a;->mSelectionArgs:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public i(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/android/launcher3/util/d;
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/android/launcher3/util/d;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;

    move-result-object p1

    return-object p1
.end method

.method public y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/android/launcher3/util/d;->rb:Landroid/content/ContentValues;

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method
