.class Ldef/auf$a;
.super Ljava/lang/Object;
.source "AccelHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/auf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/auf$a$a;,
        Ldef/auf$a$b;,
        Ldef/auf$a$c;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static YA()Ldef/auf$a$c;
    .locals 3

    .line 229
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-lt v0, v2, :cond_0

    .line 231
    new-instance v0, Ldef/auf$a$b;

    invoke-direct {v0, v1}, Ldef/auf$a$b;-><init>(Ldef/auf$1;)V

    return-object v0

    .line 234
    :cond_0
    new-instance v0, Ldef/auf$a$a;

    invoke-direct {v0, v1}, Ldef/auf$a$a;-><init>(Ldef/auf$1;)V

    return-object v0
.end method

.method static synthetic YB()Ldef/auf$a$c;
    .locals 1

    .line 226
    invoke-static {}, Ldef/auf$a;->YA()Ldef/auf$a$c;

    move-result-object v0

    return-object v0
.end method
