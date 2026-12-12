.class public Lcom/jungle/mediaplayer/base/e;
.super Ljava/lang/Object;
.source "MediaSize.java"


# instance fields
.field public mHeight:I

.field public mWidth:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lcom/jungle/mediaplayer/base/e;->mWidth:I

    .line 28
    iput p2, p0, Lcom/jungle/mediaplayer/base/e;->mHeight:I

    return-void
.end method
