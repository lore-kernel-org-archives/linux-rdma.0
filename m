Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040446;
	b=TDux2UWnxFC/s34Y9L8okAPVyX4ZjgzDczyZlZjQWVJ93Ej/NydnUDk507a+NU55gdkw
	 D4s3XzFZBC+RjzKSBytW4eRhYKoT3t3a3oE7Hh8s+P+FU0jlB0ztcNxVoKViYOQESKVPY
	 JChxrqcXx7ynt+BZ1BVwSDIK0Hn/wlk28J+o5ESAHrnCfrJmoU3oLq3SRSx2Lxd++V6Fb
	 HDtoXLdQ5Y/JMPPARVbFlBWwWxSp/V9qZgPA77k+xUl/faUeNWgT5Y6WvNGFxhPSbOIsU
	 w0xG/cdFZDTa+7qfvZeKOEnQNeLk6DOx5icWTbO3tQsqF9ZOro4TSFVQQrAsgI08BCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NOjYn9/88sFk8ZUYplWdoOxWtTunm9NbXiNwTy+c41U=;
	b=ITKgu+aZRlCpUOi/wHHtXWfTNe1Gy+6sudbqDsNRvlcEYSH/9mi4T7z2zBTuVlPH9CDK
	 fYNAioRQdH+JM7pn/nUFr4AxLIf/Um7pw5ekg5/bz0rzHhSodMO0oOKsF8iEuUIegqdTy
	 v7/A+Uhjl06/vsdjULpjs8zLFXgIw5T02qqrCOXif6284u3rszBuL1f4Ih9g7KFPakCq+
	 LcaT5TWu5b7k2uKQ2cdny3LAdFfbG5s3DGi7TiIccmwcncrHlHhujxE7IPED8lISdo66C
	 feFf0tnAT6wegMe7iuLP7MBb8cObrQlLT6ynKLuXdAJdKsTNQIg3sOwPNrs82HbxFWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2eonUbT;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22723606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 15:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22723606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2eonUbT
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-720bbdbdbfbso1090437eaf.3
        for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 07:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040445; x=1798645245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOjYn9/88sFk8ZUYplWdoOxWtTunm9NbXiNwTy+c41U=;
        b=j2eonUbT+amw9n7xG8EExP9/4EastN2otoVsyph15M6MUPN5qQlMU7Q3wUi/I6Cfmf
         UQh4uPEYUrnDNY0eBV8WSuRHqyryhUvcbdTZj3FmtPpWgJhboRHdnIhgvYz/s8vieDRS
         +pWOqLXitjVBDYNN7jmO7UfSF0zcc53qpEw20/TF8SK7tRjeKLZiV8tiCMKQMFiqdVvY
         n///VLkd0nhoi/YNN5CID1503jcqe1qselkdju4DIg1PxUVxYP2Rb6P/n1sdltgLGDHV
         YdAedSCZBxbLpjQ7rNa7lRNRLjJ6GgZYjZOiIG5uZZTXyRCalGQFsIZivOVKGWLStGhe
         cUUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040445; x=1798645245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOjYn9/88sFk8ZUYplWdoOxWtTunm9NbXiNwTy+c41U=;
        b=WE3yAAMcw4YTJHHMeKSWJPGLp2PPi/pAII5XpsB37yFhUz2xliarYlsEhru5tC934p
         HRW33Xz/RtVCCVdmydJ3ddGyF7Ye88AYrttX4UY2yJtl92/IFLS27oHztQoS9ouZulEn
         9RjHkrE4R08bjjYmiyzwwcMpCdtt3v2MavTMIZkf+C3+3mPvc4nNCEbNXmc0G2wxYOX7
         YJVUvTlCtJ8DzvyENVc2/15zWY8ISOFMEI6b+FFH/zeglEAAg2iJjef0rZIqVvNPQ7th
         FgKCQJFeeP7shbh2zEF0xvODcQv9VCI9inAlfMyzL6vYN5Vmx/FMkF6z6OgTeGRNHJMk
         z2lg==
X-Gm-Message-State: AB4q+uGnXovlABAunIL3RQeOYhsBQyqrt20i8qxtxD/mH+NGHEu/gVwz
	KizbaIQLPb7g2F2L43MU3m/naaMszc4FS/LAOg0lf+9uSm/ll5jVooTR
X-Gm-Gg: AZFdTZcrlEki3tL3mS5wEpHox9uvD3RzL0uamI/xh6k8wC/A91PBa+Gp+8ShgNFvhSI
	N6j0fqhhfsZ0gF/2NQlM0Gf7+93ZFy83jxebWdHQL2W8sTglNxVtixmSnoQkdbYKdN+CsAA2hMj
	W+L96KPgg27JtvqdDd7dlyNMlQPcfCZLpAJyog979eFosQfy8RzPmadxgtwB+v5IEvExgFwsqz0
	121Q908z1JlDP36rXSavRQmU2ylBDywga7FIUVE8AxPdi+QHT9MCrgbtneutHkwzY4n37QgJjFB
	Accm8wmGptSm3Xc5OSjUN5CbNsGuYXe0y06bB+L2qU+hFtRTpJBX+tDE0JsRoLW81KTUa42dwhu
	4oFqKGxDFzN+YC78HphP48CY1vwIlIZ8hADbPJBoPoZhDhxMtHPp1mHS1Q0iMamwWe9f2sh83Dk
	XPsv1OS4joM6zN08CnX+cZllBCXMBks7NHLrVyYBEP+68Eosd9cImvQYk6V+TZwbCv3lJRIidVK
	OpmtX9AOgnOakbaPRgF3TkD+W+Og3doTLbyeX6xQDsCVfk5VqAy7t71wRLNfk/4rx3yvkA4l9VQ
	vq9wHOGm3MIQ3K2Dy1jfSNpj0Z7gmcy6x4MKaodpNtyN63Z1IHjHmlAoBiE1CH1Awq5+97n0+fI
	hEEuRLihP0JskCb3OI3eBBUWo7XjNJtWFSakTTiI=
X-Received: by 2002:a05:6820:c3d5:b0:738:1f7b:1ab0 with SMTP id 006d021491bc7-73ac6d3580fmr3662476eaf.56.1798040444923;
        Wed, 23 Dec 2026 07:40:44 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e6f57sm10318807eaf.6.2026.12.23.07.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:40:44 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] RDMA/irdma: Also close the failed HMC object type on create error
Date: Wed, 23 Dec 2026 15:40:40 +0000
Message-ID: <20261223154040.3411031-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If irdma_sc_create_hmc_obj() fails while it programs the new SDs through
the CQP, it returns with the backing pages allocated and the SDs marked
valid. irdma_create_hmc_objs() then closes only the object types before
the failing one, and irdma_ctrl_deinit_hw() skips
irdma_del_hmc_objects() because the init state never reached
HMC_OBJS_CREATED, so those pages are never freed.

Close the failed type as well.

irdma_sc_del_hmc_obj() can then be called for a type that
irdma_sc_create_hmc_obj() rejected at its SD range check. Its PD loop
indexes sd_table.sd_entry[] before that range is checked, so move the
check in front of the loop.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Tested in QEMU with a test module that makes one "update SDs" command
fail: 12 failed initialisations leave 39 backing pages of 2 MiB
allocated without this patch and none with it. The range check case was
not run.

Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/infiniband/hw/irdma/hmc.c | 26 +++++++++++++-------------
 drivers/infiniband/hw/irdma/hw.c  |  7 +++----
 2 files changed, 16 insertions(+), 17 deletions(-)

Changes in v2:
- irdma_sc_del_hmc_obj(): check the SD range before the PD loop, as the
  automated review of v1 pointed out.
- Shorter changelog.

The review also suggested rolling back inside
irdma_sc_create_hmc_obj(). Its -ENOMEM exit leaks without this patch as
well; I left that for a separate patch.

v1: https://lore.kernel.org/r/20261222215145.2691323-1-bailuyao1997@gmail.com

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

diff --git a/drivers/infiniband/hw/irdma/hmc.c b/drivers/infiniband/hw/irdma/hmc.c
index da18add141da..52a866ac1e6c 100644
--- a/drivers/infiniband/hw/irdma/hmc.c
+++ b/drivers/infiniband/hw/irdma/hmc.c
@@ -401,22 +401,31 @@ int irdma_sc_del_hmc_obj(struct irdma_sc_dev *dev,
 		return -EINVAL;
 	}
 
+	irdma_find_sd_index_limit(info->hmc_info, info->rsrc_type,
+				  info->start_idx, info->count, &sd_idx,
+				  &sd_lmt);
+	if (sd_idx >= info->hmc_info->sd_table.sd_cnt ||
+	    sd_lmt > info->hmc_info->sd_table.sd_cnt) {
+		ibdev_dbg(to_ibdev(dev), "HMC: invalid sd_idx\n");
+		return -EINVAL;
+	}
+
 	irdma_find_pd_index_limit(info->hmc_info, info->rsrc_type,
 				  info->start_idx, info->count, &pd_idx,
 				  &pd_lmt);
 
 	for (j = pd_idx; j < pd_lmt; j++) {
-		sd_idx = j / IRDMA_HMC_PD_CNT_IN_SD;
+		i = j / IRDMA_HMC_PD_CNT_IN_SD;
 
-		if (!info->hmc_info->sd_table.sd_entry[sd_idx].valid)
+		if (!info->hmc_info->sd_table.sd_entry[i].valid)
 			continue;
 
-		if (info->hmc_info->sd_table.sd_entry[sd_idx].entry_type !=
+		if (info->hmc_info->sd_table.sd_entry[i].entry_type !=
 		    IRDMA_SD_TYPE_PAGED)
 			continue;
 
 		rel_pd_idx = j % IRDMA_HMC_PD_CNT_IN_SD;
-		pd_table = &info->hmc_info->sd_table.sd_entry[sd_idx].u.pd_table;
+		pd_table = &info->hmc_info->sd_table.sd_entry[i].u.pd_table;
 		if (pd_table->pd_entry &&
 		    pd_table->pd_entry[rel_pd_idx].valid) {
 			ret_code = irdma_remove_pd_bp(dev, info->hmc_info, j);
@@ -428,15 +437,6 @@ int irdma_sc_del_hmc_obj(struct irdma_sc_dev *dev,
 		}
 	}
 
-	irdma_find_sd_index_limit(info->hmc_info, info->rsrc_type,
-				  info->start_idx, info->count, &sd_idx,
-				  &sd_lmt);
-	if (sd_idx >= info->hmc_info->sd_table.sd_cnt ||
-	    sd_lmt > info->hmc_info->sd_table.sd_cnt) {
-		ibdev_dbg(to_ibdev(dev), "HMC: invalid sd_idx\n");
-		return -EINVAL;
-	}
-
 	for (i = sd_idx; i < sd_lmt; i++) {
 		pd_table = &info->hmc_info->sd_table.sd_entry[i].u.pd_table;
 		if (!info->hmc_info->sd_table.sd_entry[i].valid)
diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index 1d57b3c9f490..13ec7ac3676b 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -965,14 +965,13 @@ static int irdma_create_hmc_objs(struct irdma_pci_f *rf, bool privileged,
 		return irdma_sc_static_hmc_pages_allocated(dev->cqp, 0, dev->hmc_fn_id,
 							   true, true);
 
-	while (i) {
-		i--;
-		/* destroy the hmc objects of a given type */
+	/* destroy the hmc objects of the failed type and all earlier ones */
+	do {
 		if (dev->hmc_info->hmc_obj[iw_hmc_obj_types[i]].cnt)
 			irdma_close_hmc_objects_type(dev, iw_hmc_obj_types[i],
 						     dev->hmc_info, privileged,
 						     false);
-	}
+	} while (i--);
 
 	return status;
 }

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

