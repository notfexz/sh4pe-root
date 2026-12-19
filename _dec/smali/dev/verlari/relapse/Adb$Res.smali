.class final Ldev/verlari/relapse/Adb$Res;
.super Ljava/lang/Object;
.source "Adb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/Adb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Res"
.end annotation


# instance fields
.field final code:I

.field final out:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput p1, p0, Ldev/verlari/relapse/Adb$Res;->code:I

    .line 133
    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    iput-object p2, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    .line 134
    return-void
.end method


# virtual methods
.method ok()Z
    .locals 1

    .line 137
    iget v0, p0, Ldev/verlari/relapse/Adb$Res;->code:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method oneLine()Ljava/lang/String;
    .locals 3

    .line 141
    iget-object v0, p0, Ldev/verlari/relapse/Adb$Res;->out:Ljava/lang/String;

    const/16 v1, 0xd

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 142
    :goto_0
    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 143
    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 145
    :cond_0
    return-object v0
.end method
