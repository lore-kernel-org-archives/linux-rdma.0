Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829512;
	b=AAJmbGQcUCUa3htmTbJPZ2eATJkRbL3hY7Rb/Jnm1tWlVWuq/rJ4MsmrYzA5tP6De1uR
	 67yNo1sX6mwibsH1a/mUuYzp5ZVuDSugHB5y9k0ZH+yDW1a16U5eWSkDewUtlxLdbUfaO
	 tHrtIGK1Fu2ajK73zJHd55YWlaLloh9vjeamPVu6XmL+jiKpLwwnrEQ/pSD9pFNciu4ox
	 cZipbCoxz4B34Aa7c5x8dd3WZFgFq3UeVWNcvr5HVudYlFhAGfPeP6gkWykwqVEQ2wXXR
	 RutQnp2ebGawj23LCDkc7QFrm2B53VzPu6/tPF18nhnf+PBWhv5g0RNXi7exHVL0jEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829512;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=rcMDLhxoz9tCB5QWrpbLDba6M70AxWRH9ieEjKbIDd0=;
	b=hIiGe6/P4k7+U3KsfeQmesyBl0CPVz3VtV4qE9EXik9AmZZW8IsBD0aJySK4hPrCbCK1
	 /1SnJ3y9lpVsDBR6vQE78PuXP7oA6F7ON68+Af86ZBxPpN7YBTSefB3V0CpPR8ZmCZ4KY
	 B1tb+/t9nKxg7UxXLnmmSSqaxHNtYA5qLu96shjww3ODmsVUXVOHpD/zbbe34R/4kque5
	 lL6/QvsQ0UW3ebjqY04LbQR8H8Zujme6EoZeZ66saNM5yfODumVsppgEa7QwlzEuvK1WM
	 9g6Jx/1hQr9Zs0Q4ra8hKd68IY/0p0W+0Gdj9e/SYKn8juxPiWk9VY2T1szubGgBgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFDC606A333;
	Mon, 21 Dec 2026 05:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFDC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S16;
	Mon, 21 Dec 2026 13:05:05 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Allison Henderson <achender@kernel.org>, linux-rdma@vger.kernel.org
Cc: rds-devel@oss.oracle.com, netdev@vger.kernel.org
Subject: [PATCH] RDS: IB: add smp_mb() before waitqueue_active() in
 rds_ib_flush_mr_pool()
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S16
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww13Wr15Wr1kuFykGF13twb_yoW8Gw1kpr
	4jvr4UWFZaqr1Ikan8Aw1UXa1j93Z5GanrK3y0kw13A3Z3A34ag3W29ryrGry0vrs8GayU
	WF17J397Cry5ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07
	x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15
	McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAV
	WUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU5mfO3UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Insert `smp_mb()` between `mutex_unlock(&pool->flush_lock)` and `waitqueue_active(&pool->flush_wait)` in `rds_ib_flush_mr_pool()` (`net/rds/ib_rdma.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `net/rds/ib_rdma.c:428`

```c
	atomic_sub(unpinned, &pool->free_pinned);
	atomic_sub(dirty_to_clean, &pool->dirty_count);
	atomic_sub(nfreed, &pool->item_count);

out:
	mutex_unlock(&pool->flush_lock);
	if (waitqueue_active(&pool->flush_wait))
		wake_up(&pool->flush_wait);
out_nolock:
	return 0;
}

struct rds_ib_mr *rds_ib_try_reuse_ibmr(struct rds_ib_mr_pool *pool)
```

Analysis:
missed-wakeup defect in `net/rds/ib_rdma.c:422-429` (`rds_ib_flush_mr_pool`).

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
--- a/net/rds/ib_rdma.c
+++ b/net/rds/ib_rdma.c
@@ -425,6 +425,7 @@
 
 out:
 	mutex_unlock(&pool->flush_lock);
+	smp_mb();
 	if (waitqueue_active(&pool->flush_wait))
 		wake_up(&pool->flush_wait);
 out_nolock:

