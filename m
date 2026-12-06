Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577754;
	b=Jq9le8D9j1m+xoLJhw087i7+iEGVHMaZOxP4ClVAEqEeP29RmkMsC0P+Lf9t/QD+69/D
	 zeSJ6ICZROkDx7bZ6/7rmCBBgcKJ3XPHE7KMgD5G0hjWa1stBMXI1wGPXtX2wCu23rnIs
	 PAQvt2N/bhkhEx0ephLjHcD7AlAiwLRZVsa689ZS9wGfK2knVYdR9jDpX9Gt5BUmId/gM
	 FmZtuw1ErwH1k9IbWZcgLOhBR9kW3kBm6/wDnvPnrttOMkR6BB0LAmu2mEsmlgPtPerz0
	 DI4UWj1oDeVVEzdidX24WKlfkO7VMI5hmvKfE9XFqdNB3snJn9O9M5QObX7keOH1RHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2t8nAmOWfHnBGXReya24QSJYl5BSbLMo/WMmAD6s+xQ=;
	b=zfx+Zd4AwC2N/15T7ELnomyQ1XXnl1wDl6WDmty+IrYpsbOGb2YoUFY7I91OBSj7HE/D
	 YaGjBxewdiJ1V+sA2h6IzYnkBpWDm11ou1BsMuwwGHEy9Ucx36VWraWQztfd7Ln0qRB8H
	 PcEV21O4/C49Bc/FG6O16NgzRP4eYvuk+1t12vAsyRSfRwDlHebMXmXRESE4VpetjCuNI
	 AYMaGzWr7/cLYjVoCawBbwAkrP5zhfVnWfAr4pmvZ0FXHZ7H27tQHFYAoxqmp2G5+vSNg
	 5VnTTtPY8Xiz3IzHlrIVo2rI7xK1lI/gsxqKjmANJBL2TIJKndjXDeqv81Jcqq30T4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eEg35129;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDC0606A33D
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 17:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDC0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eEg35129
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3422349eec.0
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 09:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577753; x=1797182553; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2t8nAmOWfHnBGXReya24QSJYl5BSbLMo/WMmAD6s+xQ=;
        b=eEg35129a8Th6zahRKeRU7Bzkzkk+3Ik+21iq/nv3M+7h2mtxOKW/ikOmKFw4IHW4o
         cG2o6oGtTeXKVFLzHivcyhzVX5u/RQyFWZGYDSskqwEVwEr87IbXBQARtCcMIhHQr9vx
         iRR2eE5s9PJ5scJnCaIFucqWZBOH+dMkBEnt2b9ZnosB4FSxfOMcEyDDqZq0AZpjyR0w
         W4g9Ni17UgLWXqRiC7m8//mlhUxBbJhy/UvSVp7KIen7o5xpiHMIfjPxvjecTQpdezMg
         D25dr0j6saLkbCq5UC36maIlewDLk8NFoInPf9itqsYiTAhEFF784W75xc/4NH6wLL+Z
         c3qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577753; x=1797182553;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2t8nAmOWfHnBGXReya24QSJYl5BSbLMo/WMmAD6s+xQ=;
        b=vd8sDbiB5EdagnBLHYQt6FX0Up/vk9zVFXrqLwPA7IWSkDvj7vNpxPCRm8z9g9CGyO
         qGlU+dX/ucAGsoKnpplpFeddfnSuKlRI0XBTIX3XUc+G6U8/LoZLTyPgfemuQdjG1OA+
         wF2+93YEzV3E674VB/5X3ij652s38S1fwQKXRtMJrdDZuQ0dlUcJfyM0TZiZWP4vnd1P
         FPktWpVDY9jp+B3NHUJ7+B9F4kCMySSFcyxlxy2iLgZdH79Qr4eM+uEw2xWz/eahX8P/
         faXeWL9ewP/UDIJ9voJVeHnKes9s5VB5sbjXC4jll6ZCdeoGBI4F4Tttjly7UZQo5iq0
         3a9Q==
X-Forwarded-Encrypted: i=1; AL+hErHEzZURyChnkd7egWyDcX/j+PLNNcdC8tHItY9a75OiIV4vX2jFk54j0BMxGN95nG7LaOt4ZucgELi8@vger.kernel.org
X-Gm-Message-State: AB4q+uFmhoOJfuhWiv7Onpwv9z5YqurblFVu97rGlU7L4KYcQ1bfdV+s
	QqKH3yY5jCrusieRbE3AZTigfJ2JEgcYH6wHlAebdSkySLoJ8gxcXo77NT+T5/JRYpFnT8XAqPI
	lIePpFt/rTA==
X-Received: from dyclw16.prod.google.com ([2002:a05:693c:2110:b0:358:2c8e:30e3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:618b:10b0:386:cef4:1ffc
 with SMTP id 5a478bee46e88-3875215e1abmr7401844eec.12.1796577753236; Sun, 06
 Dec 2026 09:22:33 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:29 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172229.3911254-1-irogers@google.com>
Subject: [PATCH] IB/hfi1: Wait for sdma_engine kobject release on unregister
From: Ian Rogers <irogers@google.com>
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

struct sdma_engine embeds a struct kobject in the dynamically allocated
dd->per_sdma array, and sde_ktype lacked a .release callback. During
teardown hfi1_verbs_unregister_sysfs() calls kobject_put() and
sdma_clean() frees dd->per_sdma via kfree() without waiting for final
kobject cleanup, causing a use-after-free if a sysfs reference is held
or under CONFIG_DEBUG_KOBJECT_RELEASE=y.

Add a completion-based release callback to sde_ktype. In both
hfi1_verbs_unregister_sysfs() and the error unwind path of
hfi1_verbs_register_sysfs(), remove and put all kobjects in a first
pass before waiting on their release completions in a second pass so
delayed releases under CONFIG_DEBUG_KOBJECT_RELEASE=y overlap.

Fixes: 0cb2aa690c7e ("IB/hfi1: Add sysfs interface for affinity setup")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
  If this looks good, please let us know whether you prefer to Ack it for
  driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
  after v7.5-rc1.

  An AI coding assistant helped audit teardown/error paths and locking,
  verify Fixes commits, and draft the changelog. Build-tested with
  LLVM=1 (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
  not runtime-tested on hardware.

 drivers/infiniband/hw/hfi1/sdma.h  |  2 ++
 drivers/infiniband/hw/hfi1/sysfs.c | 38 ++++++++++++++++++++----------
 2 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/infiniband/hw/hfi1/sdma.h b/drivers/infiniband/hw/hfi1/sdma.h
index 91dfd5d0c419..ab4849f5488e 100644
--- a/drivers/infiniband/hw/hfi1/sdma.h
+++ b/drivers/infiniband/hw/hfi1/sdma.h
@@ -7,6 +7,7 @@
 #define _HFI1_SDMA_H
 
 #include <linux/types.h>
+#include <linux/completion.h>
 #include <linux/list.h>
 #include <asm/byteorder.h>
 #include <linux/workqueue.h>
@@ -365,6 +366,7 @@ struct sdma_engine {
 	struct list_head flushlist;
 	struct cpumask cpu_mask;
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	u32 msix_intr;
 };
 
diff --git a/drivers/infiniband/hw/hfi1/sysfs.c b/drivers/infiniband/hw/hfi1/sysfs.c
index dc6693822589..7aa9735bd687 100644
--- a/drivers/infiniband/hw/hfi1/sysfs.c
+++ b/drivers/infiniband/hw/hfi1/sysfs.c
@@ -607,14 +607,16 @@ static const struct sysfs_ops sde_sysfs_ops = {
 	.store = sde_store,
 };
 
+static void sde_kobj_release(struct kobject *kobj)
+{
+	struct sdma_engine *sde =
+		container_of(kobj, struct sdma_engine, kobj);
+
+	complete(&sde->kobj_unregister);
+}
+
 static struct kobj_type sde_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix):
-	 * hfi1_verbs_unregister_sysfs() calls kobject_put(&dd->per_sdma[i].kobj)
-	 * and sdma_clean() frees dd->per_sdma via kfree() without waiting for
-	 * final kobject cleanup.
-	 */
-	.release = NULL,
+	.release = sde_kobj_release,
 	.sysfs_ops = &sde_sysfs_ops,
 };
 
@@ -664,6 +666,7 @@ int hfi1_verbs_register_sysfs(struct hfi1_devdata *dd)
 	int i, j, ret;
 
 	for (i = 0; i < dd->num_sdma; i++) {
+		init_completion(&dd->per_sdma[i].kobj_unregister);
 		ret = kobject_init_and_add(&dd->per_sdma[i].kobj,
 					   &sde_ktype, &class_dev->kobj,
 					   "sdma%d", i);
@@ -681,12 +684,17 @@ int hfi1_verbs_register_sysfs(struct hfi1_devdata *dd)
 	return 0;
 bail:
 	/*
-	 * The function kobject_put() will call kobject_del() if the kobject
-	 * has been added successfully. The sysfs files created under the
-	 * kobject directory will also be removed during the process.
+	 * Remove added kobjects from sysfs and put all initialized ones in a
+	 * first pass before waiting on release completions, so delayed
+	 * cleanups under CONFIG_DEBUG_KOBJECT_RELEASE overlap.
 	 */
-	for (; i >= 0; i--)
-		kobject_put(&dd->per_sdma[i].kobj);
+	for (j = i; j >= 0; j--) {
+		if (dd->per_sdma[j].kobj.state_in_sysfs)
+			kobject_del(&dd->per_sdma[j].kobj);
+		kobject_put(&dd->per_sdma[j].kobj);
+	}
+	for (j = i; j >= 0; j--)
+		wait_for_completion(&dd->per_sdma[j].kobj_unregister);
 
 	return ret;
 }
@@ -699,6 +707,10 @@ void hfi1_verbs_unregister_sysfs(struct hfi1_devdata *dd)
 	int i;
 
 	/* Unwind operations in hfi1_verbs_register_sysfs() */
-	for (i = 0; i < dd->num_sdma; i++)
+	for (i = 0; i < dd->num_sdma; i++) {
+		kobject_del(&dd->per_sdma[i].kobj);
 		kobject_put(&dd->per_sdma[i].kobj);
+	}
+	for (i = 0; i < dd->num_sdma; i++)
+		wait_for_completion(&dd->per_sdma[i].kobj_unregister);
 }

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1
prerequisite-patch-id: 88457d4b66de450f7202f3723fd8a53cf0b82f4e
prerequisite-patch-id: dd14276baa6d3a7d32438adbcf5c4e4b750911c6
prerequisite-patch-id: a49888d5ad816edb2081746af3e4fdaa642f819f
prerequisite-patch-id: e3f207b10ba4584add241557597d6105c6c851a6
-- 
2.56.1.915.g69d5ec7298-goog

