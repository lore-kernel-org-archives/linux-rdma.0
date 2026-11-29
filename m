Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975253;
	b=4ssaqZ024zYJ9meX70gWpRVq8J+N3OrYsljR8xVEddfpzBiY1itqgN2f8hYyncgmvMUS
	 bl17S88xKiDtsrBgSpGuWNepEmo/ffZY5LoDA5lrhV048d0Cb+s6zHDlgEM1o8gLEQ7wl
	 KALXyKvqcU+1vV9FbBPQfFLZ+dX5OvrrmfMPd4bxg8ca8meHgYN09+APybUIDaDWzniTT
	 8rfnXjrO/UGkaBOc/9lXDwpNKTXdFHbxg+O+8TBUp1KXHzJYL0oJAq8Es2cuYk+4nHxyw
	 +chkqZrLl4LDGxcL3WMb6dzvWkonjObxPrG8kPSdcj7i87C1MLl125JClGMkk6IeAJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975253;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=k4d99Dw8fvvOQWFRGhQm3xr1FfA4YZXaSr1jX9wcmqE=;
	b=0S3cTE+dRzq8zb4z8BZpumsTdFsTkkeuuHswEbrp+7iJnIpyVK1Tjig+VeQDfXWP+v3B
	 wCwscU9bXsUH/KS0coUhlKgoeOhWNOIwYgsM9yGy+lBdTxDcijGlaWmDc4jRIjM1UBxtx
	 Ki6B1+nw6phAO8J/nmjsgRvXEqhUXElcBu3wWzbLN/an80w9CX3q8dDyH7LlFSOxgq1VH
	 iZlUMzvONmGxogHkNFSiocCPBCSkbvmoQe/rRL+uHi7yV8qTNtHo7o//4SjrLOQfrqanZ
	 Ln3eQD+7HXqdfb7FxdHIp0O4dg7+DLIdOmwLhYS8mzJHCWn/YHhIsP+YAZGrJuHThlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bmTFhRYk;
	arc=none smtp.remote-ip=209.85.210.100
Received: from mail-ot1-f100.google.com (mail-ot1-f100.google.com [209.85.210.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB943606A32E
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 18:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB943606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bmTFhRYk
Received: by mail-ot1-f100.google.com with SMTP id 46e09a7af769-862b98b2e47so3788092a34.2
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 10:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975247; x=1796580047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k4d99Dw8fvvOQWFRGhQm3xr1FfA4YZXaSr1jX9wcmqE=;
        b=UjNYXVIXBN/iiKKrLXS9vaKyJjqloTvEpkbwMr+PQgJFYsNjNbn/ZPv/YUWHS8TlcP
         C2mHzXIBQOuQj2+EwZ4i4jQ2m2o5141xBe17/n2EteilXmqYAk4QomD+9m3/tDUCGFFr
         vSEzMBDbCVwahpl6IIgi/HfnFbu9iim/C/Ahr15p1cD/aRP1B7BzEyevoeP/AFGNpSBT
         nDriD47rDZmAJWD3jMcVuVrppggqnNUCHl/KAfAZROvIker7cPFeAj69SJ6RyOPhSd2s
         sMu6YRypH+Ch6+kUuUzOdqRM8hqxX1Zuhwi1OZ5lljvGFm8Nz2chl/9z8rfJsbKfcaEr
         rnAA==
X-Gm-Message-State: APuU4Z8eStyhoUKyH3opa3jHi1IHfUCFZPm302/yhwokFW7GrTejyB3j
	KOnwLPbSlEZ4pzBzmDVO7zLVGnjvL6LXGJRe3uz/4FBZXGQBDtkseOUu+jaiNubMSD0zoxIb1rT
	/VU8vkeWpIr2yPPBCutPH4LhepOT/mhb88mX2N6UpHjOWxYQSxc7OkGrEXzpPbQ1OSgn6MItaVi
	qcOOiH99v88Y9QpbRG3il6OTuYaMSSYKgsxk5AJYdXXiNF3gPGoe/gPIljpqDKPVFwY05FxRRpz
	4wbsCuHXIbPsq7QhpUc
X-Gm-Gg: AZFdTZdFOMmUm8TCd7qSOmSnGVA4cb3gJK1iNTeT8nyD+vJVOrDkzPSH9CStaoCPVkz
	3LESq7dwpDb2FEJ0FKkfP9kOLHx5KAw0xTjs4KtwPX7L6cTGAhM0qOZ6pPVCay9/tpOpXJrIO4i
	AL02dY082Uf8isq3T/jVZKW0ok4c84zuvQCSoKP2T38WkUDcveCHzmaA9h6/DY6QcT/FFrvGQdP
	bkXDLbq6Fk/HQIFGbhXXr9FxHoH/6ZfBV3f/f6N0jZJQtHjhH4xFz7GhKebQVkD62CUv6/YX/5H
	jUmJ9Sv95gqNHdHgoCVHwUJOQi/m9Qv5ULNN9bA8c7EDVBSyEoygjAmQN3BNtxr7STSG+D91DeO
	jA6knKnJYCuevLTp+qZKW9xz7UvFaYCHAtbS+ZOorscGfHu2TfgpmW/Ui1ayc+Y5pL6FGDvPhq2
	D+3cJxAm0zsFR06EW9iY1N2qZRCQpi3zIdWpI4
X-Received: by 2002:a05:6830:4412:b0:862:b15e:243a with SMTP id 46e09a7af769-8631565d3e4mr30486295a34.17.1795975246746;
        Sun, 29 Nov 2026 10:00:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-86316816366sm216402a34.1.2026.11.29.10.00.46
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 10:00:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so6522048eec.0
        for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 10:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795975245; x=1796580045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4d99Dw8fvvOQWFRGhQm3xr1FfA4YZXaSr1jX9wcmqE=;
        b=bmTFhRYknlwpX5P4Jxwilv4u0eEGs0xAOJq0FEv/cI8AdhJkZ1hPK0RVVfK/3AUJW0
         SQmFYTwK+TxXRRuHCpns/fpR8LjvGn+fYB4dl8Ywdnu5etmIEDgDbawIn2tDP/ysYT/d
         f5cW98/IfDaASib9Myqd+tOA0M1JVkfkRF9J4=
X-Received: by 2002:a05:7300:dd02:b0:386:9957:750e with SMTP id 5a478bee46e88-386995777d2mr26165876eec.27.1795975245140;
        Sun, 29 Nov 2026 10:00:45 -0800 (PST)
X-Received: by 2002:a05:7300:dd02:b0:386:9957:750e with SMTP id 5a478bee46e88-386995777d2mr26165847eec.27.1795975244450;
        Sun, 29 Nov 2026 10:00:44 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm80559650eec.19.2026.11.29.10.00.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:00:44 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next 1/4] RDMA/bnxt_re: Disable CQ overflow detection on P7 adapters based on FW support
Date: Sun, 29 Nov 2026 15:21:02 -0800
Message-Id: <20261129232105.358484-2-selvin.xavier@broadcom.com>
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

Firmware reports that CQ overflow detection is enabled through a new
capability bit in QUERY_FUNC's second extended capability word
(CREQ_QUERY_FUNC_RESP_SB_CQ_OVERFLOW_DETECTION_ENABLED).

Older firmware does not set this bit and has CQ overflow detection
disabled by default, so requesting DISABLE_CQ_OVERFLOW_DETECTION in
CREATE_CQ does not change its behavior. When the bit is set, the driver
does not request the disable.

Add the bit and a _is_cq_overflow_detection_enabled() helper, and have
CREATE_CQ set the DISABLE_CQ_OVERFLOW_DETECTION flag on P7 chips only
when the bit is clear.

Signed-off-by: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
---
 drivers/infiniband/hw/bnxt_re/qplib_fp.c  | 4 ++++
 drivers/infiniband/hw/bnxt_re/qplib_res.h | 5 +++++
 drivers/infiniband/hw/bnxt_re/roce_hsi.h  | 1 +
 3 files changed, 10 insertions(+)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_fp.c b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
index 5301e4f21ade..57c773521feb 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_fp.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
@@ -2122,6 +2122,10 @@ int bnxt_qplib_create_cq(struct bnxt_qplib_res *res, struct bnxt_qplib_cq *cq)
 	req.cq_handle = cpu_to_le64(cq->cq_handle);
 	req.cq_size = cpu_to_le32(cq->max_wqe);
 
+	if (bnxt_qplib_is_chip_gen_p7(res->cctx) &&
+	    !_is_cq_overflow_detection_enabled(res->dattr->dev_cap_flags2))
+		req.flags |= cpu_to_le16(CMDQ_CREATE_CQ_FLAGS_DISABLE_CQ_OVERFLOW_DETECTION);
+
 	if (_is_cq_coalescing_supported(res->dattr->dev_cap_flags2) &&
 	    cq->coalescing->enable) {
 		req.flags |= cpu_to_le16(CMDQ_CREATE_CQ_FLAGS_COALESCING_VALID);
diff --git a/drivers/infiniband/hw/bnxt_re/qplib_res.h b/drivers/infiniband/hw/bnxt_re/qplib_res.h
index b925db796729..9b9c870dd341 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_res.h
+++ b/drivers/infiniband/hw/bnxt_re/qplib_res.h
@@ -628,6 +628,11 @@ static inline bool _is_cq_coalescing_supported(u16 dev_cap_ext_flags2)
 	return dev_cap_ext_flags2 & CREQ_QUERY_FUNC_RESP_SB_CQ_COALESCING_SUPPORTED;
 }
 
+static inline bool _is_cq_overflow_detection_enabled(u16 dev_cap_ext_flags2)
+{
+	return !!(dev_cap_ext_flags2 & CREQ_QUERY_FUNC_RESP_SB_CQ_OVERFLOW_DETECTION_ENABLED);
+}
+
 static inline bool _is_max_srq_ext_supported(u16 dev_cap_ext_flags_2)
 {
 	return !!(dev_cap_ext_flags_2 & CREQ_QUERY_FUNC_RESP_SB_MAX_SRQ_EXTENDED);
diff --git a/drivers/infiniband/hw/bnxt_re/roce_hsi.h b/drivers/infiniband/hw/bnxt_re/roce_hsi.h
index aac338f2afd8..3185e1028385 100644
--- a/drivers/infiniband/hw/bnxt_re/roce_hsi.h
+++ b/drivers/infiniband/hw/bnxt_re/roce_hsi.h
@@ -2260,6 +2260,7 @@ struct creq_query_func_resp_sb {
 	#define CREQ_QUERY_FUNC_RESP_SB_MAX_SRQ_EXTENDED                         0x40UL
 	#define CREQ_QUERY_FUNC_RESP_SB_MODIFY_QP_RATE_LIMIT_SUPPORTED           0x400UL
 	#define CREQ_QUERY_FUNC_RESP_SB_MIN_RNR_RTR_RTS_OPT_SUPPORTED            0x1000UL
+	#define CREQ_QUERY_FUNC_RESP_SB_CQ_OVERFLOW_DETECTION_ENABLED            0x2000UL
 	__le16	max_xp_qp_size;
 	__le16	create_qp_batch_size;
 	__le16	destroy_qp_batch_size;
-- 
2.39.3

