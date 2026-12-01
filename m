Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105830;
	b=U5kxwC94xNkGz0/PZNh3JfzeYah1wYd7iu2V0lh26KKbgrP/vP+lakO/0tq+QuVV2J5Y
	 TtcchVoaUtmsYSXVs09PRktyGve2DtP+qG9Rg9Q3PqrN74ec3fWrDVNpNojZPHSkOeIzK
	 owXgotTlLDqar1x5ArD7LrM0+VcQAqD67czsLG6vo/KDbLZyclmzqQmiYp3cbnYjyN3BQ
	 YCHMoPtWG9FYwc21qkBlg5TkNzQHQ/sp23tl4qqH5lAQ/T3lwWkvFsYCyy4R1sAy6fOpX
	 p2c+p9oVL1CjJjxnupnQGSRa7FmRkctIN9uggaHhCQqCmj6niTg7zQqHON0AdUbCUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pDxUEVhry+DNL9A2YMnPTMtcHi4zmo5amLtzDC0qUaw=;
	b=hhe1LO9Te5x+F+vSTGL9i10HKL6smsL3b+vphdnqhMbcl2dKFcADy7bPtG3vKQ07AmLm
	 rMKo+4MogtJ/F1dyULARya+6Ad134OveyyRWsrlkqVjFeTPPBgxFVnwHEBtKMeShZYIP4
	 Te0UVk7M8C6lIXIk/wn7syu4dE2LXRVRE69aPt29+Vkb9Ui46xGFwMSFqQ6kZcGeyem8Q
	 11cZmbnVA8ks1mA8zgKxbyaR9sW6514+S7lSr3PFSJNHCxQe/tIRdd+nmZtOwVPqgl91k
	 6sBhi6f225o2VayR5HLwWEg+mPfVEWLPbsRxPR7W/5bNmXj3YhVVUUP/HJjDl6m3eKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFgiVzLs;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC387606A320
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 06:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC387606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFgiVzLs
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so1933881b3a.1
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 22:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105829; x=1796710629; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDxUEVhry+DNL9A2YMnPTMtcHi4zmo5amLtzDC0qUaw=;
        b=KFgiVzLsvdADC8fcGOmV8v5PQl7awo6QRiBkAQOaAW+AWMtKhqqHPuLOMhXZ/iXkUb
         m4PBOWpoCqzDSNFRdTQY4b6hVQ6ySDvCcnwCBxU25PG9BoxyjT9+Y75n7YEHbSV3Q/Ok
         3vJ1Zc1B+Hlq1k+IgEiAe1ylGBrFGOIsMbuRLXCmp8gZgzYJsDaZsXcf/zX9dw4cKadb
         Tz6KJDmJZ5QyCrCfXlfMAmyb9Y0ZmBCveFH185+p7MhnEZhN+3mJxLCImghHtOx8AFG1
         9kp/BRZ0tk7gPK2o5/IixrRint/u+iLJV+CDfDSD4kqhAaDKFQsW71ks/x5sMtnwAA3s
         vUtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105829; x=1796710629;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pDxUEVhry+DNL9A2YMnPTMtcHi4zmo5amLtzDC0qUaw=;
        b=yT1xRK1eeNOM1vRFvJFaVlY/sh9B3U6E+EZFvRWxv8a02u1uXsyOi19D8FD06TZzXL
         bmul2O44fh2BiAY23JavxDcIOQ7aWdz+z/nReG1u0vKch1vYPl4wN9ubP3aXGgAaCEz1
         xI+lli2aF80itSbK4CBjJKiEOjiD1HLVR1Azl1YvgR6LnC91bcxZY7Nu2RF1pBrvtiuq
         qIQLS4mT9jHM2m4OxPlj1OnWOiL9d5FPZKJorqJkSUCZc7paPhlvptKi2aDblY71HUgW
         J6T7ZqxREL+eA7gTLf4fXrlu2awq6U54EfjLKX2nmwrEh6bnqlEoufBzgj1+83pIjNoI
         a0ng==
X-Forwarded-Encrypted: i=1; AL+hErGHu7+ciJNGmPp+WKbcErQHAn2wble1OUZEwPrUpszKg8tDIl8KwWscyKwy0iRAPLCrySiPhCL77FK8@vger.kernel.org
X-Gm-Message-State: APuU4Z9nRXDldG+pjDCC5/h/uH090lY4C0LF4lt72oQPby7a7eHGCBX+
	2YZ6M444+GaXqe0aWT/7jxwZzO86ftg8hCf4M/Zb89nJhmTyb/ZPMf5d
X-Gm-Gg: AZFdTZepiFo4weVxhlIaClPJEVOTZujb2kjn0rBGLJ2+jLRUnRnSx5+lyEhcd9PsWsY
	bJJqnDxGSZe+x8RZlEFHbbavH5BkM4iM0cwG1gFGERtPA9oYp88t8s7cBAX+8h7oDQnjg1Kiuq4
	Bl8AJyFxRuaLq60sVYKYM9X/MPb/fAGWBBnwYlUk5gnhuazPE0Q8YXhMJ5eNmO7PkeLDDMWWHtD
	9uXuNdOnseLgNM5LGhnNF3k9GpsZrQse/49bxsfxRFqKMs2jw6FbuAjX5ADq7cFGrku+ibj4IOP
	ODO+w7xgZA/3Z/5UQUt9ACfWPnsmcXTiB4bxFK8jQuq7tfsO+7pAgCirY4n51oxpj6xJUvom0IV
	/OwTRKqTQowbsEdLrh7W5SbhjSlSEGXsu313KhvYoV3KnrqvRnyyqufaAEuehMY93DtqBBsXPUR
	H9T4nazbtvLZhxXqE0UJjIdri2TZF07/JF3yls7/iPnlCNE1VmuSZ+U8zSmh1BB0bMqEm9RJtj5
	QHvS+Cla/EdLXBu9SMgqCC6mpkuS8Vwe/efLGImYW3V1gQwhuDJbjEzj8TXtdnIy+V0e3JoRqNi
	D6X/6c8S4BJZy+sFENa1KhF3+6dZaw3jFjJZCB0q0VGuttwcgbYd/S+KTrNWhEKk6xtaXM0YIAS
	WjmXnWnowe3cYBYOUSiOUarc/HNbALZsgqSA=
X-Received: by 2002:aa7:88d4:0:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8c8794b8edemr35641190b3a.2.1796105829137;
        Mon, 30 Nov 2026 22:17:09 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c272sm19524268b3a.19.2026.11.30.22.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:17:08 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v3] net/smc: serialize clcsock release against CDC receive path
Date: Tue, 01 Dec 2026 14:16:56 +0800
Message-ID: <179610581608.84222.8603821461741221796@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In smc_cdc_msg_recv_action(), receiving a close or senddone flag writes
RCV_SHUTDOWN to smc->clcsock->sk->sk_shutdown while holding only
bh_lock_sock(&smc->sk). Meanwhile __smc_release() drops the socket lock
and calls smc_clcsock_release() (which clears smc->clcsock and calls
sock_release() under clcsock_release_lock) before calling
smc_conn_free(&smc->conn). Even on paths that call smc_conn_free() first,
an in-flight SMC-R softirq that already looked up the connection in
smc_cdc_rx_handler() can still enter smc_cdc_msg_recv() concurrently with
smc_clcsock_release() and dereference or write through a freed clcsock.

Free the SMC connection before releasing clcsock in __smc_release(),
matching smc_close_active_abort() and smc_close_passive_work(). Because
smc_conn_free() sets conn->freed while lock_sock(sk) is held and
release_sock(sk) synchronizes on sk->sk_lock.slock before
smc_clcsock_release() runs, checking !smc->conn.freed under
bh_lock_sock(&smc->sk) in smc_cdc_msg_recv() guarantees that no CDC
handler accesses smc->clcsock once smc_clcsock_release() can start.

The freed flag is written under lock_sock() but read under bh_lock_sock()
in softirq context, so the writer side and the smc_conn_create()
initializer use WRITE_ONCE() and the CDC reader uses READ_ONCE() to avoid
a KCSAN data race, as pointed out by Willem de Bruijn.

Found with an LLM-assisted code review tool and verified by inspection on
v7.4-rc4 (b6a9fa34ce4). Build-tested only; not runtime-tested due to lack
of an SMC-R/SMC-D setup.

Fixes: b38d732477e4 ("smc: socket closing and linkgroup cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Qican Ma <goonsomeway@gmail.com>
---
v3: use WRITE_ONCE() for conn->freed in smc_conn_free() and
    smc_conn_create(), READ_ONCE() for the CDC-side read, per Willem de
    Bruijn's KCSAN data race review.
v2: resend via direct SMTP to fix line-wrapping corruption in v1;
    verified clean git am on net/main both standalone and on top of
    Bryam Vargas's v9 CDC cursor bounds series.

 net/smc/af_smc.c   | 4 ++--
 net/smc/smc_cdc.c  | 2 +-
 net/smc/smc_core.c | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a12..1d8a602729c1 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -313,13 +313,13 @@ static int __smc_release(struct smc_sock *smc)
 	sk->sk_prot->unhash(sk);
 
 	if (sk->sk_state == SMC_CLOSED) {
+		if (!smc->use_fallback)
+			smc_conn_free(&smc->conn);
 		if (smc->clcsock) {
 			release_sock(sk);
 			smc_clcsock_release(smc);
 			lock_sock(sk);
 		}
-		if (!smc->use_fallback)
-			smc_conn_free(&smc->conn);
 	}
 
 	return rc;
diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..34c654e6600b 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
 {
 	sock_hold(&smc->sk);
 	bh_lock_sock(&smc->sk);
-	smc_cdc_msg_recv_action(smc, cdc);
+	if (!READ_ONCE(smc->conn.freed))
+		smc_cdc_msg_recv_action(smc, cdc);
 	bh_unlock_sock(&smc->sk);
 	sock_put(&smc->sk); /* no free sk in softirq-context */
 }
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..92efb1b457a9 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1284,7 +1284,7 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
-	conn->freed = 1;
+	WRITE_ONCE(conn->freed, 1);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
@@ -2096,7 +2096,7 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
 	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
 	if (!conn->lgr->is_smcd)
 		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
-	conn->freed = 0;
+	WRITE_ONCE(conn->freed, 0);
 	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
 	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
 	conn->urg_state = SMC_URG_READ;
