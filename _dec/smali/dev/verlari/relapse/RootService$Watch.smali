.class final Ldev/verlari/relapse/RootService$Watch;
.super Ljava/lang/Object;
.source "RootService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/RootService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Watch"
.end annotation


# instance fields
.field gone:Z

.field reply:Z

.field uid:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 580
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 581
    const/4 v0, -0x1

    iput v0, p0, Ldev/verlari/relapse/RootService$Watch;->uid:I

    return-void
.end method
