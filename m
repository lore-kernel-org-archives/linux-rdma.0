Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299837;
	b=WEIYWl13fyl7di2RZVUYx7A8GRvUGJ1c+ZVDd8msQ8raENdfDHXVoejQAMoQt1M8Sp/s
	 B5PyVrAXZjU6lrBM4novYrei3f1WBLIw0nffB9qr1x8z3vNxKixCZcpunWXFHbz/1amwx
	 uZ2cJoELwi/4X4asx3MMwVHH69k7AGzfLxAkjUEMqK99pDeS4Qyzs021YoEbTDUYNk5Mi
	 E8WVXKF2IhNI581sIVDgbpVv5P3dZK0BbZY48MRv35AV38supWdzADeGivSoSht/G5OPY
	 qvprgrxkM7H1TEqbZbGXOMrGBWtXnjJb4u4GyJMLBDZWICIkn0UF+RbUUzm67Db/h1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299837;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LjbZVXglEwYn39yezfPUXNCZfx2tvZxh4tIbEgmwOL0=;
	b=cZsuIhtLaqoo6EL5UhuqrIBgyvskolN5j+0TsaWAdgeP0vIx2EbMdRieriztWLi9M19+
	 r72zpDPWbceAsK1nK/oL3J8we6b/UbE5j4LG8Ihf18LFZNAqVxSH1hDB3jWprTx4yp6md
	 8HBbl7b7ZJGA541C3DqWnEDqVvfoYsTEWuiXXWEexC7ZaYsXvre177KhrOEGTeJW6V6rS
	 cMTZiIEFc+G7bSDtKRfwUmDhwDWrMPDOcaAqbGxBAR5aEqOa1L2mGLWW0wxzrJ+3ogPMN
	 hPX/Sq+DCK6lOHxl7b4xZJDG5IVxzPO4upS2E0XWWyji8uWiuXwP7gXszL4SBA98y7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41848606CE3D
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 12:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41848606CE3D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from t7qa4.blr.asicdesigners.com (t7qa4.blr.asicdesigners.com [10.193.80.218])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6B3CAVg3028617;
	Thu, 3 Dec 2026 04:10:31 -0800
From: Showrya M N <showrya@chelsio.com>
To: linux-rdma@vger.kernel.org
Cc: jgg@ziepe.ca, leon@kernel.org, Potnuri Bharat Teja <bharat@chelsio.com>,
        Showrya M N <showrya@chelsio.com>
Subject: [PATCH v2] RDMA/cxgb4: program the upper 32 bits of the fast-reg MR length
Date: Thu,  3 Dec 2026 16:40:18 -0500
Message-ID: <20261203214018.40717-1-showrya@chelsio.com>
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

Fixes: edd31551148c ("IB: Correct MR length field to be 64-bit")
Signed-off-by: Potnuri Bharat Teja <bharat@chelsio.com>
Signed-off-by: Showrya M N <showrya@chelsio.com>

---
v2:
- Fixes: point to edd31551148c, which widened ib_mr.length to u64;
  at 8376b86de7d3 the length was still 32 bits.
---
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

