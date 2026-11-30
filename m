Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031222;
	b=hLLaYmazDaX2+RQbveVFZuVZq3vZgDaChakxQ1mCiRa/l3Ts97mXqAbk3jG9Llec/fs3
	 ++P+PnexdbShbKFh3yxKDSihSXfRvOTBcaiC5NfAskeqXr9DOC+qVCMFC6W+XseHRvXWE
	 7O/GTO1Mf8Wv3hqTbbuq+vpF1zpIy6dfc6xgWikkv/wRPODdsNNbG2Tuz8L/V/KVH93ln
	 FM5DnTXG+2ntJMKhDpGNEcgQUUGugsO5qxv/4nAwhCvSwYPeYgXnMn0mEDi1R40xCOzgU
	 Vke9gESs+NLETx1BephJe3xyTRQnfyGerhsOyUIIHBim60iBca1AX6rbPHY8jLwjhTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031222;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=CzFvoTlvgIgBdM6SORSqDP3jUfKD+7qMi4KqIU5dM+w=;
	b=Ad9DTApg3PATqcNKq/wchwbXkHeqbt9Z1IYzr4CP5c4cqqzjiimNMTQmJkGNOTnca5ri
	 mLIU89462qipJWBO6ghsAJLe2eOHX1kLUiwOcIfcXf5a1AqDf4ZhfPwqGXsAZNAmmsih0
	 LhaW2y3KejfRI25Ge+ua9LVE5AkzCb1y1YrmdU5Q8OcchgzoRcefDTS9um9i7NzmryyGK
	 UHFnrUOYK7AVehdEqnDuZgeb3vlG72KN5+coJBXiG0I9PaWOp+3m5yjLIyJh9QnJWcfgp
	 Nv47zzniELaB2UbIJPGKy2yZEF9y2qkR99ciZYhiiKD0EK+drI37pKQBO3hjx/w+Ljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WYvSiuIu;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD328606A680
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD328606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WYvSiuIu
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so5780840a91.1
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031219; x=1796636019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CzFvoTlvgIgBdM6SORSqDP3jUfKD+7qMi4KqIU5dM+w=;
        b=FfEFKvKSPM1Ij1sC8YDmcvcuoKZfXAPqRvilvB5TZGKrXWgu27Fp1a8wj/WlX10LaU
         W03hyh7GWvpL2jyVcX0+VHGFh7C6H+AhjacPbK0iuREIxcb+GCb3sv+AmJ1Ga6t0a2rI
         J+eue5tpDhKEtTIy1WdUr0f8ZURchYaW7EIOXfGFydX0hVAza3E63iXlAdewFUgeCtRA
         grwmrZ+61Vxz2KxXzEc51HTrmTBxNArfIN1uQ8amESLaFyJCSMRtuiG+q50/TmzDmqIH
         fZYe2R3SKhCBERGhVzTuISJkq7yZVkBQGQeWaJUBPwJeNTJaBPtQ9xuAV9Cyxc0JT1qK
         oakQ==
X-Gm-Message-State: APuU4Z/k3U/WRG1aR8quQfRxA7QByfdSm0QCEBHPWehu0W7SHBwCTDQi
	fHg4MB2OF55Jgt4AgvKW12WxnJKD9W7Mjtjdc1uvk0hl/wHyMHFUOcZ6oUC077lz6q0rUCD1j4h
	BqTi/MwKeDR4qZMeUeEpX0JHMQMPU1/Mydj7/C5pGGkthmtvxti1TR2WR8Vi7QU2Z5r+Yd2QFca
	GE5ZE3niKgUD9FkphH+mJdpXmvJkhJyg4XRFnW8ilFcRVrHOsqjoSOSYA/emxYAuk7LrOKBCi9J
	RkykrZjkS1m3rXXI/pp
X-Gm-Gg: AZFdTZfdR69lF7nDyHSLQzkEZoIL3np+aMOy8MWY8EpjeO+F6kQ9IYFS4HvoaSaqRpy
	PcPWctQh++rbqfYo/1rPeL63WanShf31fMNUX0cYs3BViBefuMV0zcVSh4BmvjcvYDnh14ntslB
	qkRwZrZK4lrO4+03iGVZkuZuDuWEN+8xetUR8SZjnaC8bQKE6qqLxYYGcOEu7lEKKoNQMoN4oDv
	H+csFG/JCi0MfgGxOGH8Cgfsv8LLhq+0neJvkSWi49zkro90QbJVTTTQVrlY1siBumjdkpjMt8S
	EeXdwnqpnpYoW4xYjzCtKV1GQas+0D9E80XHtbv1P6rOHB9o8OsOu2qC7M4r2juUytHax2N+ozy
	/gLOaqFFT106Ao11K6bKJWwLYDsfWfSo4LxxBRLH+LBWj0G61lMBHVwZS/kXLuRsAYbEvl1of+T
	qN6LlDrWlS2tHNpc4BF5usaFQ0D9dfbEfRDaBB+aw=
X-Received: by 2002:a17:90b:2e4b:b0:3b3:886d:621 with SMTP id 98e67ed59e1d1-3b41c9e52bamr32363748a91.34.1796031218951;
        Mon, 30 Nov 2026 01:33:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ff6612esm7618143a91.2.2026.11.30.01.33.38
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:33:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-16bc6f3fdb1so6937236c88.0
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796031217; x=1796636017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzFvoTlvgIgBdM6SORSqDP3jUfKD+7qMi4KqIU5dM+w=;
        b=WYvSiuIulPBYZ1TOY1KZKHBYIFMv4WAEUirsKTWhm77pGP5lCwwrxKFyL+o/OxipD6
         wk4JVOP8Q/esTzr0WcEkjAgryPXVzy+18lWfm++ewo0elKgO1lQh0Uzim0//8dMPo8MK
         QKTqPf+K6IAGDORRLhRP6iFA5tGErniVwLOAQ=
X-Received: by 2002:a05:7022:5e09:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5567c13a5mr29402385c88.4.1796031217072;
        Mon, 30 Nov 2026 01:33:37 -0800 (PST)
X-Received: by 2002:a05:7022:5e09:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5567c13a5mr29402363c88.4.1796031216326;
        Mon, 30 Nov 2026 01:33:36 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm124488288c88.9.2026.11.30.01.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:36 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next v2 4/4] RDMA/bnxt_re: Allow user library to request STATIC WQE mode per-QP
Date: Mon, 30 Nov 2026 06:53:44 -0800
Message-Id: <20261130145344.322857-5-selvin.xavier@broadcom.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261130145344.322857-1-selvin.xavier@broadcom.com>
References: <20261130145344.322857-1-selvin.xavier@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>

Allow the provider library to explicitly request STATIC WQE mode at
creation through a new wqe_mode field in the create-QP request,
gated by a comp_mask flag. This lets applications that create QP
directly to use fixed-size WQEs. The SQ is sized from the application
provided slot count and PSN/MSN sizing follows the
selected mode.

STATIC mode is rejected if the device reports fewer SGEs than the
fixed STATIC WQE size. On non-P5/P7 chips the 128 WQEs reserved for HW
are kept. In variable WQE mode, sq_slots must be a multiple of 256.

Signed-off-by: Kashyap Desai <kashyap.desai@broadcom.com>
Signed-off-by: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
---
 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 122 +++++++++++++++++------
 include/uapi/rdma/bnxt_re-abi.h          |   9 ++
 2 files changed, 102 insertions(+), 29 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index 92d8995b5895..ac7db219bfc1 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -1163,6 +1163,7 @@ static int bnxt_re_get_psn_bytes(struct bnxt_re_dev *rdev,
 				 struct bnxt_re_qp_req *ureq,
 				 bool fixed_que_attr)
 {
+	bool is_static = qplib_qp->wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC;
 	bool msn_tbl = rdev->dev_attr &&
 		       _is_host_msn_table(rdev->dev_attr->dev_cap_flags2);
 	int psn_sz, psn_nume;
@@ -1174,13 +1175,15 @@ static int bnxt_re_get_psn_bytes(struct bnxt_re_dev *rdev,
 					sizeof(struct sq_psn_search_ext) :
 					sizeof(struct sq_psn_search);
 
-	if (fixed_que_attr)
+	/* Fixed-attribute variable-WQE QPs get the PSN count from userspace */
+	if (fixed_que_attr && !is_static)
 		return ureq->sq_npsn * psn_sz;
 
-	if (cntx && bnxt_re_is_var_size_supported(rdev, cntx))
-		psn_nume = ureq->sq_slots;
-	else if (qplib_qp->wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC)
+	/* STATIC mode matches msn_tbl_sz in bnxt_re_qp_calculate_msn_psn_size() */
+	if (is_static)
 		psn_nume = qplib_qp->sq.max_wqe;
+	else if (cntx && bnxt_re_is_var_size_supported(rdev, cntx))
+		psn_nume = ureq->sq_slots;
 	else
 		psn_nume = (qplib_qp->sq.max_wqe * qplib_qp->sq.wqe_size) /
 			   sizeof(struct bnxt_qplib_sge);
@@ -1366,8 +1369,8 @@ static void bnxt_re_set_hwq_pg_sz_lvl(struct bnxt_qplib_hwq *hwq, u8 pg_sz_sft,
 static int bnxt_re_setup_qp_hwqs(struct bnxt_re_qp *qp, bool fixed_que_attr)
 {
 	struct bnxt_qplib_res *res = &qp->rdev->qplib_res;
-	struct bnxt_qplib_hwq_attr hwq_attr = {};
 	struct bnxt_qplib_qp *qplib_qp = &qp->qplib_qp;
+	struct bnxt_qplib_hwq_attr hwq_attr = {};
 	struct bnxt_qplib_q *sq = &qplib_qp->sq;
 	struct bnxt_qplib_q *rq = &qplib_qp->rq;
 	u8 wqe_mode = qplib_qp->wqe_mode;
@@ -1378,7 +1381,8 @@ static int bnxt_re_setup_qp_hwqs(struct bnxt_re_qp *qp, bool fixed_que_attr)
 	hwq_attr.stride = bnxt_qplib_get_stride();
 	hwq_attr.aux_stride = qplib_qp->psn_sz;
 	hwq_attr.type = HWQ_TYPE_QUEUE;
-	if (!fixed_que_attr) {
+	/* STATIC mode (also for fixed-attribute QPs) is sized from max_wqe */
+	if (!fixed_que_attr || wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC) {
 		hwq_attr.depth = bnxt_qplib_get_depth(sq, wqe_mode, true);
 		if (qplib_qp->psn_sz)
 			hwq_attr.aux_depth = qplib_qp->is_host_msn_tbl ?
@@ -1509,6 +1513,7 @@ static int bnxt_re_init_rq_attr(struct bnxt_re_qp *qp,
 	struct bnxt_qplib_qp *qplqp;
 	struct bnxt_re_dev *rdev;
 	struct bnxt_qplib_q *rq;
+	u32 max_sge;
 
 	rdev = qp->rdev;
 	qplqp = &qp->qplib_qp;
@@ -1522,12 +1527,16 @@ static int bnxt_re_init_rq_attr(struct bnxt_re_qp *qp,
 		qplqp->srq = &srq->qplib_srq;
 		rq->max_wqe = 0;
 	} else {
-		rq->max_sge = init_attr->cap.max_recv_sge;
-		if (rq->max_sge > dev_attr->max_qp_sges)
-			rq->max_sge = dev_attr->max_qp_sges;
+		/* Explicitly requested STATIC mode WQEs are fixed at
+		 * BNXT_STATIC_MAX_SGE SGEs. Legacy QPs keep their geometry.
+		 */
+		max_sge = dev_attr->max_qp_sges;
+		if (fixed_que_attr && qplqp->wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC)
+			max_sge = min_t(u32, max_sge, BNXT_STATIC_MAX_SGE);
+		rq->max_sge = min_t(u32, init_attr->cap.max_recv_sge, max_sge);
 		init_attr->cap.max_recv_sge = rq->max_sge;
 		rq->wqe_size = bnxt_re_setup_rwqe_size(qplqp, rq->max_sge,
-						       dev_attr->max_qp_sges);
+						       max_sge);
 		if (!fixed_que_attr) {
 			/* Allocate 1 more than what's provided so posting max doesn't
 			 * mean empty.
@@ -1576,6 +1585,7 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_qp *qp,
 	struct bnxt_re_dev *rdev;
 	struct bnxt_qplib_q *sq;
 	int diff = 0;
+	u32 max_sge;
 	int rc;
 
 	rdev = qp->rdev;
@@ -1589,8 +1599,11 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_qp *qp,
 		sq->max_sw_wqe = ureq->sq_slots;
 		sq->wqe_size = sizeof(struct sq_sge);
 	} else {
-		if (sq->max_sge > dev_attr->max_qp_sges) {
-			sq->max_sge = dev_attr->max_qp_sges;
+		max_sge = dev_attr->max_qp_sges;
+		if (fixed_que_attr && qplqp->wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC)
+			max_sge = min_t(u32, max_sge, BNXT_STATIC_MAX_SGE);
+		if (sq->max_sge > max_sge) {
+			sq->max_sge = max_sge;
 			init_attr->cap.max_send_sge = sq->max_sge;
 		}
 
@@ -1598,17 +1611,24 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_qp *qp,
 		if (rc)
 			return rc;
 
-		/* Allocate 128 + 1 more than what's provided */
-		if (qplqp->wqe_mode != BNXT_QPLIB_WQE_MODE_VARIABLE)
-			diff = BNXT_QPLIB_RESERVED_QP_WRS;
-		sq->max_wqe = bnxt_re_init_depth(
-			init_attr->cap.max_send_wr + diff + 1,
-			dev_attr->max_qp_wqes + diff + 1, uctx);
-		if (qplqp->wqe_mode == BNXT_QPLIB_WQE_MODE_VARIABLE)
-			sq->max_sw_wqe = bnxt_qplib_get_depth(sq, qplqp->wqe_mode, true);
-		else
+		if (uctx && fixed_que_attr) {
+			sq->max_wqe = ((u64)ureq->sq_slots * bnxt_qplib_get_stride()) /
+				       sq->wqe_size;
+			/* Bound the depth by the device limit */
+			if (!sq->max_wqe || sq->max_wqe > dev_attr->max_qp_wqes + 1)
+				return -EINVAL;
 			sq->max_sw_wqe = sq->max_wqe;
-
+		} else {
+			/* Allocate 128 + 1 more than what's provided */
+			if (qplqp->wqe_mode != BNXT_QPLIB_WQE_MODE_VARIABLE)
+				diff = BNXT_QPLIB_RESERVED_QP_WRS;
+			sq->max_wqe = bnxt_re_init_depth(init_attr->cap.max_send_wr + diff + 1,
+							 dev_attr->max_qp_wqes + diff + 1, uctx);
+			if (qplqp->wqe_mode == BNXT_QPLIB_WQE_MODE_VARIABLE)
+				sq->max_sw_wqe = bnxt_qplib_get_depth(sq, qplqp->wqe_mode, true);
+			else
+				sq->max_sw_wqe = sq->max_wqe;
+		}
 	}
 	if (!fixed_que_attr) {
 		sq->q_full_delta = diff + 1;
@@ -1618,6 +1638,12 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_qp *qp,
 		 * unexpected Queue full condition
 		 */
 		qplqp->sq.q_full_delta -= 1;
+	} else if (qplqp->wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC &&
+		   !bnxt_qplib_is_chip_gen_p5_p7(rdev->chip_ctx)) {
+		/* Legacy chips need 128 WQEs reserved for HW (8916) */
+		if (sq->max_wqe <= BNXT_QPLIB_RESERVED_QP_WRS)
+			return -EINVAL;
+		sq->q_full_delta = BNXT_QPLIB_RESERVED_QP_WRS;
 	} else {
 		sq->q_full_delta = 0;
 	}
@@ -1699,7 +1725,7 @@ static void bnxt_re_qp_calculate_msn_psn_size(struct bnxt_re_qp *qp,
 
 	/* Update msn tbl size */
 	if (qplib_qp->is_host_msn_tbl && qplib_qp->psn_sz) {
-		if (!fixed_que_attr) {
+		if (!fixed_que_attr || wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC) {
 			if (wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC)
 				qplib_qp->msn_tbl_sz =
 					roundup_pow_of_two(bnxt_qplib_set_sq_size(sq, wqe_mode));
@@ -1726,6 +1752,7 @@ static int bnxt_re_init_qp_attr(struct bnxt_re_qp *qp, struct bnxt_re_pd *pd,
 	struct bnxt_qplib_qp *qplqp;
 	struct bnxt_re_dev *rdev;
 	struct bnxt_re_cq *cq;
+	bool static_req = false;
 	int rc = 0, qptype;
 
 	rdev = qp->rdev;
@@ -1743,15 +1770,51 @@ static int bnxt_re_init_qp_attr(struct bnxt_re_qp *qp, struct bnxt_re_pd *pd,
 		return qptype;
 	qplqp->type = (u8)qptype;
 	qplqp->wqe_mode = bnxt_re_is_var_size_supported(rdev, uctx);
+
+	if (uctx && (ureq->comp_mask & BNXT_RE_QP_REQ_MASK_WQE_MODE)) {
+		switch (ureq->wqe_mode) {
+		case BNXT_RE_QP_REQ_WQE_MODE_DEFAULT:
+			break;
+		case BNXT_RE_QP_REQ_WQE_MODE_VARIABLE:
+			if (!bnxt_re_is_var_size_supported(rdev, uctx))
+				return -EOPNOTSUPP;
+			qplqp->wqe_mode = BNXT_QPLIB_WQE_MODE_VARIABLE;
+			break;
+		case BNXT_RE_QP_REQ_WQE_MODE_STATIC:
+			if (!fixed_que_attr)
+				return -EINVAL;
+			/* STATIC WQEs always use BNXT_STATIC_MAX_SGE SGEs */
+			if (dev_attr->max_qp_sges < BNXT_STATIC_MAX_SGE)
+				return -EOPNOTSUPP;
+			qplqp->wqe_mode = BNXT_QPLIB_WQE_MODE_STATIC;
+			static_req = true;
+			break;
+		default:
+			return -EINVAL;
+		}
+	}
 	if (uctx && qplqp->wqe_mode == BNXT_QPLIB_WQE_MODE_VARIABLE &&
-	    (!ureq->sq_slots || ureq->sq_slots > BNXT_RE_MAX_SQ_SLOTS))
+	    (!ureq->sq_slots || ureq->sq_slots > BNXT_RE_MAX_SQ_SLOTS ||
+	     !IS_ALIGNED(ureq->sq_slots, BNXT_VAR_MAX_SLOT_ALIGN)))
 		return -EINVAL;
 	if (fixed_que_attr) {
-		if (qplqp->wqe_mode != BNXT_QPLIB_WQE_MODE_VARIABLE)
+		if (qplqp->wqe_mode == BNXT_QPLIB_WQE_MODE_VARIABLE) {
+			if (!ureq->sq_npsn ||
+			    ureq->sq_npsn > roundup_pow_of_two(ureq->sq_slots / 2))
+				return -EINVAL;
+		} else if (!static_req) {
+			/* STATIC must be requested explicitly, not implied */
 			return -EOPNOTSUPP;
-		if (!ureq->sq_npsn ||
-		    ureq->sq_npsn > roundup_pow_of_two(ureq->sq_slots / 2))
-			return -EINVAL;
+		} else {
+			/* sq_slots must hold a whole number of static WQEs */
+			u32 slots_per_wqe = bnxt_re_get_swqe_size(BNXT_STATIC_MAX_SGE) /
+					    bnxt_qplib_get_stride();
+
+			if (!ureq->sq_slots ||
+			    ureq->sq_slots > BNXT_RE_MAX_SQ_SLOTS ||
+			    ureq->sq_slots % slots_per_wqe)
+				return -EINVAL;
+		}
 	}
 	qplqp->dev_cap_flags = dev_attr->dev_cap_flags;
 	qplqp->cctx = rdev->chip_ctx;
@@ -1955,7 +2018,8 @@ int bnxt_re_create_qp(struct ib_qp *ib_qp, struct ib_qp_init_attr *qp_init_attr,
 	uctx = rdma_udata_to_drv_context(udata, struct bnxt_re_ucontext, ib_uctx);
 	if (udata) {
 		rc = ib_copy_validate_udata_in_cm(udata, ureq, qp_handle,
-						  BNXT_RE_QP_REQ_MASK_FIXED_QUE_ATTR);
+						  BNXT_RE_QP_REQ_MASK_FIXED_QUE_ATTR |
+						  BNXT_RE_QP_REQ_MASK_WQE_MODE);
 		if (rc)
 			return rc;
 
diff --git a/include/uapi/rdma/bnxt_re-abi.h b/include/uapi/rdma/bnxt_re-abi.h
index 15ed2a51f8f1..79d458ed3af5 100644
--- a/include/uapi/rdma/bnxt_re-abi.h
+++ b/include/uapi/rdma/bnxt_re-abi.h
@@ -128,6 +128,13 @@ struct bnxt_re_resize_cq_req {
 
 enum bnxt_re_qp_mask {
 	BNXT_RE_QP_REQ_MASK_FIXED_QUE_ATTR = 0x1,
+	BNXT_RE_QP_REQ_MASK_WQE_MODE = 0x2,
+};
+
+enum bnxt_re_qp_req_wqe_mode {
+	BNXT_RE_QP_REQ_WQE_MODE_DEFAULT = 0x0,
+	BNXT_RE_QP_REQ_WQE_MODE_VARIABLE = 0x1,
+	BNXT_RE_QP_REQ_WQE_MODE_STATIC = 0x2,
 };
 
 struct bnxt_re_qp_req {
@@ -137,6 +144,8 @@ struct bnxt_re_qp_req {
 	__aligned_u64 comp_mask;
 	__u32 sq_slots;
 	__u32 sq_npsn;
+	__u32 wqe_mode;
+	__u32 rsvd0;
 };
 
 enum bnxt_re_create_qp_attrs {
-- 
2.39.3

