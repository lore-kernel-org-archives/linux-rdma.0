Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721051;
	b=SfyKZ2ccyVOVPYgRcjgnsYWkEHQOqfpJD3TvziECGqrIm/6H+oNr4QlXcv/gMm6FHq+n
	 SVqp9CarmcZsBluZE2MndkvP/mG0Qn/ozwDm7oCbBC4BldRyHRUTpg2yNlGVP+neWqJ0p
	 HY5eH1f0C9Nf2wEdvbdtp8KbKQ+6si7zaq+lb/SOlth/syJFwYuRhYNKZd53Jllcu7uuR
	 ABhuSAZkPzEayUJj2EDEvRP10Qd2nLG7U2InXKfb/HsCGd1PELHKG9qObk9+LVYKfC+Nu
	 BvRJFGpyzbn+v4AuqISPsnJzWQFClslULBYQTvqAabMrQpukxom+CzJc904mET5KaGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EbccJeD6cSuIOL4FUj8AZtXlXfDzVb6Zt56CE5lmgw0=;
	b=f5usR5dyHxt/OL/auEzbdD+m67qz0bGLhJFsQV/XwkhXOtbgrn/UC5E5jczNoDu669mw
	 3xHDDJPN9MqrZXS0vfXVmRMyEwF+LpseRZOr4yljk+8MQENpmKbPtFifJkVFQWyxou5s1
	 P23LD93bwzvmJXCSY5z4esru49M6RA35h+FVAh5tiBZ/5aO5VK6QbPXJfzJ+FC/+aIP9a
	 KDOnOl9Hp/AX2RknTksjlkk65dGwSX3iM6vVxY9wHbILDL3Zz8dTu2s7Od4fblnMcRge6
	 ssd7ZSWPsVWUrsYaQmiPMfYsBtwbc2frH5aYKCM4uWeBh0rYtHG3apdv2UWWNBgn4bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBqsi3cR;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1D0606A336
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 22:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E1D0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBqsi3cR
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e156fe905so1136485241.1
        for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 14:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721049; x=1798325849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EbccJeD6cSuIOL4FUj8AZtXlXfDzVb6Zt56CE5lmgw0=;
        b=MBqsi3cRLEwAKwEyacEonDkz/+60mBgjhG7UgPc9sbdtVapbuvbg9PTzrIwRgvo70T
         ge4xnQcl7HSuvtxQiE0XAeB7VResC6S97JMkb/v4ExSugrdTLpKgUfNF0uqPd6ZwqKCh
         Tk0v8FrXVEUyn4kk64FtLHuyoHl7gSJIl1xMlih/5IihNCyfG4tk13QD1jH9ie2+dNLJ
         5yzhtnqbbw/5aCmpMg4DX6G8MC1Hdfs0tRUMGZGzjStcs3okwMDb6jXiaUHlmYwQwNtZ
         lwuadA4SaHc77JZg1qjv0drzMwVtI5lE/gS2XKxfwGVd+cOYwZ1VbOSI8c2iCVKjjK/c
         C89w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721049; x=1798325849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EbccJeD6cSuIOL4FUj8AZtXlXfDzVb6Zt56CE5lmgw0=;
        b=dPdnATy/Lmmo9GhwVt/2MJzIdRGnqJ1l2u4VKY0teJYk3LURr3eTm9I0mVCJFKq+uv
         FOANxGh5D3P++XJZJ4g0jI/9TOenVliUosoJyJyd0nuKp74IwHkRHGNSoUKsTVbVR+1u
         2LL9ewTm7vLfp/N6SUhkovwPgs42GlDFFRlE6zu/lAn4fSXvxSp318JYZEsZ8SzbqTkx
         jIHq/6pveQSCFTepnyLugb2vRKnQICTPewfesgDqIQWI8B3FmYdzSmdT4emq+3bJ+wgR
         HIXbXF28c4ufZOEjQQp6gvxWWDTD7/qE5+FNx2ScG5JgillExT09iakz3SZ88bObqw3p
         Ra8Q==
X-Gm-Message-State: AB4q+uHGmDUrRY0EJJNguNyckuxidSIrVITghD5cuiK95aweS9seEmTH
	9ucaTsLTBIXJ7JTc9t3z+7q1XYtI6YgveMLjj/Yq2d/MNmYPSRF4Nrls
X-Gm-Gg: AZFdTZc/ipwIODACIIV7DaxDfQ9wAQeay/ufz8cxGB8mzXIGD1T1LBr8Ke02Lu0kBgB
	eOnX1yUu5zalaTXfkl3eI4m0JfhuLQv/N4ler9tDJf/BP3bfMSfPNGdn6YN0++pescjuWEC3VzZ
	3wsPeaCm+7odddIkAr7cuOawDHdY7v2TBaTcz5r2qzqZgoKIHIAYfGN+qC7LjfiMfPMo5EZ1V2+
	A3fyOUYnSryDHm02JL9iyhhl0ccPIF7mRVZeH7ajDy9N7l+RsT2lLPDBZlMjrGdRMqj6+JFgszR
	KbG6sBTFwMhWl5qcnlJb1fvOMba9gP+/jLh3ELV8ZP6JuJlKrOAu7Gh2pHpcVbW3yaBr2gXEjqx
	kB72pq8orTuShX7iaPY2mMHLhPJMyTkyOejlatTtj1PBLcB0G5uJr58gQ3HRNEWPgv7uLexdmG0
	ZayzU4ohJ90lM2xDf06fH5Fhj6S75O2rVPRJlkmKeryThxNU+XCEi9EglznVEknlASNAF88wsZN
	DYHImF6uTfO987bfBISt1ffYu6qQNon+5t9zZ1nmGylTMhCNwDyTVYMr/csR0odpF3b/MU2I0BJ
	lopvOFVNz146dMb49oWdECXQuua8acTWKoWU9lU4vD/Y5WL07QO9aK/OotuPWYItdylscjvTHhU
	XOxPN4j3J4CbB+PQUgn6KRg6x4jhT6f1YsaRyIyhBdaZhbfgpGmx8cymZxZh53ywA4n3Pg0+gaR
	Lmw1w=
X-Received: by 2002:a05:6102:3f4f:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7dd8b11e346mr984763137.45.1797721049582;
        Sat, 19 Dec 2026 14:57:29 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247423sm608168241.6.2026.12.19.14.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:29 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Cheng Xu <chengyou@linux.alibaba.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] RDMA/erdma: fix PCI region leak on BAR mask mismatch in erdma_probe_dev()
Date: Sat, 19 Dec 2026 22:57:25 +0000
Message-ID: <20261219225725.31568-1-davemadmaxxx@gmail.com>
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

In erdma_probe_dev(), pci_request_selected_regions() is called before
validating that bars == ERDMA_BAR_MASK. If pci_request_selected_regions()
succeeds (err == 0) while bars != ERDMA_BAR_MASK, the function jumps to
err_ib_device_release, bypassing pci_release_selected_regions() and
leaking the requested PCI memory regions.

Check bars != ERDMA_BAR_MASK before calling pci_request_selected_regions().

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
--- a/drivers/infiniband/hw/erdma/erdma_main.c
+++ b/drivers/infiniband/hw/erdma/erdma_main.c
@@ -263,11 +263,14 @@
 	dev->pdev = pdev;
 
 	bars = pci_select_bars(pdev, IORESOURCE_MEM);
+	if (bars != ERDMA_BAR_MASK) {
+		err = -EINVAL;
+		goto err_ib_device_release;
+	}
+
 	err = pci_request_selected_regions(pdev, bars, DRV_MODULE_NAME);
-	if (bars != ERDMA_BAR_MASK || err) {
-		err = err ? err : -EINVAL;
+	if (err)
 		goto err_ib_device_release;
-	}
 
 	dev->func_bar_addr = pci_resource_start(pdev, ERDMA_FUNC_BAR);
 	dev->func_bar_len = pci_resource_len(pdev, ERDMA_FUNC_BAR);
-- 
2.43.0
