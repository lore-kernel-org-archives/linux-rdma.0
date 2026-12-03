Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302585;
	b=Bm9GzII/GDF9czJ8/qO5TbCRXsWxyLh9me+C8yU3gbvKZSPY29Kqd1tQmEr8yaObxi+Z
	 X3/ALokKX4LtXW2n0E69UCP0hHV7byxuJzr7rdcHM+4li+Wmam41VCCyCfu0aG6OcJQZT
	 OdTAtpHVGgh0YBWN0VdrObE8qlWI/BaimD0yIYsMKQS93iu8QlD/OOkI89Bf6qxfQad1d
	 1ge37yIofd7hOQfmgr1kApecTagcBOMwaT9r5oYPUuBsd2NwkFMFGVZKmM/GVn5xVB5j0
	 nWhkd6AhInJRHI/LpdINxKO08T2OP3BlKe3Pk2muhcMOuyvEbaOoC0d4a6PrPqC7ZLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302585;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=otYEqNAJbP/kDvDXH7sYA0hc7xWd/f6B71pQUjzHmTA=;
	b=IxDHIwlS5HSfBOKG2JwPBaKJv2v7imIZVypi5mTiP9Klg1zZ86rtkRs2jopCW/6UDZfW
	 I4J52hGHk7DeDgvg6ov3qTnBfDBqwHTZszAtb+SZ9O1ItHcfq7H8Wvypx2AoQjLGrwi0O
	 P9bRI5BFogtA2cMbl/Ah95m7CPDM/5phW9YlTQk9e9Mv/EI9Z9cN9py2oSCpP1XeI7ncf
	 rSiLlFoJ4GnpEwEuRKdcphK13LcQ+a2fzjlcRkW0cPfEmijF3PXH/ZVC1Vf5ehAA0pcJg
	 qpFvE9N1j1ohlePwgzcwaSMZeGxSgKUY7msRD21WfOiIT0X5+VUe++/13PJuuRVuneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685D2606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 12:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685D2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from t7qa4.blr.asicdesigners.com (t7qa4.blr.asicdesigners.com [10.193.80.218])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6B3CuJm4028646;
	Thu, 3 Dec 2026 04:56:20 -0800
From: Showrya M N <showrya@chelsio.com>
To: linux-rdma@vger.kernel.org
Cc: jgg@ziepe.ca, leon@kernel.org, Potnuri Bharat Teja <bharat@chelsio.com>,
        Showrya M N <showrya@chelsio.com>
Subject: [PATCH v3] RDMA/cxgb4: fix the length of large fast-reg MRs
Date: Thu,  3 Dec 2026 17:26:08 -0500
Message-ID: <20261203222608.12907-1-showrya@chelsio.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261203185637.27223-1-showrya@chelsio.com>
References: <20261203185637.27223-1-showrya@chelsio.com>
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

From: Potnuri Bharat Teja <bharat@chelsio.com>

ib_mr.length is a u64 and cxgb4 advertises max_mr_size as ~0ULL, but
build_memreg() and build_tpte_memreg() always program len_hi as 0 and
truncate the length into len_lo. A kernel fast-reg MR of 4GB or more,
e.g. one mapped with a large page size, is therefore registered in HW
with a truncated length.

Program len_hi/len_lo from the upper and lower 32 bits of the MR length,
as write_tpt_entry() already does for regular MRs.

Also, T4 and T5 can't handle MRs of 8GB or more. c4iw_reg_user_mr()
already rejects such MRs via mr_exceeds_hw_limits(), but fast-reg MRs
get their length only in c4iw_map_mr_sg() and are never checked. With
DSGL, a fast-reg MR holds up to 128 pages of up to 128MB, so it can
reach 16GB. Apply the same limit in c4iw_map_mr_sg() and fail the
mapping with -EINVAL.

Fixes: edd31551148c ("IB: Correct MR length field to be 64-bit")
Fixes: 2550a88d956f ("RDMA/cxgb4: Limit MRs to < 8GB for T4/T5 devices")
Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
Signed-off-by: Showrya M N <showrya@chelsio.com>
---
Changes v2 -> v3:
- Also apply the T4/T5 8GB MR limit (mr_exceeds_hw_limits()) to
  fast-reg MRs in c4iw_map_mr_sg(); until now only user MRs were
  checked (sashiko review).
- Add Fixes: 2550a88d956f and update the subject accordingly.

Changes v1 -> v2:
- Fixes: point to edd31551148c, which widened ib_mr.length to u64;
  at 8376b86de7d3 the length was still 32 bits (sashiko review).

 drivers/infiniband/hw/cxgb4/mem.c | 7 ++++++-
 drivers/infiniband/hw/cxgb4/qp.c  | 8 ++++----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/hw/cxgb4/mem.c b/drivers/infiniband/hw/cxgb4/mem.c
index c28f76a32d90..4bbc213dcfdb 100644
--- a/drivers/infiniband/hw/cxgb4/mem.c
+++ b/drivers/infiniband/hw/cxgb4/mem.c
@@ -679,10 +679,15 @@ int c4iw_map_mr_sg(struct ib_mr *ibmr, struct scatterlist *sg, int sg_nents,
 		   unsigned int *sg_offset)
 {
 	struct c4iw_mr *mhp = to_c4iw_mr(ibmr);
+	int n;
 
 	mhp->mpl_len = 0;
 
-	return ib_sg_to_pages(ibmr, sg, sg_nents, sg_offset, c4iw_set_page);
+	n = ib_sg_to_pages(ibmr, sg, sg_nents, sg_offset, c4iw_set_page);
+	if (n > 0 && mr_exceeds_hw_limits(mhp->rhp, ibmr->length))
+		return -EINVAL;
+
+	return n;
 }
 
 int c4iw_dereg_mr(struct ib_mr *ib_mr, struct ib_udata *udata)
diff --git a/drivers/infiniband/hw/cxgb4/qp.c b/drivers/infiniband/hw/cxgb4/qp.c
index e295f79e0cd3..cff7f4b4519e 100644
--- a/drivers/infiniband/hw/cxgb4/qp.c
+++ b/drivers/infiniband/hw/cxgb4/qp.c
@@ -803,8 +803,8 @@ static void build_tpte_memreg(struct fw_ri_fr_nsmr_tpte_wr *fr,
 	fr->tpte.nosnoop_pbladdr = cpu_to_be32(FW_RI_TPTE_PBLADDR_V(
 		PBL_OFF(&mhp->rhp->rdev, mhp->attr.pbl_addr)>>3));
 	fr->tpte.dca_mwbcnt_pstag = cpu_to_be32(0);
-	fr->tpte.len_hi = cpu_to_be32(0);
-	fr->tpte.len_lo = cpu_to_be32(mhp->ibmr.length);
+	fr->tpte.len_hi = cpu_to_be32(upper_32_bits(mhp->ibmr.length));
+	fr->tpte.len_lo = cpu_to_be32(lower_32_bits(mhp->ibmr.length));
 	fr->tpte.va_hi = cpu_to_be32(mhp->ibmr.iova >> 32);
 	fr->tpte.va_lo_fbo = cpu_to_be32(mhp->ibmr.iova & 0xffffffff);
 
@@ -831,8 +831,8 @@ static int build_memreg(struct t4_sq *sq, union t4_wr *wqe,
 	wqe->fr.pgsz_shift = ilog2(wr->mr->page_size) - 12;
 	wqe->fr.addr_type = FW_RI_VA_BASED_TO;
 	wqe->fr.mem_perms = c4iw_ib_to_tpt_access(wr->access);
-	wqe->fr.len_hi = 0;
-	wqe->fr.len_lo = cpu_to_be32(mhp->ibmr.length);
+	wqe->fr.len_hi = cpu_to_be32(upper_32_bits(mhp->ibmr.length));
+	wqe->fr.len_lo = cpu_to_be32(lower_32_bits(mhp->ibmr.length));
 	wqe->fr.stag = cpu_to_be32(wr->key);
 	wqe->fr.va_hi = cpu_to_be32(mhp->ibmr.iova >> 32);
 	wqe->fr.va_lo_fbo = cpu_to_be32(mhp->ibmr.iova &
-- 
2.52.0

