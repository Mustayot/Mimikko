.class public final synthetic Ldef/-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg;

    invoke-direct {v0}, Ldef/-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg;-><init>()V

    sput-object v0, Ldef/-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg;->INSTANCE:Ldef/-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-static {p1}, Ldef/bma;->lambda$i67A9tlBxuJTWa_6xjhXz8F_kgg(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
