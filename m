Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829934;
	b=kZFRNYA4f5IpczzXHIrkeqojyS/3iBdW73ZZBHP311pHUACkBEE7jEQ4gYPNbkLfAIVn
	 nJnkSTym30hqJ/FZtZm7B3potLkEEcvoknzUSMXvXeeusidNjxdu8yRe2L3BnR4bV8BuT
	 U0Wkc/XESQjuCBl/1kAtm7/YNKyAPG/xbCFkAM+QWYqTiLTSSIVF2ybeXZbqFduO+LJ14
	 AothzA66FI5VQpNxnnZPXwjMtKgJI9OV+K7YS5Ez6cnHbKPjWuRyIZU4yL7UUve3eaBJr
	 WFLV8oktESVVplF1d+VRNrG1XEX38khAFOL9QUg5NrUWtds5MK2lWVKT4e73XTib9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829934;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=5Lzpa7V1j/gwc4P0kmeapvqq9vBByAtlgcm7RedEG8g=;
	b=ux9NLiwkkzJS127CZYOAQ3FCIor32jEkx4TrtJrjVVrDQRADO86ET28i8nx3EoOyt8jx
	 kJo4hzF39ComSwRpYF3bmyBA+X/C7UITd2+/6NCR/MBudKGUgU5jwDTt3lLaCYQ+r1F1W
	 xN8wkHimS9/zDBJSk1whrVZXqfJfPaXHISgwHk8mnFdza3QY/VhpXSxofLBeQG2LRNgYb
	 801hLVYXcT6j2r4YL+Ovtdh1z8EOFeaA40f3WaI4f4QL1dF7BjBYPNrBj11uGtfPeC3zK
	 aP6mrwC7ACEOc9IBmVCc7EZVZyDsh+iB6vF6kAOf25f9OEjOT1omLMYujRZpgtJ5+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B72606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 05:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S4;
	Mon, 21 Dec 2026 13:12:11 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>
Cc: linux-rdma@vger.kernel.org
Subject: [PATCH] RDMA/rdmavt: replace orphan smp_mb__before_atomic() with
 smp_mb() in rvt_qp_is_avail()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992657.3852368.3396930963042413174@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S4
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW3Zw1rXF4ktryrtFykAFb_yoW8XrykpF
	4UJFZFyFW0qa17A39rJw4IvFWSvanI934UGFZ5XwnrZan8Ga1fZw4kuF13XFn5JFsYkr12
	qFyrJ3s5uw18GF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
	vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj
	6I8E87Iv67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkIec
	xEwVAFwVW8WwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF
	1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	WxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x
	07b5q2iUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__before_atomic()` with `smp_mb()` in `rvt_qp_is_avail()` (`drivers/infiniband/sw/rdmavt/qp.c`) because the subsequent `atomic_read(&qp->s_reserved_used)` is not an atomic RMW.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/infiniband/sw/rdmavt/qp.c:1914`

```c
{
	u32 slast;
	u32 avail;
	u32 reserved_used;

	/* see rvt_qp_wqe_unreserve() */
	smp_mb__before_atomic();
	if (unlikely(reserved_op)) {
		/* see rvt_qp_wqe_unreserve() */
		reserved_used = atomic_read(&qp->s_reserved_used);
		if (reserved_used >= rdi->dparms.reserved_operations)
			return -ENOMEM;
		return 0;
```

Analysis:
LKMM violation in `drivers/infiniband/sw/rdmavt/qp.c:1914` (`smp_mb__before_atomic()` preceding non-RMW `atomic_read`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
--- a/drivers/infiniband/sw/rdmavt/qp.c
+++ b/drivers/infiniband/sw/rdmavt/qp.c
@@ -1911,7 +1911,7 @@
 	u32 reserved_used;
 
 	/* see rvt_qp_wqe_unreserve() */
-	smp_mb__before_atomic();
+	smp_mb();
 	if (unlikely(reserved_op)) {
 		/* see rvt_qp_wqe_unreserve() */
 		reserved_used = atomic_read(&qp->s_reserved_used);

