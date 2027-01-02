Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798866928;
	b=fsfSmjKVqVLfCEmv8OYmp+mBYMba/FqOs78r/3bKtFTr/F5w6qVBPMq0PwSsfcMHDY+9
	 rLKKBob4ZGRckvYfcl2Axa1ee+mAqJZpC649NSKXAA6dhjMVoTYOwoMAvgmfoCPZfwSSs
	 2HwyJgqaennVfa/KKwpYWOvAZlc8NsWfenc5gKZlVxnvK33/WzcsDXdF4IgBZRPRJUGc+
	 O4DEFxHHWkx9zrN8ECrzXvmkanqv5LUL902A0wZTyZSB4nQzOTh6WGrddweq1u4MO9Msf
	 Ffd0oQRY5IKjK4E0PpgI0roh5M0UOpriFhmsKdWvDaVJD/jCUNpoIcnjnQqUfrQg56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866928;
	h=DMARC-Filter:Received:From:To:Cc:Date:Message-ID:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=/7MP/NrthyCJgjSXfZgueQEkeoGu5TFXGWYDB3s/qGw=;
	b=0EsDEGLLNxSp0730lxknWru6Ng5aYAbIgla9iALGyeEdPpbJgZ2F8I/9/ftp0IPJXznn
	 vFAxMzncK4rLE+M80f4o0BoQtbnZFokdkpgPydTcSaFiVLzwVRIF1D4EfbHqzf4KzKnqF
	 DzJAq9j6+8l9PNhbnQCymfCoI0v8Rv5P4Rakz3HVhfp2wDWxnBwc1/5+YtkU1Stey2UKV
	 lmNRXiYSxXcBDMuDLajXCiEYhsZYgDKedPGz7AoNrmzAH/087xeaoRTvC6HPpgpxhq+0H
	 /M0U1KZsmydvfSanZN4s5nhgU7RSc1W6insqMVZ/XtF2ULR11hEBXEiTQYyApqo2djA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43703606A31F;
	Sat,  2 Jan 2027 05:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43703606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn8VzlhzhreE5nAQ--.11976S4;
	Sat, 02 Jan 2027 13:15:17 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: bernard.metzler@linux.dev, jgg@ziepe.ca, leon@kernel.org
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 13:15:17 +0800
Message-ID: <179886691778.2755348.1372299972330616768@otcaix.iscas.ac.cn>
In-Reply-To: <179881814711.715276.487582801297542677@otcaix.iscas.ac.cn>
References: <179881814711.715276.487582801297542677@otcaix.iscas.ac.cn>
 <sashiko-outbox-294838@kernel.org>
Subject: [PATCH v2] RDMA/siw: use smp_store_release() when freeing RQE in
 siw_rqe_get()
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
X-CM-TRANSID:rQCowABn8VzlhzhreE5nAQ--.11976S4
X-Coremail-Antispam: 1UD129KBjvJXoWxGFy7AF4Uur45WrWkWFyrtFb_yoWrJr4kpa
	1Ut3WakF17Aa1jqw1DKFWUZFZ3X3W8uanxCr9rK34v9r45t34fZrykCFWftFWUAF4kAF40
	qF15CwsrCF1rZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUyTUqDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In siw_rqe_get(), after copying rqe->id, rqe->num_sge, and rqe->sge[]
from the non-SRQ receive queue ring, the slot is returned to the
producer with smp_store_mb(rqe->flags, 0). Architectures using generic
__smp_store_mb() (including ARM64 and RISC-V) expand that to
WRITE_ONCE(var, value); smp_mb();, placing the barrier after the store
instead of before it.

smp_load_acquire(&rqe->flags) at entry does not stop the plain loads of
rqe->id, rqe->num_sge, and rqe->sge[] from reordering past rqe->flags =
0. A concurrent siw_post_receive() on another CPU can observe rqe->flags
== 0 and overwrite the slot while siw_rqe_get() is still reading it,
yielding torn SGE entries or a wrong wr_id.

Replace smp_store_mb(rqe->flags, 0) with smp_store_release(&rqe->flags,
0) in siw_rqe_get() (nothing on the non-SRQ return path needs a
post-store full barrier), and pair it with smp_load_acquire(&rqe->flags)
and smp_store_release(&rqe->flags, SIW_WQE_VALID) in siw_post_receive().
Also update the pairing comment in siw_rqe_get() to reference
smp_store_release().

Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Use smp_load_acquire(&rqe->flags) instead of READ_ONCE() in
  siw_post_receive() so subsequent plain stores to rqe->id/num_sge/sge[]
  are ordered under LKMM (flagged by Sashiko review).
- Update the stale smp_wmb() pairing comment in siw_rqe_get().

Verified against torvalds/linux 4282ca8931bb (git apply --check).
Not run on ARM64/RISC-V RDMA hardware.

diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index 9211013..755df42 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -348,7 +348,7 @@ static struct siw_wqe *siw_rqe_get(struct siw_qp *qp)
 
 		rqe = &qp->recvq[qp->rq_get % qp->attrs.rq_size];
 	}
-	/* Pairs with smp_wmb() in siw_post_receive(). */
+	/* Pairs with smp_store_release() in siw_post_receive(). */
 	if (likely(smp_load_acquire(&rqe->flags) == SIW_WQE_VALID)) {
 		int num_sge = rqe->num_sge;
 
@@ -372,8 +372,11 @@ static struct siw_wqe *siw_rqe_get(struct siw_qp *qp)
 				wqe->mem[i] = NULL;
 				i++;
 			}
-			/* can be re-used by appl */
-			smp_store_mb(rqe->flags, 0);
+			/*
+			 * Order reads of rqe fields before releasing the slot.
+			 * Pairs with smp_load_acquire() in siw_post_receive().
+			 */
+			smp_store_release(&rqe->flags, 0);
 		} else {
 			siw_dbg_qp(qp, "too many sge's: %d\n", rqe->num_sge);
 			if (srq)
diff --git a/drivers/infiniband/sw/siw/siw_verbs.c b/drivers/infiniband/sw/siw/siw_verbs.c
index b1776dc..52dc63d 100644
--- a/drivers/infiniband/sw/siw/siw_verbs.c
+++ b/drivers/infiniband/sw/siw/siw_verbs.c
@@ -1078,7 +1078,8 @@ int siw_post_receive(struct ib_qp *base_qp, const struct ib_recv_wr *wr,
 		u32 idx = qp->rq_put % qp->attrs.rq_size;
 		struct siw_rqe *rqe = &qp->recvq[idx];
 
-		if (rqe->flags) {
+		/* Pairs with smp_store_release() in siw_rqe_get(). */
+		if (smp_load_acquire(&rqe->flags)) {
 			siw_dbg_qp(qp, "RQ full\n");
 			rv = -ENOMEM;
 			break;
@@ -1092,10 +1093,8 @@ int siw_post_receive(struct ib_qp *base_qp, const struct ib_recv_wr *wr,
 		rqe->num_sge = wr->num_sge;
 		siw_copy_sgl(wr->sg_list, rqe->sge, wr->num_sge);
 
-		/* make sure RQE is completely written before valid */
-		smp_wmb();
-
-		rqe->flags = SIW_WQE_VALID;
+		/* Order RQE writes before valid; pairs with siw_rqe_get(). */
+		smp_store_release(&rqe->flags, SIW_WQE_VALID);
 
 		qp->rq_put++;
 		wr = wr->next;

