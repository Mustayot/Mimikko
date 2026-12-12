.class Lcom/googlecode/mp4parser/authoring/tracks/a$a;
.super Ljava/lang/Object;
.source "AACTrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/mp4parser/authoring/tracks/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field aMz:I

.field final synthetic bbV:Lcom/googlecode/mp4parser/authoring/tracks/a;

.field bbY:I

.field bbZ:I

.field bca:I

.field bcb:I

.field bcc:I

.field bcd:I

.field bce:I

.field bcf:I

.field bcg:I

.field bch:I

.field bci:I

.field home:I

.field profile:I


# direct methods
.method constructor <init>(Lcom/googlecode/mp4parser/authoring/tracks/a;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bbV:Lcom/googlecode/mp4parser/authoring/tracks/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method getSize()I
    .locals 1

    .line 260
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bca:I

    if-nez v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v0, v0, 0x7

    return v0
.end method
