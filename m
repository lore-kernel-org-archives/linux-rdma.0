Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031220;
	b=bNhNJDDWKNfqZZb97b+6TfyD6PO1dKbUEtpqPDAROzRleQcYKw4s7Fq6uCJ9C5+7MNMZ
	 MIWJbpRDQ4vsKm/U/4tH0sHgEOTi+x3Q4bA1xz6MrURftT+272aDxCmVyCRqBaTbF1DYS
	 Y/PynxjtE3bC76FL29COdI7ci+BlMf84XsHafBOyMyNiDT6oR8DJGFMgbysq0BuaBTtA6
	 FmPzP82eNxkGxtv5z1tLiTmLF5dCR3cq+aa5QLs0QFrbvcOHrZ2vSEHKU1s/h+Z1kWVUC
	 powKI5+atGZLsDPJheVSPqjSjhdq240DDAo/1iMd/lZUAtnFM7O3G+LUhqGqGxHh0kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031220;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=w9TYWxmPbI9a737zfMHZbXkFPavdKA7ati9eyRrDvjk=;
	b=H1NmjvSyKg3m9qzdb/WO8t248/3FlwckaYXjlhBlf3UlxTWY/Gnd2rPwVCzC9f+3h4ZW
	 fnbnCWTLSwsNnqtd4lEcHET9HISCKEUAPgvIS7JoLcCxc/jUSeTC5JaF0V2q5N5ky3EEO
	 7HRbyX3Pgz4D7EoqZW7EfqTUNF3yYEc9cBKcSJUY2+Y1Hr6IgMW6/pxSc2ahcTuXzsv42
	 32493r2JNJwm1eHuDK8ejIhifq56usk6hmekLlSK63HaTGO1cQWsEG2k8PkfxuuFuIGdS
	 XF16PpVX/sFTgG4P59cGnWE2RnIB5j8H0ZMsD5WtLxJRqjolwNA36JlvnU+jAlGEQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HvAzBG2z;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E611E606A33A
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E611E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HvAzBG2z
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38699cf08dfso13817657eec.1
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031209; x=1796636009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9TYWxmPbI9a737zfMHZbXkFPavdKA7ati9eyRrDvjk=;
        b=LoCB07TywioRgfDo177NixVdARcugEnvQ1hYoqaGrd7wVA3h0lhAv38MzJYAE20nss
         QQ0PhGszjN7bofgytrFM4eRileMPQft3s1/75Ob+qmkMdkSZVI774A6Qi/Li7x+EtKz9
         VfbxW/zEboMc0jjF4eTvWmpfWfnGeTSTjKFD5NhSntiyMfggZSd/fkjOSDl5B6JePNr8
         RHIdENdDjWjC4+TjSTdtD+qWVFOhYrJoysRuQBewcgpjbP2fCVcqFOt8AuT7gZJ6TTtQ
         1/A5fUSz+Wuz15iGeAtjvo9IgXU5c3voiV8CmDLYRUBP0MGkmeGx2nl3WhKsOxF4Np6/
         3x7g==
X-Gm-Message-State: APuU4Z8tmcC75+5rZym2pAcluybLKOjPEde8XQoyPu6pMPPXmMCkNq7/
	DGNhNfWaLIoVNudepcUnBn3QeSHQHcZId9lO5nxlk5uIVnKoeR6eX6BdHHn7cJD1T5oycKRqXtY
	lJeRqBCI0SPBkSZ4s6Rxo/APuHDGWdGPNVqWofOgzz6Kk2wame9oWw7X9iacUckC1P/JtSsvPyP
	AFZ4TIu2pvKQa0hIsMhPofpctPfTI4gph/gbF+5g+iBxw8NusT4WmIxq380kdovtOrlMxmv+AUt
	r0XI7ErGG+Iovqxf5W8
X-Gm-Gg: AZFdTZfsqT7pBeDlB49dimKA4jB12FG+9mVcck6SMo46JW285tfqM/6SVld6tgnKfZY
	pMQDquSsoiqYCZft907Uw0HS2VD9YeC8QUkRjC2AJ9xv4DLjn4QPORh3MIt2LJ75XJPWutiwx2X
	XzTjCo7EtoSqRSEbn9wIWmUC1dSvJdo4eNz9957pnVAu+ggsaptHpf8HKUjmqt7u+qkA1/IRQHb
	jrD9DG89O3xg74jaSolIpn5FmQZXFQLGm5IIPfVJ5CUgHhjdOfuty0IqWHzi6TIw4K2m8ZmphJE
	WJ6/MozSSIdVbbEQ0spQr0CuPhUreQrtNFTBUA8PxrrBVmurC05tonnA6pnhYsNJIcdqpMsK+x4
	vuBFRESIdmTxQF/N8dkjd1DeYgB1DMlV9PGB4417jJlRyKo1iAGS8RFicSyRVirT0n9Pc9aU0XH
	jwBcOG7sfQx23gjggtsKAmvLa05TdDdHWWpiBkGWg=
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr37523182eec.34.1796031208710;
        Mon, 30 Nov 2026 01:33:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385674d483asm5415534eec.17.2026.11.30.01.33.28
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:33:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so9808435eec.0
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796031207; x=1796636007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9TYWxmPbI9a737zfMHZbXkFPavdKA7ati9eyRrDvjk=;
        b=HvAzBG2zJMjxsoDEo5/w02ab4ZVt+LEuWQX7ympVQb8Zs1Eo3CSEQId/I/XkKcipxU
         irI2UTuZMaIwZxjOLsH3GfI/gvktam54Kqx+VcSWyQLuYUof9Hr05E51Z6gJL1Knb3to
         zol9lFtONgi9D/VW+ShCeAbUIiwB9JSG8a5EU=
X-Received: by 2002:a05:7022:299:20b0:1b5:7c7b:c1f3 with SMTP id a92af1059eb24-1b57c7bc2a9mr20668096c88.15.1796031206728;
        Mon, 30 Nov 2026 01:33:26 -0800 (PST)
X-Received: by 2002:a05:7022:299:20b0:1b5:7c7b:c1f3 with SMTP id a92af1059eb24-1b57c7bc2a9mr20668072c88.15.1796031206078;
        Mon, 30 Nov 2026 01:33:26 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm124488288c88.9.2026.11.30.01.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:25 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next v2 1/4] RDMA/bnxt_re: Disable CQ overflow detection on P7 adapters based on FW support
Date: Mon, 30 Nov 2026 06:53:41 -0800
Message-Id: <20261130145344.322857-2-selvin.xavier@broadcom.com>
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
index 8151f9d5c568..41bde91432cb 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_fp.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
@@ -2111,6 +2111,10 @@ int bnxt_qplib_create_cq(struct bnxt_qplib_res *res, struct bnxt_qplib_cq *cq)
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

