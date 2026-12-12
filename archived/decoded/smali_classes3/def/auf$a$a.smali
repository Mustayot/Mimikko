.class Ldef/auf$a$a;
.super Ljava/lang/Object;
.source "AccelHelper.java"

# interfaces
.implements Ldef/auf$a$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/auf$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/auf$1;)V
    .locals 0

    .line 248
    invoke-direct {p0}, Ldef/auf$a$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/Display;)I
    .locals 0

    .line 251
    invoke-virtual {p1}, Landroid/view/Display;->getOrientation()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    return p1
.end method
