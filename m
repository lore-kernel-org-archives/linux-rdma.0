Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002413;
	b=gnSejbKEOxUPmwwJdEmst5jTfERBwjEUja9gmu6ijsQcSWlkeQqZC6JSDHVDO8O2i8np
	 nUkBwTJWLQRZhd9A/sA8b1yWQxbT5bYH4PPceFvUQZrl543fe9vfmOskRYsZH8pZtWJ7V
	 Qo9Eci8usKToT7aTKE30m1vcK73pNeM2pUbYqECbioKbJiRECfn5+dZy32c9U3WxYdgpF
	 dtyBsrkIdMbnweuuUnd5auBSZ/p+k6PsuQortOHgZ0E+CzglyiyMBE+u3MlRwAMJWG0+J
	 zehzVwqzelAkgAyGeKekrtSdhCHSwGa7Zo7MwWvN2OgQ8LCYEG2ifyKagCDb3FjHJ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bI7WOf6t4ietuqJws/y2uz2YqvalOmBp5vanpI8hJhA=;
	b=QaCerNfd6awAi1avHTH+ADXfM77w5A3EqqA0aRagmirn5760WfYGHn6FwNIiX/bCBGbw
	 rDvXw7awA4Te/7+XZtO8i6OxPOj0Z5vpypsd4Y5biKBKXVeptTzZIu0FKQJyw84fs/dMP
	 IILXNOAfooaWJXeMQ0vlf0ff4q5G3V2wWrA8iEE6zZH3TWhYhcH9YsiPmdFd7M6Dy2+8d
	 UO+PKiidPteo2owGTI66xXmopbt1mc30dQjMg0Sp+mpmVq06B8gCJy4+vPkfS4NzZH8kH
	 EoH2qLrbeDPgnOOly493jZfcCZGXmDlkuNUDppwDzq+x1dA2+KrSu3HH4bNWPnpbqXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A2a7WhOI;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F281E606A31C
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F281E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A2a7WhOI
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fcso15074485a.2
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 17:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796002412; x=1796607212; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bI7WOf6t4ietuqJws/y2uz2YqvalOmBp5vanpI8hJhA=;
        b=A2a7WhOI/xPtesXYCho2MZPpT6v4/QScAmbvoY5fEKWcFKSB4AUMxomexeY9bjOE3P
         yTObdU1ezh0hAVSnUnLyt5IKhSxYJ4TaeBigHMa0CqVP1+ttfnU7z2EoSQdORtpefUap
         Afza7FGsucxlVC6OjiD5cjVf5MEpu2q4scO8dc9W7q8in2MtbEQXkV46GrqD+n6TDBd5
         EiUKY93iFALWnYvuehoPBiyy3sFBoZHH3wnvFKPW34rERCQwwNTUe8zFCt0qPdNrboGV
         MV1gm5F2UUEPbR/EvQXzinc86SWpBwZwcKIgKQaOOWieXDS5XGXafh8XQFLg4r4Tv1AC
         EPzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002412; x=1796607212;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bI7WOf6t4ietuqJws/y2uz2YqvalOmBp5vanpI8hJhA=;
        b=qDXT4L4k5GsOvkCzJZJSD1rfg0hOTZOD/nV/N7rPMAYGYrsQNwz4Na8eVT6QtkASWd
         huB5/oIqAnTJpKxIwy50wUTf3xTvKEqSwBmrb6G2G+Iyr7UopEEehxZ1PscurnwsECPV
         NJMYUaVw92sipczz4XaEJapl9zH5QpAtc2A0n2ng187oSzOX612g1ZJlsORmjIz9gDTo
         esbhO+6k6nai2I4DasOU/OnVDwpfevjuDnUQYQN3BlCLzKV/wkq9T1reV2sdosb2qtDc
         c9mCXlGjs/cH84zVPPOEZsF0EdLpW44YkawShPSb+I1H0E2CuUFV8Psad/SfKrAZdXZR
         7FJA==
X-Gm-Message-State: APuU4Z+yWVc4zR4nL9ZNmT0Drr6VD329C7KNYSFKXneSs5lN6pA9bEe7
	OLk+pBv0XMIPGNYn7NXO6MTfmp0/um7Nfo+tWUAZLC/NHN1C/sz7/wCPEMkgSbZ1AdseEsXO7nL
	a51S0x5cmpA==
X-Received: from qkbe10-n1.prod.google.com ([2002:a05:620a:a40a:10b0:945:ebee:5f07])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4041:b0:93e:8c7a:bbf7
 with SMTP id af79cd13be357-949ba8239d3mr5997522085a.10.1796002411597; Sun, 29
 Nov 2026 17:33:31 -0800 (PST)
Date: Mon, 30 Nov 2026 01:33:04 +0000
In-Reply-To: <20261130013307.2848330-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130013307.2848330-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130013307.2848330-6-jmoroni@google.com>
Subject: [PATCH rdma-next 5/8] RDMA/irdma: Check user queue buffers against
 the queue size
From: Jacob Moroni <jmoroni@google.com>
To: tatyana.e.nikolova@intel.com, jgg@ziepe.ca, leon@kernel.org
Cc: linux-rdma@vger.kernel.org, jdz@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

In the legacy two-step approach, user space first registers the
memory for a QP/CQ/SRQ (giving the number of pages for each ring),
then creates the object (giving the ring size). The issue is that
the number of pages provided in step 1 and the ring size provided
in step 2 are never compared.

A user can therefore register a single page and create or resize a
queue of any size on top of it. The hardware then accesses memory past
the end of the registration, or PBLEs that belong to other
registrations.

Fix this by storing the page counts in the registration and rejecting
a queue that does not fit in them. rdma-core derives the page counts
from the same sizes, so it is not affected.

Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/verbs.c | 40 +++++++++++++++++++++++++++--
 drivers/infiniband/hw/irdma/verbs.h |  4 +++
 2 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index de727270ab87..3eb0d4c77c87 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -658,6 +658,16 @@ static void irdma_setup_virt_qp(struct irdma_device *iwdev,
 	}
 }
 
+/**
+ * irdma_wq_pages - Number of HW pages covered by a given ring size (in quanta)
+ * @quanta: ring size in quanta
+ */
+static u32 irdma_wq_pages(u32 quanta)
+{
+	return max(DIV_ROUND_UP(quanta * IRDMA_QP_WQE_MIN_SIZE,
+				IRDMA_HW_PAGE_SIZE), 1U);
+}
+
 /**
  * irdma_setup_umode_qp - setup sq and rq size in user mode qp
  * @ucontext: user context
@@ -677,6 +687,7 @@ static int irdma_setup_umode_qp(struct irdma_ucontext *ucontext,
 				struct uverbs_attr_bundle *attrs)
 {
 	struct irdma_qp_uk_init_info *ukinfo = &info->qp_uk_init_info;
+	struct irdma_qp_mr *qpmr;
 	u32 sq_quanta, rq_quanta;
 	unsigned long flags;
 	int ret;
@@ -720,6 +731,8 @@ static int irdma_setup_umode_qp(struct irdma_ucontext *ucontext,
 			(ukinfo->rq_depth - IRDMA_RQ_RSVD) >> ukinfo->rq_shift;
 		ukinfo->sq_size = ukinfo->sq_depth >> ukinfo->sq_shift;
 		ukinfo->rq_size = ukinfo->rq_depth >> ukinfo->rq_shift;
+		sq_quanta = ukinfo->sq_depth;
+		rq_quanta = ukinfo->rq_depth;
 	}
 
 	if (attrs && uverbs_attr_is_valid(attrs, UVERBS_ATTR_CREATE_QP_BUF_UMEM)) {
@@ -768,6 +781,11 @@ static int irdma_setup_umode_qp(struct irdma_ucontext *ucontext,
 		}
 	}
 
+	qpmr = &iwqp->iwpbl->qp_mr;
+	if (qpmr->sq_pages < irdma_wq_pages(sq_quanta) ||
+	    qpmr->rq_pages < irdma_wq_pages(rq_quanta))
+		return -EINVAL;
+
 	irdma_setup_virt_qp(iwdev, iwqp, info);
 
 	return 0;
@@ -2256,6 +2274,13 @@ static int irdma_resize_cq(struct ib_cq *ibcq, unsigned int entries,
 			return -ENOMEM;
 
 		cqmr_buf = &iwpbl_buf->cq_mr;
+		cqe_size = iwcq->sc_cq.cq_uk.avoid_mem_cflct ? 64 : 32;
+		if (cqmr_buf->cq_pages < DIV_ROUND_UP(info.cq_size * cqe_size,
+						      IRDMA_HW_PAGE_SIZE)) {
+			ret = -EINVAL;
+			goto error;
+		}
+
 		if (iwpbl_buf->pbl_allocated) {
 			info.virtual_map = true;
 			info.pbl_chunk_size = 1;
@@ -2454,6 +2479,7 @@ static int irdma_setup_umode_srq(struct irdma_device *iwdev,
 	struct irdma_srq_mr *srqmr;
 	struct irdma_pbl *iwpbl;
 	unsigned long flags;
+	u8 shift;
 	int ret;
 
 	iwsrq->user_mode = true;
@@ -2464,13 +2490,14 @@ static int irdma_setup_umode_srq(struct irdma_device *iwdev,
 	if (ret)
 		return ret;
 
+	irdma_get_wqe_shift(ukinfo->uk_attrs, ukinfo->max_srq_frag_cnt, 0,
+			    &shift);
+
 	if (attrs && uverbs_attr_is_valid(attrs, UVERBS_ATTR_CREATE_SRQ_BUF_UMEM)) {
 		struct irdma_mem_reg_req srq_req = {};
 		struct ib_umem *umem;
 		u32 total;
-		u8 shift;
 
-		irdma_get_wqe_shift(ukinfo->uk_attrs, ukinfo->max_srq_frag_cnt, 0, &shift);
 		srq_req.rq_pages =
 			DIV_ROUND_UP((ukinfo->srq_size << shift) * IRDMA_QP_WQE_MIN_SIZE,
 				     IRDMA_HW_PAGE_SIZE);
@@ -2508,6 +2535,8 @@ static int irdma_setup_umode_srq(struct irdma_device *iwdev,
 		iwsrq->iwpbl = iwpbl;
 	}
 	srqmr = &iwpbl->srq_mr;
+	if (srqmr->rq_pages < irdma_wq_pages(ukinfo->srq_size << shift))
+		return -EINVAL;
 
 	if (iwpbl->pbl_allocated) {
 		info->virtual_map = true;
@@ -2904,6 +2933,9 @@ static int irdma_setup_umode_cq(struct irdma_device *iwdev,
 	}
 
 	cqmr = &iwcq->iwpbl->cq_mr;
+	if (cqmr->cq_pages < DIV_ROUND_UP(ukinfo->cq_size * cqe_size,
+					  IRDMA_HW_PAGE_SIZE))
+		return -EINVAL;
 
 	if (rf->sc_dev.hw_attrs.uk_attrs.feature_flags &
 	    IRDMA_FEATURE_CQ_RESIZE) {
@@ -3307,6 +3339,8 @@ static int irdma_handle_q_mem(struct irdma_device *iwdev,
 	case IRDMA_MEMREG_TYPE_QP:
 		total = req->sq_pages + req->rq_pages;
 		hmc_p = &qpmr->sq_pbl;
+		qpmr->sq_pages = req->sq_pages;
+		qpmr->rq_pages = req->rq_pages;
 		qpmr->shadow = (dma_addr_t)arr[total];
 		/* Need to use physical address for RQ of QP
 		 * in case it is associated with SRQ.
@@ -3333,6 +3367,7 @@ static int irdma_handle_q_mem(struct irdma_device *iwdev,
 		break;
 	case IRDMA_MEMREG_TYPE_SRQ:
 		hmc_p = &srqmr->srq_pbl;
+		srqmr->rq_pages = req->rq_pages;
 		srqmr->shadow = (dma_addr_t)arr[req->rq_pages];
 		if (lvl)
 			ret = irdma_check_mem_contiguous(arr, req->rq_pages,
@@ -3345,6 +3380,7 @@ static int irdma_handle_q_mem(struct irdma_device *iwdev,
 	break;
 	case IRDMA_MEMREG_TYPE_CQ:
 		hmc_p = &cqmr->cq_pbl;
+		cqmr->cq_pages = req->cq_pages;
 
 		if (!(iwdev->rf->sc_dev.hw_attrs.uk_attrs.feature_flags &
 		      IRDMA_FEATURE_CQ_RESIZE))
diff --git a/drivers/infiniband/hw/irdma/verbs.h b/drivers/infiniband/hw/irdma/verbs.h
index 6f696a9cf107..a24cc75f1e04 100644
--- a/drivers/infiniband/hw/irdma/verbs.h
+++ b/drivers/infiniband/hw/irdma/verbs.h
@@ -65,11 +65,13 @@ struct irdma_hmc_pble {
 struct irdma_cq_mr {
 	struct irdma_hmc_pble cq_pbl;
 	dma_addr_t shadow;
+	u16 cq_pages;
 };
 
 struct irdma_srq_mr {
 	struct irdma_hmc_pble srq_pbl;
 	dma_addr_t shadow;
+	u16 rq_pages;
 };
 
 struct irdma_qp_mr {
@@ -78,6 +80,8 @@ struct irdma_qp_mr {
 	dma_addr_t shadow;
 	dma_addr_t rq_pa;
 	struct page *sq_page;
+	u16 sq_pages;
+	u16 rq_pages;
 };
 
 struct irdma_cq_buf {
-- 
2.56.1.839.g22a8290db9-goog

