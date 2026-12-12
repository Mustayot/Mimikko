.class Lcom/googlecode/mp4parser/authoring/tracks/p$a;
.super Ljava/lang/Object;
.source "MP3TrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/mp4parser/authoring/tracks/p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field aMz:I

.field aNV:I

.field bbY:I

.field bbZ:I

.field bca:I

.field bcb:I

.field bfH:I

.field bfI:I

.field bfJ:I

.field final synthetic bfK:Lcom/googlecode/mp4parser/authoring/tracks/p;

.field padding:I


# direct methods
.method constructor <init>(Lcom/googlecode/mp4parser/authoring/tracks/p;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bfK:Lcom/googlecode/mp4parser/authoring/tracks/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method KC()I
    .locals 2

    .line 166
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bfI:I

    mul-int/lit16 v0, v0, 0x90

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->bcb:I

    div-int/2addr v0, v1

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/p$a;->padding:I

    add-int/2addr v0, v1

    return v0
.end method
