.class Ldef/auf$a$b;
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
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/auf$1;)V
    .locals 0

    .line 242
    invoke-direct {p0}, Ldef/auf$a$b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/Display;)I
    .locals 0

    .line 244
    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    return p1
.end method
