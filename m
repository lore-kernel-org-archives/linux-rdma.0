Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818152;
	b=PNtYlMntdxdf4ORGOTX5bj3f89pjlKJQvClro6mkzyOWQi9gq5JQPGngF6bCycnWcXuT
	 XCCXtN6NXY3zYs1DDEc+bfitxayFTih7YEljU8NCnEFFdI3jahUZiCJam1S6LtRI6NSvN
	 NYtNJSqyqEWQjw2KhhcLNh324j2r4zBTfHJ+UgLVBS2q8dY5lBa/ZllZTt6sCTatwfQGO
	 vicBHRCSHLk07Cv2ta/k1Ld7vfpcL6ZeNsF69DODpkx2Xvst/Pu1FUCp/Cf0N4YuFEEx6
	 rWtJhtkqwTNihmNI4emJudA5pHmKhZs13g6Yj4qxzqGVIodXQwqwJjeKwNxCoWttz+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818152;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=kIrswYooLJcorCZTB0NRYtZ1URHKw6L1E3iYXSoHAcE=;
	b=rymZKYGBomH9wQk2u49hXE3tQmKZr5Q0Momy2MiO2vAdV9qcqQc5kyescef7JNH6tH3J
	 BH+2WpF0tQWURlf6nkJPfEwSqScBXxIIUwYgIwnNe0jasKxi5xrmiFjIXlCMGhHzmiPrB
	 8CjQM/m4rVi+6QhzIYoM/ZW+1uZEu9PL1Ic91m/SQLR5rbZKno/q70IiMQtjWkxi1f1LC
	 p92BLbypaJcAzTmLcmeo/3HMzSHuNypjZrsmkoHj2rBm56OcI5spVK6gLuLo0kJXMcnNV
	 8R8wb/Bqsi8ua0vk9l+yZFs6WelafBvQOGVUzj0k5jF4c06vFT+prZyCK2bdsV0kMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9B5606A683;
	Fri,  1 Jan 2027 15:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9B5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAB32EFjyTdrgZOWAQ--.28048S3;
	Fri, 01 Jan 2027 23:42:29 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: bernard.metzler@linux.dev,jgg@ziepe.ca,leon@kernel.org
Cc: linux-rdma@vger.kernel.org,linux-kernel@vger.kernel.org
Subject:
 [PATCH] RDMA/siw: use smp_store_release() when freeing RQE in siw_rqe_get()
Date: Fri, 01 Jan 2027 23:42:27 +0800
Message-ID: <179881814711.715276.487582801297542677@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAB32EFjyTdrgZOWAQ--.28048S3
X-Coremail-Antispam: 1UD129KBjvJXoWxGFy7AF4Uur45Wr4xAryftFb_yoW5ZFW3pa
	1FyFyakr17Aa10qw1DKFWjvFZ3X3WrCa1DCrZrK34qkF45J34fZrykCFW3tFWUJF4vkF4x
	tFy5A39rCFyrZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7
	AKxVWUAVWUtwCY02Avz4vE14v_XrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_
	Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUy0JmUUUUU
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
post-store full barrier), and pair it with READ_ONCE(rqe->flags) and
smp_store_release(&rqe->flags, SIW_WQE_VALID) in siw_post_receive().
Note that siw_qp.c (lines 936, 1001, 1070, 1089, 1132, 1151) and
siw_qp_rx.c:722 follow the same smp_store_mb() pattern and warrant a
separate audit.

Fixes: 8b6a361b8c48 ("rdma/siw: receive path")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Verified against torvalds/linux 4282ca8931bb (upstream commit
396188940f9f fixed the entry smp_load_acquire only) and checked under an
AArch64 ordering model (before: siw_rqe_get() observes overwritten
wr_id; after: prevented). Not run on ARM64/RISC-V RDMA hardware.
diff --git a/drivers/infiniband/sw/siw/siw_qp_rx.c b/drivers/infiniband/sw/siw/siw_qp_rx.c
index 9211013..12c6ca2 100644
--- a/drivers/infiniband/sw/siw/siw_qp_rx.c
+++ b/drivers/infiniband/sw/siw/siw_qp_rx.c
@@ -372,8 +372,11 @@ static struct siw_wqe *siw_rqe_get(struct siw_qp *qp)
 				wqe->mem[i] = NULL;
 				i++;
 			}
-			/* can be re-used by appl */
-			smp_store_mb(rqe->flags, 0);
+			/*
+			 * Order reads of rqe fields before releasing the slot.
+			 * Pairs with READ_ONCE() in siw_post_receive().
+			 */
+			smp_store_release(&rqe->flags, 0);
 		} else {
 			siw_dbg_qp(qp, "too many sge's: %d\n", rqe->num_sge);
 			if (srq)
diff --git a/drivers/infiniband/sw/siw/siw_verbs.c b/drivers/infiniband/sw/siw/siw_verbs.c
index b1776dc..2b50fde 100644
--- a/drivers/infiniband/sw/siw/siw_verbs.c
+++ b/drivers/infiniband/sw/siw/siw_verbs.c
@@ -1078,7 +1078,8 @@ int siw_post_receive(struct ib_qp *base_qp, const struct ib_recv_wr *wr,
 		u32 idx = qp->rq_put % qp->attrs.rq_size;
 		struct siw_rqe *rqe = &qp->recvq[idx];
 
-		if (rqe->flags) {
+		/* Pairs with smp_store_release() in siw_rqe_get(). */
+		if (READ_ONCE(rqe->flags)) {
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

