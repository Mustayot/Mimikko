.class public final synthetic Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;->f$3:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 4

    iget-object v0, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/mimikko/servant/utils/-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw;->f$3:I

    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/mimikko/servant/utils/g;->lambda$CI8XP35ZuaAmpMnbWu-4kB9uTPw(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/mimikko/servant/models/ServantActionEntity;)Z

    move-result p1

    return p1
.end method
