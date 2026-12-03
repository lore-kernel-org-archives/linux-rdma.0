Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304062;
	b=cP/NMOfS+D4b29SxMg5YT17X8xmKZ2L4fapgKQ1Cg7pYeWydjOlQ88Ukla0ngEe9bjmY
	 u1XROU3Hz42R5MvyRmda9X/1jljwJAzR+OhYMYmwh5qPOiu189DxrAm7SsttjzWMnzNvD
	 74vKHB3PlCYpaz9Xkcgw/h9soM1xcxs4IgbXCOiJnDIj3ynoIHQBFmb+ojIi2NT5Jm9eB
	 A4thsVIP/Lm/chzuXrvVRjxm28rWHzXaBl/HKNQ2SIyfP1NXIGowZxolgvjkYFTlZQrbk
	 cDf+YNmWsQZPIQ5aEBG+x7B4fJ6hy8NoXNMzMUeB6dza4CiRr73i5zqKQA8VF77uT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304062;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Tb02S/uZQdVWkUIFa+zEkRzoXBwv5GY+VZ55bC7U4ss=;
	b=cBhqYyqSYpo11ukCeIgeofkbAx8hHXKgDspaNovKXY52IeV9EPZeG18ftEPNnNg1aHeT
	 SkQl1zbTxPSas78zljqdSYmvXoiM7YZZiwsECW6icNZ3KC2s3+prOxEBg84TgzJZi6ojT
	 QfZP2f6AuFhW2v0enflh/tC7nmdOCqw9xy20GI5KlA4rg2Cs5xsS3NGl8poEppTGRzOKf
	 5l2/XfEl5LmQl8q0Ylw2Xz/NtBYITnwQJGV6iY9ZJugadUSZlA88Y5VOTG5vJ3ntRwQtw
	 4KH6eOQ8o8GsM26IIQ0plD1p8/aqe68NIFHJ40L9+XflRjSGDXhVKj1PJumudLbydAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95CB606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from t7qa4.blr.asicdesigners.com (t7qa4.blr.asicdesigners.com [10.193.80.218])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6B3DKtor028671;
	Thu, 3 Dec 2026 05:20:55 -0800
From: Showrya M N <showrya@chelsio.com>
To: linux-rdma@vger.kernel.org
Cc: jgg@ziepe.ca, leon@kernel.org, Potnuri Bharat Teja <bharat@chelsio.com>,
        Showrya M N <showrya@chelsio.com>
Subject: [PATCH v4] RDMA/cxgb4: fix the length of large fast-reg MRs
Date: Thu,  3 Dec 2026 17:50:44 -0500
Message-ID: <20261203225044.18030-1-showrya@chelsio.com>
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
Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
Signed-off-by: Showrya M N <showrya@chelsio.com>
---
Changes v3 -> v4:
- Drop Fixes: 2550a88d956f; fast-reg MRs could only reach 4GB/8GB
  once ib_mr.length became u64 in edd31551148c, which is already
  cited (sashiko review).

Changes v2 -> v3:
- Also apply the T4/T5 8GB MR limit (mr_exceeds_hw_limits()) to
  fast-reg MRs in c4iw_map_mr_sg(); until now only user MRs were
  checked (sashiko review).
- Update the subject accordingly.

Changes v1 -> v2:
- Fixes: point to edd31551148c, which widened ib_mr.length to u64;
  at 8376b86de7d3 the length was still 32 bits. (sashiko review)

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

