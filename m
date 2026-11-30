Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031216;
	b=w8buY64a3heY2HgwNhv/hYDRxfJPMdDFip43YnLgKr0mt2KQrDMWI43OBr5e6/XiFAVI
	 NYDAx183TpTd9xazOlwM+mFIF/kWIRN6qyhVURK/aesT6sQXi4YLQ5kJbwtWfh5vKXKD3
	 m5IZqAuCBjdt04hrMADvO+IaGCJZpP7Mt1NSrwGOwVc5YjU40n4hvKDUgLLy/5SkyjPQm
	 j5UomK4/ENSb0IT/1gFPnXFepf/mPaaUmfqK6Ae8pNRbYS3bV+AV9JJ756+uXDumPlKm2
	 MhXZiesLLsjfL3KME+nJ5mdktFskP+wsw7rl7md25ncM9kYhHqVymRUShz6Um3K71Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031216;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZxGIDoR7lumdApG9TOzKcrbipDOKgyfGLRn815FBHwY=;
	b=nbhHX9D1UCdlAuIhKp2M8urZUsTJoivvzFNBX2EUZfxoIS1JeYPq0v/fggBLPcfgMB5S
	 yeKWqM5eBXlsyC1rnzP9MkbPmFAgbe9fBIr8xcBc2UXXYn2BCeRrYFB96VaXfmVlXUkLE
	 3JrbP6XnDjIXVWvBm5toijfhUdI5kUTApNQTJUT3rJvgyh3bVlcVEu9sANRzRD92X9Rg+
	 IhHolaV+gBSiaIl7JvVOkKfP4VKUHdypHBD8K3ABNBNApM8nh+l4g7BbIkd30XjS/fCTd
	 qGstqs6KIx1zrqkTUFUDG69Kpvx17C9FqKdhkiLiCqPFqRBFsnfLvj3R/VFg/+PGaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="U/pWW0qC";
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6351B606A687
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6351B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=U/pWW0qC
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so6409228a12.0
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031212; x=1796636012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZxGIDoR7lumdApG9TOzKcrbipDOKgyfGLRn815FBHwY=;
        b=Bgtf8N91/6Q9L5egtEGud2GOa7js3cYa+R6m0zDZzkAbFAch0YtbL19xtcjMBHa4SB
         2P7F50AmhaHZ0q6XSJWKsQO8oQQtD9QMcdo8kkFKK1Y0kU1USVJRIkVgpZpA79G4vIM1
         qSggB5CT8Lc96SfDG6IV8GoEEnTzd4liXaYdU7kOqoleJ4wnFKZIs+zNyHqNoKg5nmQH
         kWTqBzvbutfZyEUHQ5DBh7eti5lpm0jZgNKb2UjXZUOOIWe6kp+30EPu3AmDzElAvX6Y
         RiGg8a5Aru3ADRpKQYzPUvsrvPylgUwycOrhz+8VFYW9rOKYIFdI2+kP4a5UmuCVWzl3
         DGFg==
X-Gm-Message-State: APuU4Z9Zgx/t+b2XMU7qY37ihas/4ZDhMYvDWIK5W0LWm17n863MlHfj
	VaoX7MyYfrdPp3xfFzb1UOxnhMD9FWRT0TKmnOaHfkf6zJ0bpkRuj765xrr4D7bsQAnixc8/oIv
	zoc10l6snIVvqw/2AM8FKcKbhJiZLXDKaXYKECpDv9C+WJ//7A5No9EEWpf2um/yRO6XT0KplWT
	m4F8nYMpvwM+zD7DSDwL2/krleRjwVoREO50+C0JOv5m2KNvn0CANsMbBzRGTAdRy1wiXQz1JL0
	aAKAh/1ik5MUZW7BUOT
X-Gm-Gg: AZFdTZfCx6xD9gmyOZv1uabiKeTaTjBhKPVLufes5KavLICcqdWw31XqQARGeuYS4/y
	6dTyb5403v7Vaa6/CLkiZLAXwSmObgUs9bMfaFDbovVIOCHuNcNMalqiMQdvPRRdIIFqKFzDVTb
	o/Unp6ReYCgCG2Yey9ahiYdocKVG8rRApvzBYbawJxqIKZv6Pj+S/Dq0Z5fHync7kvRngHn+j1s
	jiWBlJdSFAalg8jeYFb63CXVQu9zGY2R2d5cnz08MeDJO9XPiIQFnl8GIGfZB1hl2/qwsRlljQV
	cWJHTxJkRoq8TNfvVoOusQqJPge0pn59P+d07NxmOACkgEDzOJe5KVqpoEHpy9d9ziNTX7Cf+9B
	WKgWmf0N9zNdGNmuUjTk+QWp/F5LJielg4xJJ4wn/za8wi81I071X299XB6H+t33x1nwRquk+MB
	8jJbMHWgkSn0oklzRgpeW1eSi+ZIAKXN2dESmG23E=
X-Received: by 2002:a17:90b:56c4:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b4916da3acmr25793580a91.67.1796031211600;
        Mon, 30 Nov 2026 01:33:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ae59fa2sm21054581a91.8.2026.11.30.01.33.31
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:33:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b587ffea77so2420484c88.1
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796031210; x=1796636010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxGIDoR7lumdApG9TOzKcrbipDOKgyfGLRn815FBHwY=;
        b=U/pWW0qCPMhUnrikCpD+htPLf++C4RKMqhWDGToaoCvudgjMv7YDsQ/l3c6yztw0Eb
         GUHrovshAT9qSkiWq7EXUtBoSbEE7mPAtSfWIsOfq7C5+v/S14ls0do5gWc4k4e/J3j1
         +ipuXL7ga92aQrR5f2rcgwmkaDBqwnvCpAobM=
X-Received: by 2002:a05:701b:4213:20b0:1a4:3169:cb with SMTP id a92af1059eb24-1b56c5ffccfmr28016469c88.17.1796031210039;
        Mon, 30 Nov 2026 01:33:30 -0800 (PST)
X-Received: by 2002:a05:701b:4213:20b0:1a4:3169:cb with SMTP id a92af1059eb24-1b56c5ffccfmr28016449c88.17.1796031209424;
        Mon, 30 Nov 2026 01:33:29 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm124488288c88.9.2026.11.30.01.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:29 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next v2 2/4] RDMA/bnxt_re: Set CQ coalescing max buffers to 1 for CQs with depth 1
Date: Mon, 30 Nov 2026 06:53:42 -0800
Message-Id: <20261130145344.322857-3-selvin.xavier@broadcom.com>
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

When the CQ depth is 1, program NORMAL_MAXBUF and DURING_MAXBUF to 1
in bnxt_qplib_create_cq(). A single-entry CQ has at most one
outstanding completion, so firmware flushes it as soon as it is
buffered instead of waiting for more.

Signed-off-by: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
---
 drivers/infiniband/hw/bnxt_re/qplib_fp.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_fp.c b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
index 41bde91432cb..0ab3fedd03f0 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_fp.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
@@ -2077,6 +2077,8 @@ int bnxt_qplib_post_recv(struct bnxt_qplib_qp *qp,
 /* CQ */
 int bnxt_qplib_create_cq(struct bnxt_qplib_res *res, struct bnxt_qplib_cq *cq)
 {
+	u8 normal_maxbuf = cq->coalescing->normal_maxbuf;
+	u8 during_maxbuf = cq->coalescing->during_maxbuf;
 	struct bnxt_qplib_rcfw *rcfw = res->rcfw;
 	struct bnxt_qplib_hwq_attr hwq_attr = {};
 	struct creq_create_cq_resp resp = {};
@@ -2118,13 +2120,17 @@ int bnxt_qplib_create_cq(struct bnxt_qplib_res *res, struct bnxt_qplib_cq *cq)
 	if (_is_cq_coalescing_supported(res->dattr->dev_cap_flags2) &&
 	    cq->coalescing->enable) {
 		req.flags |= cpu_to_le16(CMDQ_CREATE_CQ_FLAGS_COALESCING_VALID);
+		if (cq->max_wqe == 1) {
+			normal_maxbuf = 0x1;
+			during_maxbuf = 0x1;
+		}
 		coalescing |= ((cq->coalescing->buf_maxtime <<
 				CMDQ_CREATE_CQ_BUF_MAXTIME_SFT) &
 			       CMDQ_CREATE_CQ_BUF_MAXTIME_MASK);
-		coalescing |= ((cq->coalescing->normal_maxbuf <<
+		coalescing |= ((normal_maxbuf <<
 				CMDQ_CREATE_CQ_NORMAL_MAXBUF_SFT) &
 			       CMDQ_CREATE_CQ_NORMAL_MAXBUF_MASK);
-		coalescing |= ((cq->coalescing->during_maxbuf <<
+		coalescing |= ((during_maxbuf <<
 				CMDQ_CREATE_CQ_DURING_MAXBUF_SFT) &
 			       CMDQ_CREATE_CQ_DURING_MAXBUF_MASK);
 		if (cq->coalescing->en_ring_idle_mode)
-- 
2.39.3

