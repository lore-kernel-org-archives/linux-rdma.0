Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829515;
	b=sEbqRousgjSn6Kgm5ydLfvQMBQ7mLIeN/ew1KjbM4LuRuLIl0gYMcYQVyFLYnMRR+TeH
	 gPcOEYBa2fNckAZk5U/HCH24ibSFyJLMXJ2L0Mi8AKTessizXyOauFkCggtqj8v015P9r
	 n0G2f2mxxcY0VBn9OU6EHUQkdENUoVNMfq3292Zpw83S/OIxM3oLp577zn436Vi2ZdHq/
	 UwDXEFMrez6aR4gUmq2jyhgAyPFjUY0KVMM2r54L/Lkf5h9rw0yMJD9oDyLmtnGx/ZGWK
	 WnF8cl+HSs2RwyZH3DTSCLtYpzIb6r9NoPl7XKr58I18HHLV5n5pgtWUFBhwjLLdhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829515;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=wGGRuDviGowVIRy4vWQD0NvtejEsleSG21obiD2eONg=;
	b=xNYiUVKADVvD7tIqzQoJtgdZG18cJU7tOhgZEtyx9k/Rh6mVX5RwzZKCM46X/P+5n/sF
	 Cs7kfrItJvvTNN9ajoPdQJJIoHVKuxnL9irnAByApfMq+t7K074AJBnttaOd8g742ZU8M
	 5vcyy4eBlf7AYxjgEIUfPeSnDf1q46De86oRyTEZDwc6josc7D9EQUCPbRr1sMCdyG0Pu
	 oMnoC7IQC3Z+htIDurp6u++YV7hW1a1Rret2mkki+ehdq0XTGhtm0f0OLtyQnhrOOUWDk
	 RuwjsbHL2kjtdcdpEUWjOyyoKV8rfhXIWC4+x/SrBKEyM30kPNcaMubNe0Q3cr3/ZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAAB606A339;
	Mon, 21 Dec 2026 05:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAAB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S17;
	Mon, 21 Dec 2026 13:05:08 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Allison Henderson <achender@kernel.org>, linux-rdma@vger.kernel.org
Cc: rds-devel@oss.oracle.com, netdev@vger.kernel.org
Subject: [PATCH] RDS: IB: add smp_mb__after_atomic() before waitqueue_active()
 in rds_ib_ring_free()
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946960.3834726.10799948048744227623@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S17
X-Coremail-Antispam: 1UD129KBjvJXoWxJr18Cr47XFyxZr1UAFyDAwb_yoW8XFy3pr
	42yFyxKrZ5u34vka9YkF18A342grn5A34xCrW0kws5Aay3Aa4Iqryjkw48KryUCrZ8GF40
	yw43XrZrAry5ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

Insert `smp_mb__after_atomic()` after `atomic_add(val, &ring->w_free_ctr)` in `rds_ib_ring_free()` (`net/rds/ib_ring.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `net/rds/ib_ring.c:123`

```c
void rds_ib_ring_free(struct rds_ib_work_ring *ring, u32 val)
{
	ring->w_free_ptr = (ring->w_free_ptr + val) % ring->w_nr;
	atomic_add(val, &ring->w_free_ctr);

	if (__rds_ib_ring_empty(ring) &&
	    waitqueue_active(&rds_ib_ring_empty_wait))
		wake_up(&rds_ib_ring_empty_wait);
}

void rds_ib_ring_unalloc(struct rds_ib_work_ring *ring, u32 val)
{
	ring->w_alloc_ptr = (ring->w_alloc_ptr - val) % ring->w_nr;
```

Analysis:
missed-wakeup defect in `net/rds/ib_ring.c:120-124` (`rds_ib_ring_free`).

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/net/rds/ib_ring.c b/net/rds/ib_ring.c
--- a/net/rds/ib_ring.c
+++ b/net/rds/ib_ring.c
@@ -118,6 +118,7 @@
 {
 	ring->w_free_ptr = (ring->w_free_ptr + val) % ring->w_nr;
 	atomic_add(val, &ring->w_free_ctr);
+	smp_mb__after_atomic();
 
 	if (__rds_ib_ring_empty(ring) &&
 	    waitqueue_active(&rds_ib_ring_empty_wait))

