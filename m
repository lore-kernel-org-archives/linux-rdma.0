Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400103;
	b=luJlL4v5DM5Bwl2m91rl+C/tOELPd9jmaCaXorTpHCrwkQ508ZrWncxeBGjAEyMnZbQT
	 KWxJVhN8XNghs9s2CaueSScbGp0VLUO/HkbLaJgEhZSg1QbrzkFVe8wcXkUMfCaxGr3FU
	 uTTSOsf5zP3O5KIZe0Gd0sWcrhJ+4VThKZ7H6g1TDapKXRVcCMEaJ8uuKN7ekTJERZdar
	 SqzKAmkr6HUWpxik9q6EqULT/q3FZVxQB/Q3o3SibzdfXC3Eo31IFVYxQXQXpydmeMHb7
	 LByhEpfhdyRLKXviNaCjpKNH0ysqAZ/G4WXv57EuI1qFLev7Ts01HjAt6Qa2MkfNasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400103;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=4WHPFj8pBf9zCtL9+nbgCvR3GUem7SD5D+Ybrzvjy18=;
	b=LoQOKfeEj3zKWGEFd3X7gWPpEe7ZgONawEGRyMX5SGNxdG08eGmzDgPBuXVUD6vtErLB
	 rQpb4ruUjaU/tqKWAqrXD96tz6bRYRT4mLZENOvV+Jgsb76YDKTDNUwpUbDJ8ghoa16gr
	 i3fv2mS6nrynBq5ikBpIrf2GemWBmyKNMgQsMYPer1yOEP6LxeWhSxnG1OTeBUtKkpwxv
	 qOfx8xphqS3VIWGiIN4vUGgwRE4FVpLubP/JMWIba05VlLa0gNzF5t6X1Zx2KiE+S79fp
	 ujEYfdLmGArA9xEWbM5jGS7YAdg7HeoGtTcWLvj/x7N4o/QGHReoBWzjjv7JnCee3MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FbiqiyCc;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABB1606A32F
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 16:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FbiqiyCc
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so728794a91.2
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 08:01:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400102; x=1797004902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WHPFj8pBf9zCtL9+nbgCvR3GUem7SD5D+Ybrzvjy18=;
        b=DU7VEKRNaU6VQEG4AqTHTuL9+Kks8Mu0KnuB8RSHg0wxvCbJaXCyP7ZQqW3czHqXWP
         CW/BVj3AA4dFPJ37MdYQkqZ/nR4nCCz52Y0qJjx/1Y+FvMymnwXjrgeat/Wd7EFVt6BW
         XNmrp0wqZHiRvbSffZzoTxwAwbhqITT2vi4DI1Aq3tHP2kmofB0RTqrk1okkMQ6S1vjH
         HSdMjbkf+K+sZRPZsNbStdN2IimvsALop931fjJglH5J68mCASS7Y70/zgi7MUnfIf6i
         Q1YbyY9fARka/aRFmiN+pYS6Wz6DrOza7zmtc2x3wvlS/t3W0YFOa7pLmpvh5I1NDgZT
         ct8A==
X-Forwarded-Encrypted: i=1; AL+hErHr7rM1jgChWhoP+CREq4yFgwiHZUTa39D8o98GCvji73vpzx1z/EHlAItBTjTm3j1pqax3y68eSMD3@vger.kernel.org
X-Gm-Message-State: AB4q+uHMF2hptpYT2E47Rif0/2BLiqZGpvRldhW5Xejq58ne/SZcpL9p
	SdZoYbAzgDP65BJKwZrAHwx12qZ6/fK5gP8JgYJK/513lsXCMMxxOW1pxqWWf5n01c1IWIcqXsy
	KP5nlA9JjKK9uYnkVTy2hWQ+UCWQS49bvAJ64ekFwCaiyT20hTQa6GsBnA96vbQVDSWQK/5TjUP
	Gp7JY9MhBhXVgjY0vgXNQxzUuzjmWOYJcMFIV5diYATjBkhG8q0YhnCO6dAScvTV1L7vkyq0gBo
	mz563SPVl6J0al8Ig==
X-Gm-Gg: AZFdTZcq+c7RBs58kGWZsPcZVgL+TA7OzrB8U6utGTjnnm1fz7cRdx9xtaGPnOUHzZn
	Cm4S7djfECr9eS8wjCd8J8IncWMztFdSRhpbyjm3f55ZCZ9sFfKon5LOeg9I35r4Kxa82hinGgl
	7SctlNo4V1IUv4gsnAPKTbLB0RQHrtOvq4ad8gKUgFe6uRzcFuy6q8sYGEDTm7dISrBBDCRYT35
	oyx+N0PvFYxVF2FtnMc+VNFwOCvJpQXg7V2dlJZl23gVsOtJI9pgeSC73CsnRHMtI6+9HcJ/Stl
	YuwQnPhUXf0qUnZ8rKJJ+yzc/LIbB0fO0k4748PWQfOhU3DqKuLL46ie5cdO8j1Rt8tfpZnVTuK
	bsqV2LCtPQIsWkROWULaxSFN+CJGyjj7gwauCZbSY3bPd8VW4HNnqynknelP7h4yX3wAhN6sx0Y
	5ZBPfEKJhoheB8DUKjh44K32lFxx1KkKqC7g==
X-Received: by 2002:a17:90b:5866:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b5e06887b3mr2062247a91.64.1796400100848;
        Fri, 04 Dec 2026 08:01:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm4092653a91.5.2026.12.04.08.01.40
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:01:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso24905876d6.0
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 08:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400099; x=1797004899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4WHPFj8pBf9zCtL9+nbgCvR3GUem7SD5D+Ybrzvjy18=;
        b=FbiqiyCcjc0EsfgBd6su4NpIwBk85ygEk7PMQcgHofLKcmdmzzsfufDDvB8dMhcIbd
         8OA2+E7y67FcjyI923dZrjoBR42WLWJ7bnkZtoR9v9/Be06fx4mQZpdaGSQgbT8NWLpy
         7NmrI8664lVRS5Xwy2E6wLbQ/g7efiz5SCLsE=
X-Forwarded-Encrypted: i=1; AL+hErEPW7o1dfbBb5pewpmxuFHVN+lUq44YvofHZAfucLngVG8QxbC75VEXLC7vgVLUy8U2CEtXJDDNhlwK@vger.kernel.org
X-Received: by 2002:a05:6214:3b8a:b0:921:3369:a766 with SMTP id 6a1803df08f44-921e24793eamr39942206d6.37.1796400099208;
        Fri, 04 Dec 2026 08:01:39 -0800 (PST)
X-Received: by 2002:a05:6214:3b8a:b0:921:3369:a766 with SMTP id 6a1803df08f44-921e24793eamr39941366d6.37.1796400098438;
        Fri, 04 Dec 2026 08:01:38 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:37 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 05/13] RDMA/bng_re: Add GID verbs
Date: Fri,  4 Dec 2026 07:47:57 -0800
Message-ID: <20261204155249.1002019-6-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204155249.1002019-1-siva.kallam@broadcom.com>
References: <20261204155249.1002019-1-siva.kallam@broadcom.com>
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

From: Sachin Holla <sachin.holla@broadcom.com>

This patch adds below verbs.
- bng_re_add_gid
- bng_re_del_gid

Signed-off-by: Sachin Holla <sachin.holla@broadcom.com>
Signed-off-by: Siva Reddy Kallam <siva.kallam@broadcom.com>
---
 drivers/infiniband/hw/bng_re/bng_dev.c   |   3 +
 drivers/infiniband/hw/bng_re/bng_res.c   |  17 +-
 drivers/infiniband/hw/bng_re/bng_res.h   |  26 +++
 drivers/infiniband/hw/bng_re/bng_sp.c    | 200 +++++++++++++++++++++++
 drivers/infiniband/hw/bng_re/bng_sp.h    |  13 ++
 drivers/infiniband/hw/bng_re/bng_verbs.c |  69 ++++++++
 drivers/infiniband/hw/bng_re/bng_verbs.h |   3 +-
 7 files changed, 329 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/bng_re/bng_dev.c b/drivers/infiniband/hw/bng_re/bng_dev.c
index 174d0523709e..34b65b52e7a2 100644
--- a/drivers/infiniband/hw/bng_re/bng_dev.c
+++ b/drivers/infiniband/hw/bng_re/bng_dev.c
@@ -40,6 +40,8 @@ static const struct ib_device_ops bng_re_dev_ops = {
 	.disassociate_ucontext	= bng_re_disassociate_ucontext,
 	.mmap			= bng_re_mmap,
 	.mmap_free		= bng_re_mmap_free,
+	.add_gid		= bng_re_add_gid,
+	.del_gid		= bng_re_del_gid,
 	INIT_RDMA_OBJ_SIZE(ib_ucontext, bng_re_ucontext, ib_uctx),
 };
 
@@ -346,6 +348,7 @@ static void bng_re_dev_uninit(struct bng_re_dev *rdev)
 
 	bng_deinit_mpc(rdev);
 	bng_re_free_xid_tables(&rdev->bng_res);
+	bng_sp_cleanup_sgid_tbl(&rdev->bng_res.sgid_tbl);
 
 	if (test_and_clear_bit(BNG_RE_FLAG_TBLS_ALLOC_INITED, &rdev->flags))
 		bng_res_free_tbls(&rdev->bng_res);
diff --git a/drivers/infiniband/hw/bng_re/bng_res.c b/drivers/infiniband/hw/bng_re/bng_res.c
index 6fbe88001eba..08ac4d62fd57 100644
--- a/drivers/infiniband/hw/bng_re/bng_res.c
+++ b/drivers/infiniband/hw/bng_re/bng_res.c
@@ -412,6 +412,7 @@ void bng_res_free_tbls(struct bng_re_res *res)
 	mutex_lock(&res->dpi_tbl_lock);
 	bng_res_free_dpi_tbl(&res->dpi_tbl);
 	mutex_unlock(&res->dpi_tbl_lock);
+	bng_sp_free_sgid_tbl(&res->sgid_tbl);
 }
 
 int bng_res_alloc_init_tbls(struct bng_re_res *res)
@@ -419,8 +420,22 @@ int bng_res_alloc_init_tbls(struct bng_re_res *res)
 	int rc;
 
 	rc = bng_res_alloc_dpi_tbl(res, res->dattr);
-	if (rc)
+	if (rc) {
 		dev_err(&res->pdev->dev, "DPI tbl alloc failed\n");
+		return rc;
+	}
+
+	rc = bng_sp_alloc_sgid_tbl(&res->sgid_tbl,
+				   res->dattr->max_sgid);
+	if (rc) {
+		dev_err(&res->pdev->dev, "SGID tbl alloc failed\n");
+		goto free_dpi_tbl;
+	}
+
+	return 0;
+
+free_dpi_tbl:
+	bng_res_free_dpi_tbl(&res->dpi_tbl);
 
 	return rc;
 }
diff --git a/drivers/infiniband/hw/bng_re/bng_res.h b/drivers/infiniband/hw/bng_re/bng_res.h
index b43827ee1b18..77e7c5569833 100644
--- a/drivers/infiniband/hw/bng_re/bng_res.h
+++ b/drivers/infiniband/hw/bng_re/bng_res.h
@@ -39,6 +39,29 @@
 
 #define RCFW_DBR_PCI_BAR_REGION		2
 
+struct bng_re_gid {
+	u8 data[16];
+};
+
+/* Per-slot GID context handed to ib_core in add_gid */
+struct bng_re_gid_ctx {
+	u32			idx;
+	u32			refcnt;
+};
+
+struct bng_re_gid_info {
+	struct bng_re_gid gid;
+	u16 vlan_id;
+};
+
+struct bng_re_sgid_tbl {
+	u16			active;
+	u16			max;    /* number of entries */
+	struct bng_re_gid_info	*tbl;   /* array gid entries */
+	u16			*hw_id; /* array of hw gid indices */
+	struct bng_re_gid_ctx	*ctx;   /* array of per-slot IB contexts */
+};
+
 struct bng_re_reg_desc {
 	u8		bar_id;
 	resource_size_t	bar_base;
@@ -202,8 +225,11 @@ struct bng_re_res {
 	struct mutex			dpi_tbl_lock;
 	struct xid_manager		*qp_xids;
 	struct xid_manager		*ah_xids;
+	struct bng_re_sgid_tbl		sgid_tbl;
 };
 
+#define to_bng_re_res(ptr, member)	container_of(ptr, struct bng_re_res, member)
+
 static inline void *bng_re_get_qe(struct bng_re_hwq *hwq,
 				  u32 indx, u64 *pg)
 {
diff --git a/drivers/infiniband/hw/bng_re/bng_sp.c b/drivers/infiniband/hw/bng_re/bng_sp.c
index 622cba5e4927..83921f23a423 100644
--- a/drivers/infiniband/hw/bng_re/bng_sp.c
+++ b/drivers/infiniband/hw/bng_re/bng_sp.c
@@ -2,11 +2,20 @@
 // Copyright (c) 2025 Broadcom.
 #include <linux/interrupt.h>
 #include <linux/pci.h>
+#include <linux/unaligned.h>
 
 #include "bng_res.h"
 #include "bng_fw.h"
 #include "bng_sp.h"
 #include "bng_tlv.h"
+#include "bng_re.h"
+
+static const struct bng_re_gid bng_re_gid_zero = {{0,}};
+
+static inline bool is_zero_gid(struct bng_re_gid *gid)
+{
+	return !memcmp(gid, &bng_re_gid_zero, sizeof(bng_re_gid_zero));
+}
 
 static bool bng_re_is_atomic_cap(struct bng_re_rcfw *rcfw)
 {
@@ -129,3 +138,194 @@ int bng_re_get_dev_attr(struct bng_re_rcfw *rcfw)
 			  sbuf.sb, sbuf.dma_addr);
 	return rc;
 }
+
+int bng_sp_alloc_sgid_tbl(struct bng_re_sgid_tbl *sgid_tbl, u16 size)
+{
+	u16 i;
+
+	sgid_tbl->tbl = kcalloc(size, sizeof(*sgid_tbl->tbl), GFP_KERNEL);
+	if (!sgid_tbl->tbl)
+		return -ENOMEM;
+
+	sgid_tbl->hw_id = kcalloc(size, sizeof(u16), GFP_KERNEL);
+	if (!sgid_tbl->hw_id)
+		goto free_tbl;
+
+	sgid_tbl->ctx = kcalloc(size, sizeof(*sgid_tbl->ctx), GFP_KERNEL);
+	if (!sgid_tbl->ctx)
+		goto free_hwid;
+
+	for (i = 0; i < size; i++) {
+		sgid_tbl->tbl[i].vlan_id = 0xFFFF;
+		sgid_tbl->ctx[i].idx = i;
+	}
+	sgid_tbl->max = size;
+	memset(sgid_tbl->hw_id, -1, sizeof(u16) * sgid_tbl->max);
+
+	return 0;
+
+free_hwid:
+	kfree(sgid_tbl->hw_id);
+	sgid_tbl->hw_id = NULL;
+free_tbl:
+	kfree(sgid_tbl->tbl);
+	sgid_tbl->tbl = NULL;
+	return -ENOMEM;
+}
+
+void bng_sp_free_sgid_tbl(struct bng_re_sgid_tbl *sgid_tbl)
+{
+	kfree(sgid_tbl->tbl);
+	kfree(sgid_tbl->hw_id);
+	kfree(sgid_tbl->ctx);
+	memset(sgid_tbl, 0, sizeof(*sgid_tbl));
+}
+
+void bng_sp_cleanup_sgid_tbl(struct bng_re_sgid_tbl *sgid_tbl)
+{
+	u16 i;
+
+	for (i = 0; i < sgid_tbl->max; i++) {
+		if (!is_zero_gid(&sgid_tbl->tbl[i].gid))
+			bng_sp_del_sgid(sgid_tbl, i, true);
+		sgid_tbl->tbl[i].vlan_id = 0xFFFF;
+		sgid_tbl->ctx[i].refcnt = 0;
+	}
+
+	memset(sgid_tbl->hw_id, -1, sizeof(u16) * sgid_tbl->max);
+	sgid_tbl->active = 0;
+}
+
+int bng_sp_add_sgid(struct bng_re_sgid_tbl *sgid_tbl,
+		    struct bng_re_gid *gid, const u8 *smac, u16 vlan_id,
+		    bool update, u32 *index, bool is_ugid, u32 stats_ctx_id)
+{
+	struct bng_re_res *res = to_bng_re_res(sgid_tbl, sgid_tbl);
+	struct bng_re_dev *rdev = to_bng_re_dev(res, bng_res);
+	int i, free_idx;
+
+	free_idx = sgid_tbl->max;
+	for (i = 0; i < sgid_tbl->max; i++) {
+		if (!memcmp(&sgid_tbl->tbl[i].gid, gid, sizeof(*gid)) &&
+		    sgid_tbl->tbl[i].vlan_id == vlan_id) {
+			dev_dbg(&res->pdev->dev,
+				"SGID entry already exist in entry %d!\n",
+				i);
+			*index = i;
+			return -EALREADY;
+		}
+		if (free_idx == sgid_tbl->max &&
+		    is_zero_gid(&sgid_tbl->tbl[i].gid))
+			free_idx = i;
+	}
+
+	if (free_idx == sgid_tbl->max) {
+		dev_dbg(&res->pdev->dev, "SGID table is full\n");
+		return -ENOMEM;
+	}
+
+	if (update) {
+		struct creq_add_gid_resp resp = {};
+		struct bng_re_cmdqmsg msg = {};
+		struct cmdq_add_gid req = {};
+		int rc;
+
+		bng_re_rcfw_cmd_prep((struct cmdq_base *)&req,
+				     CMDQ_BASE_OPCODE_ADD_GID, sizeof(req));
+
+		req.host_gid_index = cpu_to_le16(free_idx);
+
+		/* GID as four le32 dwords in reverse array order */
+		req.gid[0] = cpu_to_le32(get_unaligned_be32(&gid->data[12]));
+		req.gid[1] = cpu_to_le32(get_unaligned_be32(&gid->data[8]));
+		req.gid[2] = cpu_to_le32(get_unaligned_be32(&gid->data[4]));
+		req.gid[3] = cpu_to_le32(get_unaligned_be32(&gid->data[0]));
+
+		if (vlan_id != 0xFFFF) {
+			req.vlan = cpu_to_le16(vlan_id &
+					CMDQ_ADD_GID_VLAN_VLAN_ID_MASK);
+			req.vlan |=
+				cpu_to_le16(CMDQ_ADD_GID_VLAN_TPID_TPID_8100 |
+					    CMDQ_ADD_GID_VLAN_VLAN_EN);
+		}
+
+		/* MAC in network format */
+		req.src_mac[0] = cpu_to_le16(get_unaligned_be16(&smac[0]));
+		req.src_mac[1] = cpu_to_le16(get_unaligned_be16(&smac[2]));
+		req.src_mac[2] = cpu_to_le16(get_unaligned_be16(&smac[4]));
+
+		if (is_ugid)
+			req.stats_ctx = cpu_to_le16(CMDQ_ADD_GID_STATS_CTX_STATS_CTX_VALID |
+						    (u16)stats_ctx_id);
+
+		bng_re_fill_cmdqmsg(&msg, &req, &resp, NULL,
+				    sizeof(req), sizeof(resp), 0);
+		rc = bng_re_rcfw_send_message(&rdev->rcfw, &msg);
+		if (rc)
+			return rc;
+		sgid_tbl->hw_id[free_idx] = le32_to_cpu(resp.xid);
+	}
+
+	/* Add GID to the sgid_tbl */
+	memcpy(&sgid_tbl->tbl[free_idx].gid, gid, sizeof(*gid));
+	sgid_tbl->tbl[free_idx].vlan_id = vlan_id;
+	sgid_tbl->active++;
+
+	dev_dbg(&res->pdev->dev,
+		"SGID added hw_id[0x%x] = 0x%x active = 0x%x\n",
+		free_idx, sgid_tbl->hw_id[free_idx], sgid_tbl->active);
+
+	*index = free_idx;
+	return 0;
+}
+
+int bng_sp_del_sgid(struct bng_re_sgid_tbl *sgid_tbl, u32 index, bool update)
+{
+	struct bng_re_res *res = to_bng_re_res(sgid_tbl, sgid_tbl);
+	u16 hw_id;
+
+	if (!sgid_tbl->active) {
+		dev_err(&res->pdev->dev, "SGID table has no active entries\n");
+		return -EINVAL;
+	}
+	if (index >= sgid_tbl->max) {
+		dev_err(&res->pdev->dev, "Invalid index: %u\n", index);
+		return -EINVAL;
+	}
+
+	/* Remove GID from the SGID table */
+	hw_id = sgid_tbl->hw_id[index];
+	if (update) {
+		struct bng_re_dev *rdev = to_bng_re_dev(res, bng_res);
+		struct creq_delete_gid_resp resp = {};
+		struct cmdq_delete_gid req = {};
+		struct bng_re_cmdqmsg msg = {};
+		int rc;
+
+		if (hw_id == 0xFFFF) {
+			dev_err(&res->pdev->dev,
+				"GID entry contains an invalid HW id\n");
+			return -EINVAL;
+		}
+
+		bng_re_rcfw_cmd_prep((struct cmdq_base *)&req,
+				     CMDQ_BASE_OPCODE_DELETE_GID, sizeof(req));
+		req.gid_index = cpu_to_le16(hw_id);
+		bng_re_fill_cmdqmsg(&msg, &req, &resp, NULL,
+				    sizeof(req), sizeof(resp), 0);
+		rc = bng_re_rcfw_send_message(&rdev->rcfw, &msg);
+		if (rc)
+			return rc;
+	}
+
+	memcpy(&sgid_tbl->tbl[index].gid, &bng_re_gid_zero,
+	       sizeof(bng_re_gid_zero));
+	sgid_tbl->tbl[index].vlan_id = 0xFFFF;
+	sgid_tbl->hw_id[index] = 0xFFFF;
+	sgid_tbl->active--;
+
+	dev_dbg(&res->pdev->dev,
+		"SGID deleted hw_id[0x%x] = 0x%x active = 0x%x\n",
+		index, hw_id, sgid_tbl->active);
+	return 0;
+}
diff --git a/drivers/infiniband/hw/bng_re/bng_sp.h b/drivers/infiniband/hw/bng_re/bng_sp.h
index d1a93affa22c..c93fe6ec0bcc 100644
--- a/drivers/infiniband/hw/bng_re/bng_sp.h
+++ b/drivers/infiniband/hw/bng_re/bng_sp.h
@@ -53,4 +53,17 @@ static inline bool bng_re_is_internal_queue_memory(u16 dev_cap_flags)
 }
 
 int bng_re_get_dev_attr(struct bng_re_rcfw *rcfw);
+
+int bng_sp_alloc_sgid_tbl(struct bng_re_sgid_tbl *sgid_tbl, u16 size);
+
+void bng_sp_free_sgid_tbl(struct bng_re_sgid_tbl *sgid_tbl);
+
+void bng_sp_cleanup_sgid_tbl(struct bng_re_sgid_tbl *sgid_tbl);
+
+int bng_sp_add_sgid(struct bng_re_sgid_tbl *sgid_tbl,
+		    struct bng_re_gid *gid, const u8 *smac, u16 vlan_id,
+		    bool update, u32 *index, bool is_ugid, u32 stats_ctx_id);
+
+int bng_sp_del_sgid(struct bng_re_sgid_tbl *sgid_tbl, u32 index, bool update);
+
 #endif
diff --git a/drivers/infiniband/hw/bng_re/bng_verbs.c b/drivers/infiniband/hw/bng_re/bng_verbs.c
index 45ade397342a..59fa84040476 100644
--- a/drivers/infiniband/hw/bng_re/bng_verbs.c
+++ b/drivers/infiniband/hw/bng_re/bng_verbs.c
@@ -390,3 +390,72 @@ void bng_re_mmap_free(struct rdma_user_mmap_entry *rdma_entry)
 
 	kfree(bng_entry);
 }
+
+int bng_re_add_gid(const struct ib_gid_attr *attr, void **context)
+{
+	struct bng_re_dev *rdev = to_bng_re_dev(attr->device, ibdev);
+	struct bng_re_sgid_tbl *sgid_tbl = &rdev->bng_res.sgid_tbl;
+	struct bng_re_gid *gid = (struct bng_re_gid *)&attr->gid;
+	struct bng_re_gid_ctx *ctx;
+	u8 mac[ETH_ALEN] = {0};
+	u16 vlan_id = 0xFFFF;
+	u32 tbl_idx = 0;
+	int rc;
+
+	rc = rdma_read_gid_l2_fields(attr, &vlan_id, mac);
+	if (rc)
+		return rc;
+
+	/* -EALREADY: same GID/VLAN already in HW, share the slot */
+	rc = bng_sp_add_sgid(sgid_tbl, gid, mac, vlan_id,
+			     true, &tbl_idx, false, 0);
+	if (rc < 0 && rc != -EALREADY) {
+		dev_err(rdev_to_dev(rdev), "Failed to add GID: rc=%d\n", rc);
+		return rc;
+	}
+
+	ctx = &sgid_tbl->ctx[tbl_idx];
+	ctx->refcnt++;
+	*context = ctx;
+
+	return 0;
+}
+
+int bng_re_del_gid(const struct ib_gid_attr *attr, void **context)
+{
+	struct bng_re_dev *rdev = to_bng_re_dev(attr->device, ibdev);
+	struct bng_re_sgid_tbl *sgid_tbl = &rdev->bng_res.sgid_tbl;
+	struct bng_re_gid_ctx *ctx = *context;
+	int rc = 0;
+
+	if (!ctx) {
+		dev_err(rdev_to_dev(rdev), "GID entry has no ctx\n");
+		return -EINVAL;
+	}
+	if (!sgid_tbl->active) {
+		dev_err(rdev_to_dev(rdev), "SGID table has no active entries\n");
+		return -EINVAL;
+	}
+	if (ctx->idx >= sgid_tbl->max || ctx != &sgid_tbl->ctx[ctx->idx] || !ctx->refcnt) {
+		dev_err(rdev_to_dev(rdev), "GID entry is invalid ctx\n");
+		return -EINVAL;
+	}
+
+	/* Delete the entry from the hardware */
+	ctx->refcnt--;
+	if (!ctx->refcnt) {
+		rc = bng_sp_del_sgid(sgid_tbl, ctx->idx, true);
+		if (rc) {
+			/* IB-core continues with its gid table cleanup even if we
+			 * return error from here. Hence we keep the ctx->refcnt as 0,
+			 * indicating no reference from IB-core; but hold on to the
+			 * sgid table entry, indicating FW GID still exists.
+			 * It will be re-used if same GID is added again.
+			 */
+			dev_err(rdev_to_dev(rdev),
+				"Failed to remove GID, rc=%d\n", rc);
+		}
+	}
+
+	return rc;
+}
diff --git a/drivers/infiniband/hw/bng_re/bng_verbs.h b/drivers/infiniband/hw/bng_re/bng_verbs.h
index c72b94e10d78..0357ec9afda4 100644
--- a/drivers/infiniband/hw/bng_re/bng_verbs.h
+++ b/drivers/infiniband/hw/bng_re/bng_verbs.h
@@ -45,5 +45,6 @@ void bng_re_dealloc_ucontext(struct ib_ucontext *context);
 void bng_re_disassociate_ucontext(struct ib_ucontext *context);
 int bng_re_mmap(struct ib_ucontext *context, struct vm_area_struct *vma);
 void bng_re_mmap_free(struct rdma_user_mmap_entry *rdma_entry);
-
+int bng_re_add_gid(const struct ib_gid_attr *attr, void **context);
+int bng_re_del_gid(const struct ib_gid_attr *attr, void **context);
 #endif /* __BNG_RE_VERBS_H__ */
-- 
2.43.5

