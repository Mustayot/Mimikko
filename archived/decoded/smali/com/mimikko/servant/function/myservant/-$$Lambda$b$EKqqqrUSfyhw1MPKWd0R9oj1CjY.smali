.class public final synthetic Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/bgz$a;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Ljava/lang/String;

.field private final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final filter(Ljava/util/Iterator;Ljava/lang/Object;)Z
    .locals 6

    iget-object v0, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/mimikko/servant/function/myservant/-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY;->f$3:Ljava/lang/String;

    move-object v5, p2

    check-cast v5, Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-object v4, p1

    invoke-static/range {v0 .. v5}, Lcom/mimikko/servant/function/myservant/b;->lambda$EKqqqrUSfyhw1MPKWd0R9oj1CjY(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Iterator;Lcom/mimikko/servant/beans/VoicePackageInfo;)Z

    move-result p1

    return p1
.end method
