Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975258;
	b=GjZHnm7Xe/84qISgZdNFkDszPmwXK3c1gbzyaH/yUbyKJBIUUyFtxyWZj/fi8Ep0GpAp
	 fNvsbe1Fb6N1PpyyF/G/3T/rfO2RLZyDZsnHmKrzBmaWj/L1/PVoReSQL8PegDGNdYXc/
	 6z4cmZWZIiri5UhcNDioeG1LCo5Sl1XdeAhJSiTq7YQjonsbv7KIxBlZQgvRz/t8SIlTm
	 gUBZVzAhgq3CftLmu74bWdHj96KKhuijJAD4J9ipe+fDQv/x/gyHsJrSSXHxZc/TtCO4L
	 GM0UUdV5v68TY43wly0xIi/3bnf/ms3YNKojQmwGO4zusuSH5fc+ANz0RxPYqv9il0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975258;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=x+LAUspwMBXjTinvy8t3i2HbohmvxbAqs/OS3jRwZ5c=;
	b=RptLCfITtcQqHPVW2/N0FR/l8CMavwzpFzKfHZLM3IUrmTsMBf2K21GL+2N4otHAsETL
	 kqV18Wa8I8pVmL9a9J1X5GKWnTF4zvoHEdqG2UDBGIIzeCb4suKiXozn41u1dcYuX5q0p
	 fc5QvE3itnKwZSNU+Ks8C3Hm3uQ+0KqlPaci1JG9IeOLA3/KlMAvDVojHcU6cpxhkAiek
	 mJkaredQ2qMGnu8O0hc2nQbn+XccDeM/F3RJ8HA9jgJmjU4MskOHwihlgy/wQWR+u1EjS
	 foQ6II/FP6KfWMiA5xM5J2auB1EL3b2DRUVVuBdAGLzvCdgnshwSy3Fmn2wTwYamM7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gn2FtS5c;
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D81606A331
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 18:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D81606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gn2FtS5c
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-67db3a48dc6so11447720d50.3
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 10:00:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975254; x=1796580054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+LAUspwMBXjTinvy8t3i2HbohmvxbAqs/OS3jRwZ5c=;
        b=dleOydAbTcA3fWDn75oIWThTLAvJEYQUFD8nNvzNsoamGw+QvS1uOhRE3WP6GPpHLD
         o12F2ETF+YCHe0AoqUPed6IFpVA1zFa/lYZgajT+yVftCc5O8prcqoSzyQ9PO6OBF5iX
         kpVQzZ3PiFqJkVnfag3pylgkR1PCv4W+N1Ak/1B/5YfItucv7AVFdtzgY6P5UIvrjcOG
         5UtfKk5n6G8LssDjyYGjFgtlqTllZ9HpyYIkxzDGkHByAfYvMHMhrcQzo/YQA1uZ+i4W
         HsaLqyMBR1WRe18sdvv49e1YErij/9IXVtu9QqlItLtG0YKa/2lVY7P+f1b8PFotb6TK
         ot5Q==
X-Gm-Message-State: APuU4Z+g3Him2XqbdYQjQTBTl0UyPtWpTToQde+1rQGSZRK0qlBDxKKv
	62dxr4Dd0UPJlU8U5djPqhtFzblvILAvuAlGfk5WxZ3uH4nM5pSczLRxrMFus9PRph5f1kRpfOe
	MeEkUXbsxPZy0oXZ5YjnjNgwWZuvAV2dgHc0s4QJIwxLrFYUBVrc2p4k5r2D4g/pdOSeLs5u/AK
	0P6EkN5V0gg+oGBaCvTTi+0YWxJlH4S8SzS2tsLPryRv/tbEai6AJSAlcyK54MyMRnNMYr2Xrz5
	asxSwMK1/H8SKPj0V3e
X-Gm-Gg: AZFdTZc++M/LBtzhIDZecHrVnPp1L6HVvBcFcXfcS+EEchbrext+7VNayVqAvy0M+ef
	2mPoxwJizCRrVfc50XP5EULUXlbhG3SloNcpF378uTh3VwrTMrIJdSnR7NiPiqevHVa2OwhTsVR
	CuN9ZlhqiWYUVf6i8HHMU92ShxGExgEhRbrqzW7hiCHVhof+JnonNCGjSNAJ4NLSpeKVvilQBtT
	dEI6LfYF/sadVF9eF8LJR8B01eyUxpFQgyCXneV6TpeBzsktsAeBkYwirMW7NN3H8AfFxH73+Gt
	BRxHykU7t8rmEsGX7YtFshx/6BvwjOkpKTihfKKRSbPnlSW5b8Q8fSYkMV/5ZSaQwFjE3H+/MTl
	J8NxePwi/DzYWaOfw0Ucr7helVmXhUFfzNxAteU495XCYOlFpCvWgJzz5eMirFt2PY5ag1jnto6
	VBWykR5abWk6e8YwUXsOV6ApbJXOSNS4tGLDo3J3A=
X-Received: by 2002:a05:690e:47c9:20b0:67d:bf83:7604 with SMTP id 956f58d0204a3-67df42b6204mr6809413d50.11.1795975254554;
        Sun, 29 Nov 2026 10:00:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67df33a0f20sm225658d50.42.2026.11.29.10.00.54
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 10:00:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so14198512eec.1
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 10:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795975253; x=1796580053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x+LAUspwMBXjTinvy8t3i2HbohmvxbAqs/OS3jRwZ5c=;
        b=gn2FtS5c//Rn8CpiRklfUCUjxy+veSwF/WIw3sIjRug0I9Fexu/Muv8RDaEttkw2Cu
         3zoWFq8oziu7TtDecEAvA3AsQRQdhw8/pxo4AC9ZGWbvOWKNZ9ZyyIJId/VVZfO4J3bi
         dF3/xbFaNq5OWDy2u25E2BPkOW+wfDoaOWV+8=
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr34360810eec.22.1795975251739;
        Sun, 29 Nov 2026 10:00:51 -0800 (PST)
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr34360755eec.22.1795975250816;
        Sun, 29 Nov 2026 10:00:50 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm80559650eec.19.2026.11.29.10.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:00:50 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next 3/4] RDMA/bnxt_re: Simplify PSN size and QP HWQ setup paths
Date: Sun, 29 Nov 2026 15:21:04 -0800
Message-Id: <20261129232105.358484-4-selvin.xavier@broadcom.com>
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
index ac15372376a2..7d26d94ae8ea 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -1168,28 +1168,30 @@ static int bnxt_re_get_psn_bytes(struct bnxt_re_dev *rdev,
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
@@ -1359,61 +1361,58 @@ static int bnxt_re_qp_alloc_init_xrrq(struct bnxt_re_qp *qp)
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
@@ -1422,7 +1421,8 @@ static int bnxt_re_setup_qp_hwqs(struct bnxt_re_qp *qp, bool fixed_que_attr)
 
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

