Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410399;
	b=Hx34reM91Mefn63NzZFNS5h0v2/8ZsKRcjWKgZoha08P9dCpGKi/Vhb6BS07VrcKkrWI
	 21J80H5wINhWKSVoylkmyHAJiNQP0z4i35zAboZUefxjFHyF8HUPTli/hJM9oJ3Wgd9RC
	 UJyfykfcyaVAIPXItoWlSJBUoTrndAwaHtg5P+2DcE8zh2R9M/Vklg+UrkJNIV9wrnHN5
	 +SOEI/oRSG1HT0i3WZcju6p30kelykCyP9AI47uKU3FVQABBKoLFFQwWRPEZiTJ4zYd1P
	 LZGUoY81aaWN1sy2tfuP/SK2vfubp/OTJVILIHIbqJYOH9cZS+/IZL+RgRINe8wutmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
	b=mjfyBhXKYKo40tEhcK42Duo//jss2mhBQQpyQyoO3CXBQyTMfntIlXtS0inw4cKTlB9F
	 laX0V/uz/UZQn+SfBbZ7sONpj+nJD+gE+wK9gvq0q9z1pjQwx/CGVFNpyEr30qceaDj1R
	 0im6nqDaN95RKa1Pxx354W2TCQK66Td5HqJ6N8KTA7vkdMAiOvK3F5sWh8xroRff/B2NB
	 yPS/4BIwvaDHXKh9SGqX7IRZ+mK/KpOehC4rMVOjboPXpoMW7fqfeOHBrvLIZt8HVwvo8
	 MmQiF0KbQSkZcieb/TnjZmjBu22ggpqpv14flNIQS+0oWAFReBt7T2B85EP9yUIuc1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAB538MR;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E78606A32C
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 18:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E78606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAB538MR
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1077715f8f.3
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 10:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410397; x=1797015197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
        b=dAB538MRbE4BAGEZYYD8kHUN7g5J9wIgnf5Eb/yg5oUFe+HbYq0ZGyE1e7kxDFvP/5
         LNE45m/2MadjKxrPoYYXBVhe4vn1g234iLHA1TjbBtFJlnRQrDev9EMYo7qJOfaubxll
         qBoVTc9BHVzSIP6zWKTGERbEcTVlJLgp/e0a1QqmmJKBKQOUg28Z1Q7SSEGANFGNikqG
         PQFQp87jxb/mIUNDVfcZRCKlOCq7uDoSwXY0X0XVSwdK7BWAUcm8qBfCHOrkOfb38LJf
         dZiOTdMzbm4prPFIWsbjAVtoXUQxMKy+lbj9nSzzIOlKAbZ06VFnzSNhbLCWpy+KEdzQ
         lSAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410397; x=1797015197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sqi+ajOOgB/eik33inC6A7IJ2WNsXV1FvgA01ooCrkM=;
        b=O19P1rRfrZnPzmm1CzGNb0JcQDFcVI6S+os9dMH4purXa9aRE6R5qeiD1PhpnD8wjD
         bfvanfKGVFpsT2KL6i81UHs5tkNgmjLh2SwxFRnY+ZaanwONPB9bXlpGQc88bPgOjYVr
         gIS97TW6pqGmRNlpW5hrk/nxeg47/kVRwsJZfOzdL9oN+ix5EgaHGYBv8HeVpAWz4/H6
         pmNrFqLIA7rYIQwi17k8nrQ8l9GswUtiawa9Kut0q+EE/LZC3Nj2gXv56f/iblk2hqUg
         Fq4MiVvUOKPhM6746kY5Ai+oVyWRTltD1gNARKcMWE4VqQ/2laN6XG/Ro2Evr9Ir7288
         WrGg==
X-Forwarded-Encrypted: i=1; AL+hErEn0EUZAbA8MPri5klAdnQkp1mE2weU1XBfVPSv55l3C0TVK92dKYfE8x4Z4of+w56h++okwHX8I3++@vger.kernel.org
X-Gm-Message-State: APuU4Z8FtF35D7LEKQoJ4uyrPE7KywAXWvAv1pc19CEbTFeiMX7xqGOF
	ghA2H4VpvNRKK2koYQzdU0UrF2JT65cjyHYxFVOM6QjU6G/QjESuQCWp
X-Gm-Gg: AZFdTZeJlx0+h+EjJ7slDlbcg6hq1zRFkgpgD8wUD+8MJ7tKh3kZYgv6z8dBUPlHSem
	pJXpfxHSX5PU3N/RJQZaik/KWwZ7f2UzDYcg4ckL+/k+bIB42ttXXSqZnr/yHblYHfYGd7tErMY
	z6XfPHh62vWdDaRiPsRMPONzKb/5VmoRxZmz9F7y6LRqnGPGAeYeQizei3HBWqwdQ51kSsWfi2e
	0fiwxo60JdvbILG5luYQ9q1NjUsYYt935CL+J4m/ZbDQUIKrHjeG+A4vquL7DvvFqoa6SJFXCO8
	wQWeIWKT7+Uw2WGodmqhPcRuqhJCzQI2i4UzthxdwQp0crfRzx/5nggElOScI5Z7FgZpcYKtTqf
	btTr8yd1De68vV61PNSUffMdZtQ7UFoXeQLVwstK1MXFgQ8NJZWVpYWTSi6D4wA/lv4KIIxIHz4
	0bQhyNxF8irwoA9SlUZ4jjkxYkihnlJW8xD5d53XhnaMlHTGX+p0R0kNv6gwuCrLeXsmLcuGvFL
	V9zkLSdZ3A4BjFMS+n+F8DM2ln6u78aVIMdRE6Bpcdo+ddqGRy3YJqh1ukkbPTSGCO/hrlQ9YBH
	7cXyEetXRkRW7c9bONDy0pONxbplcWIPhqS0YYlYEH1Ip0A2+NyHMRFSecwKqfFexz0GqW/OPR4
	2XoRYalRjBKYndKfTAcMQKfIW3gG7GGkhLvpOZZlh70WiJMKFwxiuRw==
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr58964565e9.27.1796410397185;
        Fri, 04 Dec 2026 10:53:17 -0800 (PST)
Received: from varodek-gpd-pocket-4.tailae96b8.ts.net (mob-194-230-144-43.cgn.sunrise.net. [194.230.144.43])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm70336315e9.3.2026.12.04.10.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:53:16 -0800 (PST)
From: Vaibhav Gupta <vaibhavgupta40@gmail.com>
To: Bjorn Helgaas <helgaas@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Bjorn Helgaas <bjorn@helgaas.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Vaibhav Gupta <vaibhavgupta40@gmail.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] net/mlx5: Use generic power management
Date: Fri,  4 Dec 2026 19:52:52 +0100
Message-ID: <20261204185308.6819-1-vaibhavgupta40@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <dbcb3cfa-25e0-40c8-a3fa-e381a8db5445@nvidia.com>
References: <dbcb3cfa-25e0-40c8-a3fa-e381a8db5445@nvidia.com>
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

Switch to the generic power management and remove the usage of legacy
(pci_driver) hooks.

Signed-off-by: Vaibhav Gupta <vaibhavgupta40@gmail.com>
---
v2: The patch itself is no different than v1. v2 because it has been
resigned and compile tested after rebasing it over linux-next-20261204
and torvalds-linux at commit 8dac6df92a2e.
---
 drivers/net/ethernet/mellanox/mlx5/core/main.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
index 0439fcfb9ce5..faa6f16fad9b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -2209,8 +2209,9 @@ static void shutdown(struct pci_dev *pdev)
 	mlx5_pci_disable_device(dev);
 }
 
-static int mlx5_suspend(struct pci_dev *pdev, pm_message_t state)
+static int mlx5_suspend(struct device *device)
 {
+	struct pci_dev *pdev = to_pci_dev(device);
 	struct mlx5_core_dev *dev = pci_get_drvdata(pdev);
 
 	mlx5_unload_one(dev, true);
@@ -2218,13 +2219,16 @@ static int mlx5_suspend(struct pci_dev *pdev, pm_message_t state)
 	return 0;
 }
 
-static int mlx5_resume(struct pci_dev *pdev)
+static int mlx5_resume(struct device *device)
 {
+	struct pci_dev *pdev = to_pci_dev(device);
 	struct mlx5_core_dev *dev = pci_get_drvdata(pdev);
 
 	return mlx5_load_one(dev, false);
 }
 
+static DEFINE_SIMPLE_DEV_PM_OPS(mlx5_pm_ops, mlx5_suspend, mlx5_resume);
+
 static const struct pci_device_id mlx5_core_pci_table[] = {
 	{ PCI_VDEVICE(MELLANOX, PCI_DEVICE_ID_MELLANOX_CONNECTIB) },
 	{ PCI_VDEVICE(MELLANOX, 0x1012),
@@ -2286,8 +2290,7 @@ static struct pci_driver mlx5_core_driver = {
 	.id_table       = mlx5_core_pci_table,
 	.probe          = probe_one,
 	.remove         = remove_one,
-	.suspend        = mlx5_suspend,
-	.resume         = mlx5_resume,
+	.driver.pm      = pm_sleep_ptr(&mlx5_pm_ops),
 	.shutdown	= shutdown,
 	.err_handler	= &mlx5_err_handler,
 	.sriov_configure   = mlx5_core_sriov_configure,
-- 
2.56.1

