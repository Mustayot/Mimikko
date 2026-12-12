.class public Ldef/bir$a;
.super Ljava/lang/Object;
.source "PreferenceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bir;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private cWW:I

.field private name:Ljava/lang/String;

.field private resId:I

.field private ze:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ldef/bir$a;)V
    .locals 1

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    iget v0, p1, Ldef/bir$a;->resId:I

    iput v0, p0, Ldef/bir$a;->resId:I

    .line 177
    iget v0, p1, Ldef/bir$a;->cWW:I

    iput v0, p0, Ldef/bir$a;->cWW:I

    .line 178
    iget v0, p1, Ldef/bir$a;->ze:I

    iput v0, p0, Ldef/bir$a;->ze:I

    .line 179
    iget-object p1, p1, Ldef/bir$a;->name:Ljava/lang/String;

    iput-object p1, p0, Ldef/bir$a;->name:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Ldef/bir$a;)I
    .locals 0

    .line 166
    iget p0, p0, Ldef/bir$a;->resId:I

    return p0
.end method

.method static synthetic a(Ldef/bir$a;I)I
    .locals 0

    .line 166
    iput p1, p0, Ldef/bir$a;->resId:I

    return p1
.end method

.method static synthetic b(Ldef/bir$a;)I
    .locals 0

    .line 166
    iget p0, p0, Ldef/bir$a;->cWW:I

    return p0
.end method

.method static synthetic b(Ldef/bir$a;I)I
    .locals 0

    .line 166
    iput p1, p0, Ldef/bir$a;->cWW:I

    return p1
.end method

.method static synthetic c(Ldef/bir$a;)I
    .locals 0

    .line 166
    iget p0, p0, Ldef/bir$a;->ze:I

    return p0
.end method

.method static synthetic c(Ldef/bir$a;I)I
    .locals 0

    .line 166
    iput p1, p0, Ldef/bir$a;->ze:I

    return p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 183
    instance-of v0, p1, Ldef/bir$a;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 186
    :cond_0
    check-cast p1, Ldef/bir$a;

    .line 187
    iget v0, p0, Ldef/bir$a;->resId:I

    iget v2, p1, Ldef/bir$a;->resId:I

    if-ne v0, v2, :cond_1

    iget v0, p0, Ldef/bir$a;->cWW:I

    iget v2, p1, Ldef/bir$a;->cWW:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Ldef/bir$a;->name:Ljava/lang/String;

    iget-object p1, p1, Ldef/bir$a;->name:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 193
    iget v0, p0, Ldef/bir$a;->resId:I

    const/16 v1, 0x20f

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 194
    iget v0, p0, Ldef/bir$a;->cWW:I

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 195
    iget-object v0, p0, Ldef/bir$a;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    return v1
.end method
