.class public Lcom/android/launcher3/t$b;
.super Ljava/lang/Object;
.source "IconCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public title:Ljava/lang/CharSequence;

.field public xB:Landroid/graphics/Bitmap;

.field public xC:Ljava/lang/CharSequence;

.field public xD:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 88
    iput-object v0, p0, Lcom/android/launcher3/t$b;->title:Ljava/lang/CharSequence;

    const-string v0, ""

    .line 89
    iput-object v0, p0, Lcom/android/launcher3/t$b;->xC:Ljava/lang/CharSequence;

    return-void
.end method
