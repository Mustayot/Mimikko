.class public Lcom/mimikko/mimikkoui/photo_process/durban/model/a;
.super Ljava/lang/Object;
.source "CropParameters.java"


# instance fields
.field private cEY:Ljava/lang/String;

.field private cHV:Landroid/graphics/Bitmap$CompressFormat;

.field private cHW:I

.field private cIR:I

.field private cIS:I

.field private cIT:Ljava/lang/String;

.field private cIU:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;


# direct methods
.method public constructor <init>(IILandroid/graphics/Bitmap$CompressFormat;ILjava/lang/String;Ljava/lang/String;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cIR:I

    .line 43
    iput p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cIS:I

    .line 44
    iput-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cHV:Landroid/graphics/Bitmap$CompressFormat;

    .line 45
    iput p4, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cHW:I

    .line 46
    iput-object p5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cEY:Ljava/lang/String;

    .line 47
    iput-object p6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cIT:Ljava/lang/String;

    .line 48
    iput-object p7, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cIU:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    return-void
.end method


# virtual methods
.method public arK()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cIR:I

    return v0
.end method

.method public arL()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cIS:I

    return v0
.end method

.method public arM()Landroid/graphics/Bitmap$CompressFormat;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cHV:Landroid/graphics/Bitmap$CompressFormat;

    return-object v0
.end method

.method public arN()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cHW:I

    return v0
.end method

.method public arO()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cIT:Ljava/lang/String;

    return-object v0
.end method

.method public getExifInfo()Lcom/mimikko/mimikkoui/photo_process/durban/model/b;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cIU:Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    return-object v0
.end method

.method public getImagePath()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/a;->cEY:Ljava/lang/String;

    return-object v0
.end method
