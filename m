Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185469;
	b=0Ov3sMuwR3OgbcRThkj7WDURCPeplWcILwgjveGVHkK02uAPhyVOls9eFXeLhIK4zPJL
	 AKbNNT2eUVzZ7f5pHEw9yCiaZby+mAKXRYwVPxk0VquV2OJgLYZBsRBa0+7E2+3pFT+q6
	 7D6B4hsIvW+SDhZx8DsP7YigfI6V+BYZLqMvRF0DjPURIQZIvVyXMTGmMbStrkM877KEq
	 CVf9kugygUu3XwslZtj3m64hyIzpIGR4rHTMfqBHPqToZqJeBvmd2/eqteOqEYa4QbJ24
	 f/NwwTp9hqrZcOjXr9cCPvabn4F3v2SSzRJNpuVFYWyqJ9itEwTNmq0nDdhJUrt2hlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ElK5tEZ9F9xg7OGE5DPhwLd23sieQTTO+0nJ/JTxkGk=;
	b=MeIrHo/XLIYDs/Ajfnxk7AjDYNC5XHGtr42bHWZUULgat7PKUAlexazWHyQdUQGXczEd
	 5ICDN9Z0eur4Ufh9ivDotnNihqwIfdP+xiA5nHkBXq9mJo2/eA3RZRecUktUTTeDueXfs
	 QWnej2bHm4EmysMbL5XCoXlLmJuPLo49Mp1y3YOdle07BbeMmrzvP7JwvsdSAWX2ymcjd
	 7Fmm/LQMqS8Eufk9JGEEAwlFZwew+siY7vTM57JvOu0sOIeCtS7d9vYlAQK1W1waHZvTl
	 nbA7xpNq10VKjqD7qxukLQ3FbKWosg8GsEInPJ5l58dhNhrNGguPEG3OUx2KDwQz7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W47KJA9M;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B9D606A31F
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 07:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W47KJA9M
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38af265f23cso6945766eec.1
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 23:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185468; x=1798790268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ElK5tEZ9F9xg7OGE5DPhwLd23sieQTTO+0nJ/JTxkGk=;
        b=W47KJA9MJMS70YkR3wnUoAaqyq3qiFPd23/MZFpspLWXMjrNyE/bv2CmIwbpjwTkus
         YOZEFE550Swyr1RBI1pkPNR8ulXTq/UssN96pzte+dXWwFI9HUSRwpYRtTv8SSd1Y9IW
         udpRdqhBHSs07xdcMseM2Hd8gumx8t618OPGBs20k+rzFJRsHubJZXxz715HS9RvJojQ
         oHsM6JKr3G3pw22P+92thQQImG8WIxy8/cYhDOzlmuykWJ4pfwVo/9HiXkLvy24iN+mr
         /0p6ToF6ne9U6t3ajPvJ3FMG6ofx+AzA8sSWAmtYCS/bAqkoDqHJUYO3D1pi27NuwmA5
         NtNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185468; x=1798790268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ElK5tEZ9F9xg7OGE5DPhwLd23sieQTTO+0nJ/JTxkGk=;
        b=GgWO+bHJxgMMGGPGl0+KpAguVHZ0t9eT7/uJwl1IVlu6f85RZm+LdwpIn8Xv6tHUqL
         OEh3qe6FyO1QUKAC2P1AKxvIdguza5BHFfNtEmI3aDMr/1PdyLruKR+Of2nbLpNTVFcY
         s9QUctC0VFRpIitNDKWH00tE0IpxD+c4AqW4hX7hFjdEP9ac/V2hyZwH3wnSLytQGwQB
         UUD76YuJcQdhB5xp1+c1E/ZinJMoGeSdfpLUc/VTl+LRR66//jX4SE9Yo/iSDw/XJUaT
         S7OO/EAswdlO6adcC/N41bBdZjcnmwlIa6YtzCQLGrUDoM3dE7Vx4AjqMCD/33FXBqsp
         c4pA==
X-Gm-Message-State: AB4q+uHRuvf7zHOqWv83jg3cdpxahdr/Sdfrz8SKFizvScBBPcRDyIv2
	cFcLmIbvCDi1SgArq5Hsc6oTFfJCX7YGs8QC9JFUv/TXXyr8wjFGojad
X-Gm-Gg: AZFdTZdj2F/IIxxuepaTAvHStR7DlVvPNH5ircK9QQt2GUYfQNrOnHacH3kNBJOAoSP
	9fj+AzXXPJGsb/iYIdWUy4J1uawCntF1dj0l8i18DCV11K4HDL8Z9WrnBu162Zp3889sv0i61DP
	vAKpfBs0b84k5SSxDNIq8bfFjxOLLmMNkFOvWO7YrHttSWo87aoI9Jff4kIFH9tgTwzmg4rT6bJ
	/sbcMi2ia0iYWZux+shx6+K6lGTIrqxi5ghpUKhS/RMBObNdHBuT2VVjDIVqp1tUeQUfphf+FZc
	yVxfnSFdS/K+O3oLdTy6nCzFN6xijIZRCA1LmDv2eJKQnT2LOfDzhxJTc/TTtkFK+0YLJuydrF4
	OS2GXS17vnAMhgMo+TfqqGjHNkQno9XcfdSh0haUdfdGduN/6fudQEozBYCbg87AfwNNNTtTK7n
	AB47x1RzWh2GZgOsr78lDHIq2Fze4aGo97A9s4/xetJNffa2Ilf4JgfbZeSWCWbLY0oXoyh7Zs3
	UhfydzwktD9xtd7dnV59FL/DmnQdE4LN7ricAdRnAiCunKmxkheAekdqal6ZUM9L2YDXbunoD1R
	0SnonBntt/oHHl3md5hsDSMeCxeQAwSATGZrrQdRfWHW06yJV5Ws9USoCVN3x7Xx/Rc5TT4rXB2
	YneTWpso2MNaTeqMBlW6/n9wHSerXsGuljivzjt90gknl
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr17043405eec.4.1798185467927;
        Thu, 24 Dec 2026 23:57:47 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm23676857eec.25.2026.12.24.23.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:57:47 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v3] net/smc: skip CDC receive action after connection teardown
Date: Thu, 24 Dec 2026 23:57:04 -0800
Message-ID: <20261225075703.2659345-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

smc_cdc_rx_handler() drops lgr->conns_lock after looking up a
connection, while smc_conn_free() calls smc_buf_unuse() before removing
the connection from lgr->conns_all. Because smc_conn_free() only holds
lock_sock() (sk_lock.owned) and smc_cdc_msg_recv() only takes
sk_lock.slock via bh_lock_sock(), smc_cdc_msg_recv_action() can
dereference conn->rmb_desc after smc_buf_unuse() returned or freed it.

Update conn->freed under sk_lock.slock in smc_conn_free() and
smc_conn_create(), and skip smc_cdc_msg_recv_action() in
smc_cdc_msg_recv() when conn->freed is set. The failover_validation
path in smc_cdc_msg_validate() does not touch buffer descriptors and
its abort_work teardown races are left out of scope. Found with
LLM-assisted review, reproduced over Soft-RoCE (rxe) with a test delay
before smc_lgr_unregister_conn(), and tested in QEMU with KASAN and
lockdep.

Fixes: a6920d1d130c ("net/smc: handle unregistered buffers")
Fixes: 69cb7dc0218b ("net/smc: add common buffer size in send and receive buffer descriptors")
Cc: stable@vger.kernel.org
Reported-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v3:
  - narrow subject and note in the commit message that the
    failover_validation / abort_work path is out of scope (Mahanta Jambigi)
v2: https://lore.kernel.org/linux-rdma/20261223190050.2063989-2-bestswngs@gmail.com/
  - serialize conn->freed updates under sk_lock.slock and clarify the
    socket locking and guard scope (Sashiko)
  - add Fixes: 69cb7dc0218b and rebase onto net
v1: https://lore.kernel.org/linux-rdma/20261021171256.166870-2-bestswngs@gmail.com/

 net/smc/smc_cdc.c  | 3 ++-
 net/smc/smc_core.c | 4 ++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..499a2473b79b 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
 {
 	sock_hold(&smc->sk);
 	bh_lock_sock(&smc->sk);
-	smc_cdc_msg_recv_action(smc, cdc);
+	if (!smc->conn.freed)
+		smc_cdc_msg_recv_action(smc, cdc);
 	bh_unlock_sock(&smc->sk);
 	sock_put(&smc->sk); /* no free sk in softirq-context */
 }
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index 747d13adcb7b..b204c5e1ff70 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1285,7 +1285,9 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
+	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 1;
+	spin_unlock_bh(&smc->sk.sk_lock.slock);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
@@ -2092,7 +2094,9 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
 	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
 	if (!conn->lgr->is_smcd)
 		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
+	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 0;
+	spin_unlock_bh(&smc->sk.sk_lock.slock);
 	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
 	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
 	conn->urg_state = SMC_URG_READ;

base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
-- 
2.56.1

