Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290058;
	b=eF1fIngZe8s8VlKYCsVgh4FeDm7EuQe/F5Fq30kvsvjtA7AnzR2A/AuxGtpbDYBHUjCh
	 eKnTMlx/pfm5c+tH5eyq0XgnX9aLcoWpamOOLWqQMjm2QyJp3ugRF0VzHqJEMvVXdbv6C
	 5aBnXmfF7ZREffq25dQX0n4imYVMzP13QngEIr2B7xKR+nhG6maTCjJCib9NeWv4Z2uSU
	 GVKmftHx4NOE5hwJLiiUUvXM+xW15su4mIM1RdIRklTKWe/szKbYJhptHfwluV+/kewUK
	 TCoLotvnYfy14M/j5d8rD91M6BZ0qBHQVDr3I0bZp4AfVnSx+XknEirlR5tkwsoh0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290058;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yK0v3RbmSS46MoU+A3Pb9iqDGCOyQ/IHxNdl3XCbtMo=;
	b=kUtA8CEjqmlWBBx+Rqg0AEu6iMAaIKoUKpwXmSqyalUeuzvvn/OpHxVEIlREvEIz6X53
	 nlOAhviLnEQ6uyEZ90potlYs3789K+1WFFQYuqAI5wmy2VotFqRRmojM6u5DQFZAmfmlo
	 MhGiCrBTIM5RPY6tNq7KFPmPzboC1dYWMbDabovStvn8V/2FjYZiFfHjI2ZAt9x6s+j1h
	 dUiW3nYCXXk73zMMEro0u27IyRGrhgPz1m9X00AnZP1ABzdQyvsDPtmlTL6LukYYh2pj2
	 GlPMl6CDTHnLEEv52gzBS/AlJ5PYsO8rKNXf9zRUl9lAHFlfXTw2CFHPwrc2prfsJVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D24606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 09:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from t7qa4.blr.asicdesigners.com (t7qa4.blr.asicdesigners.com [10.193.80.218])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6B39RKSh028481;
	Thu, 3 Dec 2026 01:27:21 -0800
From: Showrya M N <showrya@chelsio.com>
To: jgg@ziepe.ca, leon@kernel.org
Cc: bharat@chelsio.com, linux-rdma@vger.kernel.org,
        Showrya M N <showrya@chelsio.com>
Subject: [PATCH] RDMA/cxgb4: program the upper 32 bits of the fast-reg MR length
Date: Thu,  3 Dec 2026 13:56:37 -0500
Message-ID: <20261203185637.27223-1-showrya@chelsio.com>
X-Mailer: git-send-email 2.52.0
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

Fixes: 8376b86de7d3 ("iw_cxgb4: Support the new memory registration API")
Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
Signed-off-by: Showrya M N <showrya@chelsio.com>
---
 drivers/infiniband/hw/cxgb4/qp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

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

