.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/bgz$a;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:I

.field private final synthetic f$2:Lcom/mimikko/common/config/enums/Language;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;->f$0:Ljava/lang/String;

    iput p2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;->f$1:I

    iput-object p3, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;->f$2:Lcom/mimikko/common/config/enums/Language;

    return-void
.end method


# virtual methods
.method public final filter(Ljava/util/Iterator;Ljava/lang/Object;)Z
    .locals 3

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;->f$0:Ljava/lang/String;

    iget v1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;->f$1:I

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI;->f$2:Lcom/mimikko/common/config/enums/Language;

    check-cast p2, Lcom/mimikko/servant/beans/VoicePackageInfo;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/mimikko/servant/function/myservant/b;->lambda$BKQg6PKr9y7aNzJHwsed6ghiGHI(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;Ljava/util/Iterator;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z

    move-result p1

    return p1
.end method
