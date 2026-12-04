Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350840;
	b=SncHYJqGP3EWj0cpZoQIi1fiv4IBN90PR57Pzl0565vzdpbqTbh4wbm3ySvefR1qKusq
	 qTI4wEDANmZJTubugfGPK5HGmqjsg5PnW+DeOgj5oa7Hpp+M0nNupCjZjn0BeVxPGlaQO
	 Vasm9XdQcsmYIzvY2FEPLw0GyPxD6LogbRQE0QTX6BpsA7LKqsd8qIvkew8R2Ir9Xrwiy
	 Yeh+UmUA5c8OUIaqWY/6z/NfZPD31/v4FBz9lRGW+67DpkuLbHFKrr8vfZXkQquYU4vzm
	 YXFt11IOMj6tkw2YayrR5m3oupHe2EdbKw9EebGBXyNdRCDs2nkKLXF2IyUWprQkC+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=I0NCXdhZmkuqJHKnOWFtSWY1aPl05cjh9okQ8J5iukI=;
	b=NXbBq/G8a4wLkmI0/gJfZ8X0IIorgpc4hp0v3C2tpLjV8TuZAlkD80wYXMyywuPuy/FW
	 hbCamqOXsxCoCK5SLYzIL+TcO/BvxxmslWmDai7OJSHDFJBQPsmmtsSR+X+HI1J9suk7E
	 YBM5TjN0ksZaef3YNBP43qXYYwScdKiy0dfEZAH+LUOLGeR1bKKT30QksO+GbEwSVoemw
	 uY/AXPGV9pPUUa0H0E9lQwuGd1bRENeISaNV2YVcU+1OTr6IGOOeAKUDUpeduXTtONWwa
	 O8neghJYUi06InDdggK9TIv9I2F8k5hBvJ19+EBjrRdON0OquTEEEC6ozbpCoc1nAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9DtRlJQ;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21066606A681
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 02:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21066606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9DtRlJQ
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so110763b3a.3
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 18:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350839; x=1796955639; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0NCXdhZmkuqJHKnOWFtSWY1aPl05cjh9okQ8J5iukI=;
        b=W9DtRlJQHritOjEPyXg34y8g5eVxg9iWoMoawHtnbjAbc9R7X+WDEy24pEq/v2usqp
         11WdIsiLuiFV9l9Wl27aLOzx0p9TbRncaAFK0mg3Rp+4iySziM0FUBJ76xGdGo8m/mr1
         mqTPQFNfxXtIqnSQgK8qQm+a+GA5ahUcRk+nQTbd0hVyLF4WOJO9cGdY2x0uKP+is/Ha
         IAzayFkGAlZwQUe7VLMu4JgR5sNjLQ2VIo+pVi/Xb9blsBjXU4ejv+/TAws1eum+cpyR
         my5Lzu253C1w80Rsmm8zc7XqdjagV/UP8REyhMg9Owx18zwm0Mf++ngNsxO1ngL6uIug
         KXoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350839; x=1796955639;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I0NCXdhZmkuqJHKnOWFtSWY1aPl05cjh9okQ8J5iukI=;
        b=DVCiO52+msusUuJJ6x/HFJtDkfYrydbcNrAzBg0VZ4AEJq0QvP99j67uQgPv51igkX
         uR0FnFn3cx3jxFekNDSW3dE0SvrJIx2cU4mWslQhTmSOCRzfojg5yo1GBp2TqQOsS/pB
         j4X4O8Spq9jtslvuUqAX3xSZSyehHfu63+CnxEQ71YGVnmDIIMfeZUar0DIP4amVfOuB
         NLoWwuqatDn1a7fjHh7Q6tPDqOmvRyusg0S5V9/MbfaBXnGTKns/eFlYkn/YCz3kh48c
         jd2pBzmrJXd4TPzECO+6sSr7h183qPczXoSoPx3iGy6aUus4ZcpkhTT37otbWkwwCNoc
         P9OA==
X-Forwarded-Encrypted: i=1; AL+hErFb2lLi4YKSrnbhFKDd1hMkhalKwtNNPWMhkpFGr43as6M4kg07++6BQnEK0jJHNvkyhj293QXr0PrZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/5lgtCO3yYa1nIQv5us/DUNd6BXNszk/+PMMeIJ3cnLJYUucnG
	c8Z2jtC3wTS7NU297KsIgLnZFRaIcNsJiBPdhYRbans+UCGgb58KNwS2x2i6ZQ/Vchk=
X-Gm-Gg: AZFdTZcvaiThiJBYixeNPGLHlIDaz5OgfO6V7uSHa7ffoIxYaqXBQrpYEPPYppy55fP
	jG25AFxIKZaCgLlJMJF5Ic6RoyH88FU34/COqlPTTF2RF8iw8nLdWRmAjZwVIBADYowKeg5keHa
	RSDz5XxI/og9RsqJV1rJHBoVO18rfWpV6yNy9x0lSKZkaful0SvS7afIUUkHtBhP6wMKGoEMT/8
	IG38+BGwAm7GIVdZz8sOKsIxjRxXyHyGNWyPrXhfWk+s0aJcYgAvaMoaag6rVQHehk7+LkSmxRT
	JA53RSvqfR63UOtcH9GFMUxduwepuIApL3Ua0dkCVidC09OlfQfw8M4gzZn1zamSYqnBjepI1fQ
	mh1KMZGnxQkA9zjU0T8Gd7qyKm8WCR3+ec/9whdxFasBcY20ElJj7sLbOmv9cK3sunxXxFJzyEx
	zPrwL2ab74RF3O2e6EMmkFkSF6xdKpF+Ku6Zj8qj8rmH+SI9FEroLFfNbuU8xDoH+XMJO7b8S69
	Wx4515HMX3hgDfv9R3bYTpW3oqwqrDtq8qxTd2iMN+ST0RUlkDsDkd0+j+twwof64fe7JjicAKV
	rBzBe/JaCv0EGxXyH+nXDIYjKIl14AHejl/CUUmtUiQf+oPnYS+ePEJMTBEnFukZv99x4IE/WCq
	gWPR7iSaWKvVqKvKhALd3xDzfafxr85ZNXtA=
X-Received: by 2002:aa7:8894:0:b0:8a5:97ca:1389 with SMTP id d2e1a72fcca58-8de2c860312mr754355b3a.15.1796350839195;
        Thu, 03 Dec 2026 18:20:39 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm514081b3a.34.2026.12.03.18.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:20:38 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v4] net/smc: serialize clcsock release against CDC receive path
Date: Fri, 04 Dec 2026 10:20:29 +0800
Message-ID: <179635082914.26472.6075133370101625319@gmail.com>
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

The send path has the same class of race: smc_tx_is_corked() dereferences
smc->clcsock under lock_sock(), and a sendmsg() that acquires the socket
lock in the release window can still observe a detached or freed clcsock.
Guard it on the same conn->freed check (plus a NULL check); the access is
race-free because both the writer and this reader run under lock_sock().
A dying connection is reported as corked so no further RDMA writes are
triggered while teardown is in progress.

The freed flag is written under lock_sock() but read under bh_lock_sock()
in softirq context, so the writer side and the smc_conn_create()
initializer use WRITE_ONCE() and the CDC reader uses READ_ONCE() to avoid
a KCSAN data race, as pointed out by Willem de Bruijn.

Found with an LLM-assisted code review tool and verified by inspection on
v7.4-rc4 (b6a9fa34ce4). Build-tested only; not runtime-tested due to lack
of an SMC-R/SMC-D setup.

Fixes: 46c28dbd4c23 ("net/smc: no socket state changes in tasklet context")
Cc: stable@vger.kernel.org
Signed-off-by: Qican Ma <goonsomeway@gmail.com>
---
v4: correct the Fixes: tag to 46c28dbd4c23, which introduced the
    tasklet-context clcsock write, and extend the conn->freed guard to
    the tx corking path, per Mahanta Jambigi's review.
v3: use WRITE_ONCE() for conn->freed in smc_conn_free() and
    smc_conn_create(), READ_ONCE() for the CDC-side read, per Willem de
    Bruijn's KCSAN data race review.
v2: resend via direct SMTP to fix line-wrapping corruption in v1;
    verified clean git am on net/main both standalone and on top of
    Bryam Vargas's v9 CDC cursor bounds series.

 net/smc/af_smc.c   | 4 ++--
 net/smc/smc_cdc.c  | 3 ++-
 net/smc/smc_core.c | 4 ++--
 net/smc/smc_tx.c   | 6 +++++-
 4 files changed, 11 insertions(+), 6 deletions(-)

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
diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
index 0f0c6df3bf2c..a69809474df5 100644
--- a/net/smc/smc_tx.c
+++ b/net/smc/smc_tx.c
@@ -126,8 +126,12 @@ static int smc_tx_wait(struct smc_sock *smc, int flags)
 
 static bool smc_tx_is_corked(struct smc_sock *smc)
 {
-	struct tcp_sock *tp = tcp_sk(smc->clcsock->sk);
+	struct tcp_sock *tp;
 
+	if (smc->conn.freed || !smc->clcsock)
+		return true;
+
+	tp = tcp_sk(smc->clcsock->sk);
 	return (tp->nonagle & TCP_NAGLE_CORK) ? true : false;
 }
 
