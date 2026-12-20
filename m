Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769317;
	b=jig6FFavo+fG8zfDV5T2HYgfpY0ZUZenPpbNOPWVY5aTMkFWZjy355yN68Xn338RMJ4G
	 pCQFA9RS7rEaDu+1pyJzB0CDinmP6gXcusWcMyuLlBflCGOIGOOzrs9OtD2qtOQ1KFF6c
	 XWBRdMqzLYQgwlOnMCBdG/BDRt57OdGOOPYpMx1UEuexx7x5vjdzeHcOPFU94e+WYMfn2
	 Rdi5zVcaqGKqsl1BMYA5qjNlILVLBrB6WkdC3FKbF0ZjYSVxGTXtRKGiexlXmwXwbOrj7
	 vHzPcCAe/dtfMZTdNUJULLc6j1QS0VHwC2K8k33D9svnUaKozTIo1gGOqY7z+vSHbhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3QENjDNBT/VIH9z8wuKpK7xJAJkasSx0HXc2ZeijSp4=;
	b=UFCCvzsItmKrXFfpRvaOZQYQNi7+A8stX+t5WqNntRbTcId7rlTwzXABCVG+Ndby17/C
	 pxt5Uf7OxFAwem3mR5O75BW9a8aZ4Hb2W9nQ7T5xM2WLUAszEnpT5wmcsCHoPotrDMPts
	 3FW9AKRLZyD4xAhzi4rVfp+UehRZqpVSM3zMdRI9BLoKfkvjBUpME40Bsx4JDBOFPp+HL
	 czLpKeL057DpOU4iogsWpNZIeG9LOo4IDD+PvYtLHqodp4ZX0DPKewTwHAAXrMRr+Ixcw
	 U2Dsvs/yPsslAh2oQbFuoLVVjCci9+QpAoZJCiKv/C5H5LpQVBqi6FKcne5g3PsbNDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEqCe+uo;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F662606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 12:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F662606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEqCe+uo
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a36679832cso335659241.3
        for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 04:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769316; x=1798374116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QENjDNBT/VIH9z8wuKpK7xJAJkasSx0HXc2ZeijSp4=;
        b=uEqCe+uoDFWBAe8pIW7F0ILhueNztVM0L/E8xGJk546NXOBSujpsecyuKQAVzNSHm0
         NcqiFyuOcp8rfpzqYhM2jG0M66jJVkJ4MceY9VmKhhwOMlgvb11k4CwaE05rpTV4sd/W
         1ccysRUhaKIf7QitIGNf8rvh/ELg3notsY30PM/nH9a4ruI2FKm08VZA2lxkP8OdSL/8
         lMDfcaMKjHu4lcTcc/h2uK2AnIoAiDYmtu9wPBIy9unUv+zwKlYNKEidWXlM4EoVcvyD
         Ik3iGUd+MSDRSOY6UrwobpYtKAyTaBv/seJFEnfi6i2S7QzTRWzRCLwb0jf/bt7RjpgI
         Rteg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769316; x=1798374116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QENjDNBT/VIH9z8wuKpK7xJAJkasSx0HXc2ZeijSp4=;
        b=ppTGDDU/fZNlvVN9skBPYkSFwKln7uLv0I/K5RMf+FV+xqo2BIH+z7YpLI608d/hXr
         mt6gfEi6XLMKTuB42flBGxm62rTnMX+qKrldjJKnFZPCcTKNCNChEF+/e6O7s93bIUoR
         EtVEU6o1jTPIc17p7u0ZcPRLCBgGx166S9nGib+V9LyBHgVNo7V8W9jPjaUz7ItzsOmg
         4MvxvpEnPdVtljUBMFRhZhnslJNlfQ1kilKo/OpeQzgoodstFYe30rHWPndf7vOENh2Y
         vrHMNEKsibRpYmp00u6bVO9kGN/6QnjyzgFqTpCJqTFMaDHnX8XdCUpglUG+1ZvABttP
         xj8Q==
X-Gm-Message-State: AB4q+uFtJhyCIih2+KBOh2J+3H4nCUzaU0coqetCkkAxytVZ2rpfRext
	MCbD1Esvq1Y3i6X4i3RbgW70bdZclg2NvLGzmKza6fvNvhnoKeij2v9/
X-Gm-Gg: AZFdTZe6LDqb9iU6vrCz2s5N2ZYisgl+jZs2uQgcZWxK+0yXLaeriWtzvjjC2QeckrZ
	TF3nhTvFyPdE/iPKVpYUgPoNNy9LZtlwyKrg5qpbKMQB9PC1x9ie9YBXJPanAB8duY/1omIZ01B
	LWcNDIHnwAOMgWKuRfpzoYkptiasgumhoFVYmgzvyh8TIdUqRToyDtbjyf8ixrr9oZJeuTF6y0b
	8vqPnqx9jmwz7lMYISX7n5y47Rj1Y9IVS4qE0+QIGqVqTLvW+vH6a9xBqfdHMv8a7/1LNubMFL6
	NCEpndaRYWqqNZ818A9oi4pvu7wQsC04zaqxNjXgfcQV9tz/s80mx5UppQCaayHVmcvR23QYE3E
	erUh4Q9bHTxoHxycKc1Oee1gPHfJHeMO5YIwt7z6nQOQ8BSD0V22/oXiBVWAPuFQYNRUIhcMzVc
	UJgE7dFunX/ZvbAoFjs262+nwAWaaY5ziGVXPj2f1+x1x5iEsUpum1BVQvWxems/X5234eoXKAM
	aNq7Yx9TwwX41B+g8u7p+uQKbDY/Knggx3ku7Raipfiz8GfT9rjNATgQhMf/XPxppAqtQHBNGVn
	0gfyJ9wsTCLD6A1phSfjRbHkWhfkLm+jCnkXln7HXmx/Uy1tN6z0Rn2/XD4wRw50fg8Pc3TrS4P
	m+LRpc6wsulqX7tlQc9PZ91O2yYXZiQjrSUhSPkI81uExlxY6NqxRZxs5MO2VnXW/58t2KRImVa
	1NiOxKaDMYk/Q62PMzgS73nz4T2VpIrGEhazIIygNneTQ=
X-Received: by 2002:a05:6102:41a1:b0:7d2:b199:6710 with SMTP id ada2fe7eead31-7dd908d579bmr1212561137.15.1797769315840;
        Sun, 20 Dec 2026 04:21:55 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247d3asm1049355241.8.2026.12.20.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:21:55 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: chengyou@linux.alibaba.com,
	kaishen@linux.alibaba.com,
	jgg@nvidia.com,
	leonro@nvidia.com
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch in erdma_probe_dev()
Date: Sun, 20 Dec 2026 12:21:32 +0000
Message-ID: <20261220122132.4030-1-davemadmaxxx@gmail.com>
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

Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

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
