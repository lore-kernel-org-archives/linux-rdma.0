Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975261;
	b=nOIvOaP6jNDfRoS2tx45wD55m/Ep4LQz+ONHiygS+pGQZxDgOxh65pAsPHqw+XPw7xNF
	 DNc0kYDp2LzSZMLDomMmcVILf+7fS7g+0hBmYwgJlyzOmfeJ63Iq1rvXNZ5Ae1B69xvNn
	 EGmRYU7dTGhJCiTwRmoB81IEwC1lT4QUgItG73jip5zPviPfegwMHmE4zEibIZlUoKNK2
	 wvrg8unWQEA+z+jrfbQ0O4o1jn9Y+bu4ZyMOA9fH1wirvnVjeGZ2Udtd5xzAH86LMpikE
	 xsr7e3wMnhrM+AsLR1oyuOnyJ7dP2elzYmkPpecjqsGNKUAcbcTQnMLFpNOYnUu4t0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975261;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ivYHwXTw8x+3HpTs7wDGoGA9onLPA/625jt9COi4/bk=;
	b=tsMtsBFtErKbeHYliWKKDnCL78HTwFbej1FE9KpdfUT1r57Z56Pf7lUfSDXkciNdvA90
	 1gXD46DNag505UJ+k6clLXa2q1fteTK+rLw3zoGbTfJBUPNhAq7dYMM7CB5jU/gaCZtyZ
	 RkHdmm1ySHdA2KhANRfieIHe/ABrwii8AVWf7htSJcFvBOOZSjS6oRxmKi79t8ycX4avA
	 R/cR+VivjPGmBqx37bpHLcu2ISaU9uyubGQuPNYZ1mZgmLcRBKyRPKGHloki7WoSv/IN7
	 YPCc0mFGQVNyAg/mE5bkpzIAYfdLfNKPt7OSOh0IYL1XaFPd+oHFXXJqcZq1hc3V4hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dwCZPypi;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649AE606A68F
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 18:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649AE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dwCZPypi
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b413997581so6775479a91.2
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 10:00:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975258; x=1796580058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivYHwXTw8x+3HpTs7wDGoGA9onLPA/625jt9COi4/bk=;
        b=nm/HlSf7uvd2eUppuX6+nxpFH0vzzEJly47MuxUGT1+Q+CIn4qGsSR53+NTnXf31VT
         cRvXPO/6EWJo1gYX8ClUEFHT7eXmuj6oVOUH0F/fU8siAPCnndu+/I+3uVce2tIpYAZr
         nRvNNBGMFnPqqBWlE410nw7AOQa66AUIj5RJmD/09x0mlaa6mQIqC+td+HJaar5ZJDAj
         /1LtKM/jsUGAz9w+/ZUu+kbcW1/SJePll90hMAMgMbtHwNgp5/6EKwGU1ErRD1jyUB20
         kibQ11PdR23wc+9jXw7CaOLL8MoFuvgY6pTNgujI6dL3wZrqhrlyQJhDXQ8xMfRNXNcl
         DaHw==
X-Gm-Message-State: APuU4Z/dygDSRWfkSFWVEhTz1m8ml9uW6n/h5hn4VupAwIVcOqIeppat
	6hUT4BYn6P7P+heUNLmhP+F8FVFX3KSwoco6grokhIJNwsPAtUFxW3PDGHs5NGgiM7RkCFmIfyy
	pUsrf7Zn69nthLYVoZzDZ/GnKLwKwqdgowXt26+YrmFdN0jFoNhFXJqdb1oIj60q1MHz5wW9ccA
	cEvepYZDXvzbPDBriKmc3DL4W9xK7NlSePswvUYmszs2qZx1XDBziK386Z7/Ilx1BeUB7O6dqbT
	Z5qHhI4KaWJqpX6Qw==
X-Gm-Gg: AZFdTZcek44MYInxEVgoSe7jKeBdHL+jAdQxx3nsujU3mVqeQ5Uf71/ggay7q4nsDi0
	zpZoCPZ3Gy+4iOY37UDT8n9Tb3+nLLt6c3HQpo8KJaYbFC3ACPGio4oswlqKIbBOzsn1Cdy/3jW
	sj4kXKCg6g7FQWh6cfoOi696fOMHQo7Go+NPlNO1xHGkceSEsM9roLpeTC8I2zFg6uCDEu0tGOU
	HqDMUcMyR6eR65/Ag7ZdsEn5wyDlUS3o/Xum3L1l54EnDOXuTRhMdFx4hNdm4qVPI2WEBQddvgG
	8IYEjk75aZnkAoP7aI+9f2+SlOtJvsL/V3vuDm4Su6aWFWVgYS2JfaKM+8NrfPBox+26K/tE93h
	DAwcv24g2f5gB2QZmJky/1jAFM4yr2JvmbVI1npdNSGlOUr6wyOcnqqsglXQUxi4mEmpLXi3PJP
	C9Z6cMo+XKryeEqd6jnTYsQkZO2gDNK5Sq5UeaHGc=
X-Received: by 2002:a17:90b:390b:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b41c7b6994mr28913317a91.2.1795975257629;
        Sun, 29 Nov 2026 10:00:57 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4d00c6137sm12167598a91.5.2026.11.29.10.00.57
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 10:00:57 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so1747407eec.0
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 10:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795975256; x=1796580056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ivYHwXTw8x+3HpTs7wDGoGA9onLPA/625jt9COi4/bk=;
        b=dwCZPypiaSp3KSTHLpAZgcZRmhKd54g7Cm21a+Dl8DGdOwAPaEGt1e6mTXiIzydv/E
         FhwOi4LUbTvKj8tGcL70ovS+8/VKKK2X1shnWt1N7EHodZ6qlmosEQqnagSdV8KYNRRy
         kG4L5kMMzVa3rmObXcuuy3o0QFrksxZRBuy2I=
X-Received: by 2002:a05:7300:c8cc:b0:386:6116:c389 with SMTP id 5a478bee46e88-3866116c625mr25655416eec.15.1795975255397;
        Sun, 29 Nov 2026 10:00:55 -0800 (PST)
X-Received: by 2002:a05:7300:c8cc:b0:386:6116:c389 with SMTP id 5a478bee46e88-3866116c625mr25655363eec.15.1795975254355;
        Sun, 29 Nov 2026 10:00:54 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm80559650eec.19.2026.11.29.10.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:00:53 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next 4/4] RDMA/bnxt_re: Allow user library to request STATIC WQE mode per-QP
Date: Sun, 29 Nov 2026 15:21:05 -0800
Message-Id: <20261129232105.358484-5-selvin.xavier@broadcom.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261129232105.358484-1-selvin.xavier@broadcom.com>
References: <20261129232105.358484-1-selvin.xavier@broadcom.com>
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

Signed-off-by: Kashyap Desai <kashyap.desai@broadcom.com>
Signed-off-by: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
---
 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 92 ++++++++++++++++++------
 include/uapi/rdma/bnxt_re-abi.h          |  9 +++
 2 files changed, 80 insertions(+), 21 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index 7d26d94ae8ea..cd4064682574 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -1168,6 +1168,7 @@ static int bnxt_re_get_psn_bytes(struct bnxt_re_dev *rdev,
 				 struct bnxt_re_qp_req *ureq,
 				 bool fixed_que_attr)
 {
+	bool is_static = qplib_qp->wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC;
 	bool msn_tbl = rdev->dev_attr &&
 		       _is_host_msn_table(rdev->dev_attr->dev_cap_flags2);
 	int psn_sz, psn_nume;
@@ -1179,13 +1180,15 @@ static int bnxt_re_get_psn_bytes(struct bnxt_re_dev *rdev,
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
+	else if (cntx)
+		psn_nume = ureq->sq_slots;
 	else
 		psn_nume = (qplib_qp->sq.max_wqe * qplib_qp->sq.wqe_size) /
 			   sizeof(struct bnxt_qplib_sge);
@@ -1371,8 +1374,8 @@ static void bnxt_re_set_hwq_pg_sz_lvl(struct bnxt_qplib_hwq *hwq, u8 pg_sz_sft,
 static int bnxt_re_setup_qp_hwqs(struct bnxt_re_qp *qp, bool fixed_que_attr)
 {
 	struct bnxt_qplib_res *res = &qp->rdev->qplib_res;
-	struct bnxt_qplib_hwq_attr hwq_attr = {};
 	struct bnxt_qplib_qp *qplib_qp = &qp->qplib_qp;
+	struct bnxt_qplib_hwq_attr hwq_attr = {};
 	struct bnxt_qplib_q *sq = &qplib_qp->sq;
 	struct bnxt_qplib_q *rq = &qplib_qp->rq;
 	u8 wqe_mode = qplib_qp->wqe_mode;
@@ -1383,7 +1386,8 @@ static int bnxt_re_setup_qp_hwqs(struct bnxt_re_qp *qp, bool fixed_que_attr)
 	hwq_attr.stride = bnxt_qplib_get_stride();
 	hwq_attr.aux_stride = qplib_qp->psn_sz;
 	hwq_attr.type = HWQ_TYPE_QUEUE;
-	if (!fixed_que_attr) {
+	/* STATIC mode (also for fixed-attribute QPs) is sized from max_wqe */
+	if (!fixed_que_attr || wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC) {
 		hwq_attr.depth = bnxt_qplib_get_depth(sq, wqe_mode, true);
 		if (qplib_qp->psn_sz)
 			hwq_attr.aux_depth = qplib_qp->is_host_msn_tbl ?
@@ -1603,16 +1607,23 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_qp *qp,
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
+			if (!sq->max_wqe || sq->max_wqe > dev_attr->max_qp_wqes)
+				return -EINVAL;
 			sq->max_sw_wqe = sq->max_wqe;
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
@@ -1704,7 +1715,7 @@ static void bnxt_re_qp_calculate_msn_psn_size(struct bnxt_re_qp *qp,
 
 	/* Update msn tbl size */
 	if (qplib_qp->is_host_msn_tbl && qplib_qp->psn_sz) {
-		if (!fixed_que_attr) {
+		if (!fixed_que_attr || wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC) {
 			if (wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC)
 				qplib_qp->msn_tbl_sz =
 					roundup_pow_of_two(bnxt_qplib_set_sq_size(sq, wqe_mode));
@@ -1731,6 +1742,7 @@ static int bnxt_re_init_qp_attr(struct bnxt_re_qp *qp, struct bnxt_re_pd *pd,
 	struct bnxt_qplib_qp *qplqp;
 	struct bnxt_re_dev *rdev;
 	struct bnxt_re_cq *cq;
+	bool static_req = false;
 	int rc = 0, qptype;
 
 	rdev = qp->rdev;
@@ -1748,15 +1760,52 @@ static int bnxt_re_init_qp_attr(struct bnxt_re_qp *qp, struct bnxt_re_pd *pd,
 		return qptype;
 	qplqp->type = (u8)qptype;
 	qplqp->wqe_mode = bnxt_re_is_var_size_supported(rdev, uctx);
+
+	if (uctx && (ureq->comp_mask & BNXT_RE_QP_REQ_MASK_WQE_MODE)) {
+		if (ureq->rsvd0)
+			return -EINVAL;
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
+			qplqp->wqe_mode = BNXT_QPLIB_WQE_MODE_STATIC;
+			static_req = true;
+			break;
+		default:
+			return -EINVAL;
+		}
+	}
 	if (uctx && qplqp->wqe_mode == BNXT_QPLIB_WQE_MODE_VARIABLE &&
 	    (!ureq->sq_slots || ureq->sq_slots > BNXT_RE_MAX_SQ_SLOTS))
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
+			/* sq_slots must hold a power-of-two number of static
+			 * WQEs, since the SQ depth is used as an index mask.
+			 */
+			u32 slots_per_wqe = bnxt_re_get_swqe_size(BNXT_STATIC_MAX_SGE) /
+					    bnxt_qplib_get_stride();
+
+			if (!ureq->sq_slots ||
+			    ureq->sq_slots > BNXT_RE_MAX_SQ_SLOTS ||
+			    ureq->sq_slots % slots_per_wqe ||
+			    !is_power_of_2(ureq->sq_slots / slots_per_wqe))
+				return -EINVAL;
+		}
 	}
 	qplqp->dev_cap_flags = dev_attr->dev_cap_flags;
 	qplqp->cctx = rdev->chip_ctx;
@@ -1960,7 +2009,8 @@ int bnxt_re_create_qp(struct ib_qp *ib_qp, struct ib_qp_init_attr *qp_init_attr,
 	uctx = rdma_udata_to_drv_context(udata, struct bnxt_re_ucontext, ib_uctx);
 	if (udata) {
 		rc = ib_copy_validate_udata_in_cm(udata, ureq, qp_handle,
-						  BNXT_RE_QP_REQ_MASK_FIXED_QUE_ATTR);
+						  BNXT_RE_QP_REQ_MASK_FIXED_QUE_ATTR |
+						  BNXT_RE_QP_REQ_MASK_WQE_MODE);
 		if (rc)
 			return rc;
 
diff --git a/include/uapi/rdma/bnxt_re-abi.h b/include/uapi/rdma/bnxt_re-abi.h
index 856a1b3036e9..719799ecd0e6 100644
--- a/include/uapi/rdma/bnxt_re-abi.h
+++ b/include/uapi/rdma/bnxt_re-abi.h
@@ -128,6 +128,13 @@ struct bnxt_re_resize_cq_req {
 
 enum bnxt_re_qp_mask {
 	BNXT_RE_QP_REQ_MASK_FIXED_QUE_ATTR = 0x1,
+	BNXT_RE_QP_REQ_MASK_WQE_MODE	    = 0x2,
+};
+
+enum bnxt_re_qp_req_wqe_mode {
+	BNXT_RE_QP_REQ_WQE_MODE_DEFAULT = 0x0,
+	BNXT_RE_QP_REQ_WQE_MODE_VARIABLE = 0x1,
+	BNXT_RE_QP_REQ_WQE_MODE_STATIC	 = 0x2,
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

