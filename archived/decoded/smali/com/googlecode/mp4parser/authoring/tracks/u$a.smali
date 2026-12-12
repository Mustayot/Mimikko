.class public Lcom/googlecode/mp4parser/authoring/tracks/u$a;
.super Ljava/lang/Object;
.source "TextTrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/mp4parser/authoring/tracks/u;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field bfW:J

.field bfX:J

.field text:Ljava/lang/String;


# direct methods
.method public constructor <init>(JJLjava/lang/String;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    iput-wide p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfW:J

    .line 151
    iput-wide p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfX:J

    .line 152
    iput-object p5, p0, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public KE()J
    .locals 2

    .line 156
    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfW:J

    return-wide v0
.end method

.method public KF()J
    .locals 2

    .line 164
    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfX:J

    return-wide v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->text:Ljava/lang/String;

    return-object v0
.end method
