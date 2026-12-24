Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100958;
	b=YdCtWO+6gTBufxZNU3hl+jOCVlFW4i3OFfuBzmpQ9lwbg740DkjPCAcaw51fJOSeJrPd
	 RakH6uACn5MMmYlKIN6So1chnvJRnMw959BuCEqyOfSZBYlRtKK3TIWpxBy2h2y5lPw2h
	 fFfPMtbbvOzlYWuwsddnmoLPT+rwD1n7FhE9Nhj4Es5TWO0+Ru4BzcW05aRphpF5pg8br
	 EPr18Thsn7OJFtpg3f2o8x9dw01SWEWwa1Dynuch9oFWIqyioCEDHgi3iMeauIjWWhwPr
	 bU8bTovYNFb1SUthtSnDuE2bUzWaJ2C6gtFWnTGx6VF2WMDLJamKmW2pMza7xH6E/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100958;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=bTkFZoy+LiAfMVC7UJF9M1xIBxLyU8ljo+odSiDKlGU=;
	b=ODNSeDuKFmqmlkBWFMgfohXrCNcC78UKve3hRy2K3skkmGKQb9GKFi6wSTKZ1PuZJp8B
	 BKyXM9zvoX9unTtfdV09T8aSY1pV5JS4pV1g3w+RwpiyTAlr4d5Ny5tgh27id8ruBStmI
	 7pKo260eLtqK38tbcVrfnTsBrpKLz5nOFoXFCqMRBJ6yb0uiq+CAHUJ51mwmfCxqV1DVr
	 gPJmaQvZF8pcrVaeTNN3c6UiKxzHUmP29+rbrQyDH0GVImM1McbsaoLlsoBABnZ17TLv5
	 VhqbHCHKVcWxFJGESWnVycaJCwP9YKHgLbYp//QuwS0eX2l1XjBLY3pLsbL0IO2tcdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4953606A32A;
	Thu, 24 Dec 2026 08:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4953606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn817Q1yxrzS_HAA--.7075S5;
	Thu, 24 Dec 2026 16:29:10 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Allison Henderson <achender@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com,
 linux-kernel@vger.kernel.org
Subject: [PATCH net v2] RDS: IB: fix missed wakeup in rds_ib_flush_mr_pool()
Date: Thu, 24 Dec 2026 08:29:04 -0000
Message-ID: <179810094455.2581819.15978526428757422545@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowABn817Q1yxrzS_HAA--.7075S5
X-Coremail-Antispam: 1UD129KBjvJXoWxCF4xZw18ur4fAr1fJr17GFg_yoWrGw4kpr
	Wj9w1agrs7Xr1I9w4UAF17Wa1DW3WrWa12gr4S9a47ArWDJFy3Cayag34fWryYvrs3WayU
	uF47JrnrurWUA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2
	z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6x
	kF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW8ZwCF04k20xvY
	0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I
	0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAI
	cVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcV
	CF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUyl19UUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In rds_ib_flush_mr_pool(), a caller with a non-NULL ibmr_ret retries
mutex_trylock(&pool->flush_lock) in a loop and sleeps on
pool->flush_wait when another task holds the lock. However, after
prepare_to_wait(&pool->flush_wait, &wait, TASK_UNINTERRUPTIBLE), the
waiter only checks llist_empty(&pool->clean_list) before calling
schedule(), and never re-checks pool->flush_lock.

Several paths holding pool->flush_lock release it and jump to out
without adding anything to pool->clean_list (e.g., an early
rds_ib_reuse_mr() hit, an empty unmap_list, rds_ib_unreg_frmr()
freeing all entries, or a single flushed entry returned directly in
*ibmr_ret). This allows a missed wakeup even under sequential
consistency:

  Task A (waiter)                      Task B (flusher)
  mutex_trylock(&pool->flush_lock) -> 0
  rds_ib_reuse_mr() -> NULL
                                       mutex_unlock(&pool->flush_lock)
                                       waitqueue_active() -> false
  prepare_to_wait(..., TASK_UNINTERRUPTIBLE)
  llist_empty(&pool->clean_list) -> true
  schedule() /* stuck in D state */

In addition, at label out, waitqueue_active(&pool->flush_wait) is
called immediately after mutex_unlock(&pool->flush_lock) without a
full memory barrier, which on weakly ordered architectures allows
the waitqueue_active() load to be reordered before the unlock store.

Close both windows:
- After prepare_to_wait(), re-try mutex_trylock(&pool->flush_lock)
  and break out of the loop (where finish_wait() cleans up the wait
  entry) if the lock is now acquired.
- Replace waitqueue_active(&pool->flush_wait) after mutex_unlock()
  with wq_has_sleeper(&pool->flush_wait), whose smp_mb() pairs with
  the smp_store_mb() in prepare_to_wait().

Found by static analysis and manual code review. Verified with LKMM
herd7 7.58 (missed-wakeup outcome changes from Sometimes to Never)
and by cross-compiling net/rds/ib_rdma.o for arm64 and riscv64 SMP
(disassembly confirms the post-prepare_to_wait mutex_trylock() and
the wq_has_sleeper() dmb ish / fence rw,rw barrier after
mutex_unlock()). Not tested on real RDMA hardware. AI assistance was
used for review triage and drafting.

Fixes: 6fa70da6081b ("rds: recycle FMRs through lockless lists")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Fix the waiter side by re-trying mutex_trylock(&pool->flush_lock)
  after prepare_to_wait() so early/empty flush exits cannot strand a
  waiter in TASK_UNINTERRUPTIBLE.
- Use wq_has_sleeper(&pool->flush_wait) instead of an open-coded
  smp_mb() + waitqueue_active(), with pairing comments.
- Add Fixes tag, clean up commit message formatting, and verify with
  arm64 and riscv64 Kbuild builds plus LKMM herd7.

Link: https://lore.kernel.org/netdev/179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn/

 net/rds/ib_rdma.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
index f0e7d116b..63b484bc3 100644
--- a/net/rds/ib_rdma.c
+++ b/net/rds/ib_rdma.c
@@ -411,6 +411,13 @@ int rds_ib_flush_mr_pool(struct rds_ib_mr_pool *pool,
 
 			prepare_to_wait(&pool->flush_wait, &wait,
 					TASK_UNINTERRUPTIBLE);
+			/*
+			 * Re-check flush_lock after enqueuing so we cannot
+			 * miss an unlock on an exit path that does not add
+			 * to clean_list. Pairs with wq_has_sleeper() below.
+			 */
+			if (mutex_trylock(&pool->flush_lock))
+				break;
 			if (llist_empty(&pool->clean_list))
 				schedule();
 
@@ -476,7 +483,8 @@ int rds_ib_flush_mr_pool(struct rds_ib_mr_pool *pool,
 
 out:
 	mutex_unlock(&pool->flush_lock);
-	if (waitqueue_active(&pool->flush_wait))
+	/* Pairs with prepare_to_wait() in rds_ib_flush_mr_pool(). */
+	if (wq_has_sleeper(&pool->flush_wait))
 		wake_up(&pool->flush_wait);
 out_nolock:
 	return 0;

