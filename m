Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031216;
	b=M0C50NZsmaFO2LDTDk1puBzHAFRXNdh9SMofmDan6nNnGKIPA8f1qZjKHC3cAPbAnRj3
	 pBnvNF9rGFy+vOEgaq7pV9o3Nm/x6uW0evAD9G4O5xm3igCQtupv6v/9AFXb8/P0x9Pl5
	 kS71ScXNzjQJWxlWP9EntAqvKgA48eSdW0ScLsXazj6ysMrRse4vssTW/VjgGlYI6nHJC
	 n9/7gcM8Ki6XEBwcyK2yjr1pqf6hkPvJovMu4vZKvRowpnyGMJ0Yfg74ORNytH6ygX4uE
	 nM5MyvNgrr6OAeLCVHJ3nFOFXLYQUGGvMC1vtcLVgwUoIOkdfQv90Xnx3eJyIbnJIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031216;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=6n10gEE35IZrzrUCgjrCQsBlW1L6tjBhSi7/NYKZiB0=;
	b=wyLV8gR+G6DGDz9/Cvx6Tiv1GzuUuljYg5oWMmn6zpZfs9fuVAf2clMCVzCRsH3Xva6I
	 uNC8Tyd0cD1phxrdDQKNmWOvUWRHNy3Xz/SbWqgR4It2koqeh0B4oMxCqtj46yR2Zismn
	 /JLSf166BWGQ9aFHIVN6Gumzr7sMpg+A2uuNRtrWFo5KxhI1tHTKmV1woUuYXsTj66KT+
	 xNehhnhPrupaB4imLmMGXFmuMqYGMguAh/TC/jzQaCe12OoTz2P0mpI02g5NLFtv037Tx
	 2x5uYFJzh6JEmK0eyubn2tqO8fws8CJW2pTHpVstUn+XxAF25Ck3Kj2yL/w0o7QZ/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LnRbmPVk;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F376606A68E
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F376606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LnRbmPVk
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1237758a91.1
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031216; x=1796636016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6n10gEE35IZrzrUCgjrCQsBlW1L6tjBhSi7/NYKZiB0=;
        b=cWXk+jS96mwhv2WBzNfyC4INeZOws5GOJM00796Tqg3UorLFTeW3rZnX2hJsPrKZXP
         0XgOTreH0x2tEeQDHDpU7ZcsjSd5UU+O0AnNfjUhUNCktn3Bqw6pxPZkAdszf6GFqWM3
         eFoLkrE+SbLqOyTPkJcMvpU+ahVLJMhvsBMMRHPe8Ilzhdub1dIJgZVCAlfJ5p5HY8hx
         l8Ry/JjsJg6IdtyqZRql/79szsyyX1f1CBgKEj38CaLJSbg+zvwMaFHzA25lyZu7srpg
         NBI8Kl7VDf1bmNU12ucfey9PQAgNkxuXQmbtAeTXgVbaga0f3tCcXpMGx8yd72tBmgsb
         zwBw==
X-Gm-Message-State: APuU4Z+NM5A+CEunucQyPyxRoajahzZKs7TjP4W3270Gyp9pzNO6Tww0
	OBOio2nHqQzTtp+pu3zOH+GW6aYA/Ohw71IgUMVK+PP/DWEKWw63oV2X0Ff3Ca5m9O00KOiMqiF
	5/qEv0abh+46ZITeKzt3TsqYUfiwpWhNl8TcBk79ZBHTZGJMqgJtNMbQCbtL2if62d86Yd6RVtZ
	G/G8Q6/dQsalAsHBB2DFoH5i85it0d6jIY6aIndPXd/XJpILHW5QnO9G2YXg2OAkrDzPjVqxxxt
	SFznBg4DgDfVfY106X9
X-Gm-Gg: AZFdTZf7UeDXqx/FRBmc0Ob3mPz/cMgYmsBVwCWJxrzNcTQeCb/2acQkUPE8nnRl87j
	aINXdIKlAEH+D+mGpE+aENzEC/SFSeI2xBMNuAOX7SD68nYBmMegS85CS2wXcRnX9sLWASg5YJv
	AJNe/WWayA7qWZjOmJw4t7a4F+G6NrS9aPKo97ShFoFi5mMrnVhKGYPSLiVGq1Tj+W3D+pQZIht
	RCttq7CD5+K0/0alpLaB/h1Kz4E5+5urijjlWjMwEBZifdpDY6UXBCucTImPCLcg01wMScGkWq2
	iwRhDymx4h6S6lL1yn8pkREC8rseKwijefEyLg35OqAdIHoLgW+V60SIwDxmP9KgGMbSBU4XbaK
	UowPMVkvK2QT6WqDlPwLFETbC0QDc4gA17T9jX7XjkCOh61V3vmRBUIPZGzTixnwGxDh9jizHRa
	32WxI0ygn2ax/UVQrg/mJ03kZH0crHtas4x6GF
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr32018919a91.29.1796031215526;
        Mon, 30 Nov 2026 01:33:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffe5f2csm9248174a91.2.2026.11.30.01.33.34
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:33:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so12005464c88.0
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796031213; x=1796636013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6n10gEE35IZrzrUCgjrCQsBlW1L6tjBhSi7/NYKZiB0=;
        b=LnRbmPVkgpxz+9LEMkhNapHRZchq3uAlp3/icyqC6Xvr8tfHoymUICWkpdiGUhB/Z2
         YKmjljC5gZfWSSXEFTt8zMqltPTb1ATzpUrSdG2uv3xpKuVpmDHNWGypPnHjhvA4ycq1
         AvTMpg6V4UMDVXBrcQoY7TMimIRbwCqFJQZjI=
X-Received: by 2002:a05:701b:4546:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5a9e00254mr4871803c88.6.1796031213494;
        Mon, 30 Nov 2026 01:33:33 -0800 (PST)
X-Received: by 2002:a05:701b:4546:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5a9e00254mr4871778c88.6.1796031212872;
        Mon, 30 Nov 2026 01:33:32 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm124488288c88.9.2026.11.30.01.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:32 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next v2 3/4] RDMA/bnxt_re: Simplify PSN size and QP HWQ setup paths
Date: Mon, 30 Nov 2026 06:53:43 -0800
Message-Id: <20261130145344.322857-4-selvin.xavier@broadcom.com>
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

Factor out the SQ/RQ page size and level encoding into a helper,
flatten the RQ allocation in bnxt_re_setup_qp_hwqs(), fix the error
path to not free the RQ HWQ when an SRQ is used, and simplify
bnxt_re_get_psn_bytes(). No functional change intended.

Signed-off-by: Kashyap Desai <kashyap.desai@broadcom.com>
Signed-off-by: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
---
 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 96 ++++++++++++------------
 1 file changed, 48 insertions(+), 48 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index c67f263c759f..92d8995b5895 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -1163,28 +1163,30 @@ static int bnxt_re_get_psn_bytes(struct bnxt_re_dev *rdev,
 				 struct bnxt_re_qp_req *ureq,
 				 bool fixed_que_attr)
 {
+	bool msn_tbl = rdev->dev_attr &&
+		       _is_host_msn_table(rdev->dev_attr->dev_cap_flags2);
 	int psn_sz, psn_nume;
 
-	if (rdev->dev_attr &&
-	    _is_host_msn_table(rdev->dev_attr->dev_cap_flags2))
+	if (msn_tbl)
 		psn_sz = sizeof(struct sq_msn_search);
 	else
 		psn_sz = bnxt_qplib_is_chip_gen_p5_p7(rdev->chip_ctx) ?
 					sizeof(struct sq_psn_search_ext) :
 					sizeof(struct sq_psn_search);
-	if (!fixed_que_attr) {
-		if (cntx && bnxt_re_is_var_size_supported(rdev, cntx)) {
-			psn_nume = ureq->sq_slots;
-		} else {
-			psn_nume = (qplib_qp->wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC) ?
-			qplib_qp->sq.max_wqe : ((qplib_qp->sq.max_wqe * qplib_qp->sq.wqe_size) /
-				 sizeof(struct bnxt_qplib_sge));
-		}
-		if (_is_host_msn_table(rdev->qplib_res.dattr->dev_cap_flags2))
-			psn_nume = roundup_pow_of_two(psn_nume);
-	} else {
-		psn_nume = ureq->sq_npsn;
-	}
+
+	if (fixed_que_attr)
+		return ureq->sq_npsn * psn_sz;
+
+	if (cntx && bnxt_re_is_var_size_supported(rdev, cntx))
+		psn_nume = ureq->sq_slots;
+	else if (qplib_qp->wqe_mode == BNXT_QPLIB_WQE_MODE_STATIC)
+		psn_nume = qplib_qp->sq.max_wqe;
+	else
+		psn_nume = (qplib_qp->sq.max_wqe * qplib_qp->sq.wqe_size) /
+			   sizeof(struct bnxt_qplib_sge);
+
+	if (msn_tbl)
+		psn_nume = roundup_pow_of_two(psn_nume);
 
 	return psn_nume * psn_sz;
 }
@@ -1354,61 +1356,58 @@ static int bnxt_re_qp_alloc_init_xrrq(struct bnxt_re_qp *qp)
 	return rc;
 }
 
+static void bnxt_re_set_hwq_pg_sz_lvl(struct bnxt_qplib_hwq *hwq, u8 pg_sz_sft,
+				      u8 lvl_mask, u8 lvl_sft)
+{
+	hwq->pg_sz_lvl = (bnxt_qplib_base_pg_size(hwq) << pg_sz_sft) |
+			 ((hwq->level & lvl_mask) << lvl_sft);
+}
+
 static int bnxt_re_setup_qp_hwqs(struct bnxt_re_qp *qp, bool fixed_que_attr)
 {
 	struct bnxt_qplib_res *res = &qp->rdev->qplib_res;
-	struct bnxt_qplib_qp *qplib_qp = &qp->qplib_qp;
 	struct bnxt_qplib_hwq_attr hwq_attr = {};
+	struct bnxt_qplib_qp *qplib_qp = &qp->qplib_qp;
 	struct bnxt_qplib_q *sq = &qplib_qp->sq;
 	struct bnxt_qplib_q *rq = &qplib_qp->rq;
 	u8 wqe_mode = qplib_qp->wqe_mode;
-	u8 pg_sz_lvl;
 	int rc;
 
 	hwq_attr.res = res;
 	hwq_attr.sginfo = &sq->sg_info;
 	hwq_attr.stride = bnxt_qplib_get_stride();
 	hwq_attr.aux_stride = qplib_qp->psn_sz;
+	hwq_attr.type = HWQ_TYPE_QUEUE;
 	if (!fixed_que_attr) {
 		hwq_attr.depth = bnxt_qplib_get_depth(sq, wqe_mode, true);
-		hwq_attr.aux_depth = (qplib_qp->psn_sz) ?
-				bnxt_qplib_set_sq_size(sq, wqe_mode) : 0;
-		if (qplib_qp->is_host_msn_tbl && qplib_qp->psn_sz)
-			hwq_attr.aux_depth = qplib_qp->msn_tbl_sz;
+		if (qplib_qp->psn_sz)
+			hwq_attr.aux_depth = qplib_qp->is_host_msn_tbl ?
+				qplib_qp->msn_tbl_sz :
+				bnxt_qplib_set_sq_size(sq, wqe_mode);
 	} else {
 		hwq_attr.depth = sq->max_wqe;
 		hwq_attr.aux_depth = qplib_qp->msn_tbl_sz;
 	}
-	hwq_attr.type = HWQ_TYPE_QUEUE;
 	rc = bnxt_qplib_alloc_init_hwq(&sq->hwq, &hwq_attr);
 	if (rc)
 		return rc;
+	bnxt_re_set_hwq_pg_sz_lvl(&sq->hwq, CMDQ_CREATE_QP_SQ_PG_SIZE_SFT,
+				  CMDQ_CREATE_QP_SQ_LVL_MASK,
+				  CMDQ_CREATE_QP_SQ_LVL_SFT);
+
+	if (!qplib_qp->srq) {
+		hwq_attr.sginfo = &rq->sg_info;
+		hwq_attr.depth = bnxt_qplib_get_depth(rq, wqe_mode, false);
+		hwq_attr.aux_stride = 0;
+		hwq_attr.aux_depth = 0;
+		rc = bnxt_qplib_alloc_init_hwq(&rq->hwq, &hwq_attr);
+		if (rc)
+			goto free_sq_hwq;
+		bnxt_re_set_hwq_pg_sz_lvl(&rq->hwq, CMDQ_CREATE_QP_RQ_PG_SIZE_SFT,
+					  CMDQ_CREATE_QP_RQ_LVL_MASK,
+					  CMDQ_CREATE_QP_RQ_LVL_SFT);
+	}
 
-	pg_sz_lvl = bnxt_qplib_base_pg_size(&sq->hwq) << CMDQ_CREATE_QP_SQ_PG_SIZE_SFT;
-	pg_sz_lvl |= ((sq->hwq.level & CMDQ_CREATE_QP_SQ_LVL_MASK) <<
-		      CMDQ_CREATE_QP_SQ_LVL_SFT);
-	sq->hwq.pg_sz_lvl = pg_sz_lvl;
-
-	if (qplib_qp->srq)
-		goto done;
-
-	hwq_attr.res = res;
-	hwq_attr.sginfo = &rq->sg_info;
-	hwq_attr.stride = bnxt_qplib_get_stride();
-	hwq_attr.depth = bnxt_qplib_get_depth(rq, qplib_qp->wqe_mode, false);
-	hwq_attr.aux_stride = 0;
-	hwq_attr.aux_depth = 0;
-	hwq_attr.type = HWQ_TYPE_QUEUE;
-	rc = bnxt_qplib_alloc_init_hwq(&rq->hwq, &hwq_attr);
-	if (rc)
-		goto free_sq_hwq;
-	pg_sz_lvl = bnxt_qplib_base_pg_size(&rq->hwq) <<
-		CMDQ_CREATE_QP_RQ_PG_SIZE_SFT;
-	pg_sz_lvl |= ((rq->hwq.level & CMDQ_CREATE_QP_RQ_LVL_MASK) <<
-		      CMDQ_CREATE_QP_RQ_LVL_SFT);
-	rq->hwq.pg_sz_lvl = pg_sz_lvl;
-
-done:
 	if (qplib_qp->psn_sz) {
 		rc = bnxt_re_qp_alloc_init_xrrq(qp);
 		if (rc)
@@ -1417,7 +1416,8 @@ static int bnxt_re_setup_qp_hwqs(struct bnxt_re_qp *qp, bool fixed_que_attr)
 
 	return 0;
 free_rq_hwq:
-	bnxt_qplib_free_hwq(res, &rq->hwq);
+	if (!qplib_qp->srq)
+		bnxt_qplib_free_hwq(res, &rq->hwq);
 free_sq_hwq:
 	bnxt_qplib_free_hwq(res, &sq->hwq);
 	return rc;
-- 
2.39.3

