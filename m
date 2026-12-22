Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945510;
	b=cxHe0NgxSAYHqX0N3viFs/fnPMeDo4RbXogPJ8DfhJDbXIoLTpqQYuOXVakFVsOD4kO/
	 T/NN7xzY8dscoMH4X7vghHS83L+SrcbNFNFBGU/Dpg019Sa0x+J48JFV5ZSkgsLZgWCzd
	 SlN00FNrLk2KU4ATZ9xAtZLU5cm6wUQP0Qul2dEI9MqbubM+09HQFa3lIm6fKM30mENfb
	 WdLdeZQUtYlqRqQ/LBtLqMsd8pMKUmXTKxz/OFRWaZwm437I9Z59Y4mpYBAFVfv5NqkBO
	 zUBtGFAtbX0v2WTv7MMcrYeScvPswAsAb29Oo3Obp5pxFX+py3f8B2Ooy165EW7j/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fs/FaxkpcWnkRSdUj7jLS8IK2bVehHYELrcyHrXrLmY=;
	b=Llu7XYu+O9NbdMGD+s3vOEmatYtQzVFvCees6oqpFLzb2PrM53VJDw6llJfB2GhvMeQZ
	 /0X7dz4KCjAWsLDKAERALygkAFDBA6Frs1KRAeSDGdijLs5Xco4BMkN9sY+8NgTeqS4LM
	 32LjL2YVYUJMEf6Ozr5vjvOUTPVKI/s5t0I18QbBICszVX8Uf/282NktrbuHSJLousdvr
	 LMVD4pGhMyOLW3wmE4ujl9Wf2dyU7zlCEGvSMCRVt5c+iAuip4G8JDKD9jYAcQt5C7Ujy
	 N0sdpzNkO1xHUHQGdmmYvFS0m5f5Ex/lxMZ/NPd+xVG1l8QE6RuvKtK9f3xicaURQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eS//yuIe";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698FD606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 13:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eS//yuIe
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7697315e9.2
        for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 05:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945509; x=1798550309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fs/FaxkpcWnkRSdUj7jLS8IK2bVehHYELrcyHrXrLmY=;
        b=eS//yuIeZO/EvYTCXfeXr80bqImTvsoPyUKb5AewXiOwlTxL+FCWSu4kmsPt3lV4Pn
         XKnLWhEB8AJNuNYRu1P7TfSNFyWP7BVHVcx32pyxGdce0TbKNW8yPovRZEI4GslVGavD
         /20qsVE95tgw3yWs56Bp4hFxmzOSKQw7DBiAKivY0nHVsn1YLima+ItSVnLpWaCSEM0v
         lEKD+7e7CS5lwirzCOT2p/Cy3lGCEPrwFFShlfE9WJzQzO/lhlsAxqeqEKD2A5eyBC4C
         7kbH8w3vI33w33r4Jw9NU4LkJeEu2KvJ9vbTHLHD+mKiV2DaK5Oe7ixxPC3lHZHEosZs
         aOwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945509; x=1798550309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fs/FaxkpcWnkRSdUj7jLS8IK2bVehHYELrcyHrXrLmY=;
        b=o8agMR98D/RLueRfgYvKUd6rfsp4rUdi0lYIYq/l+isofuxzV2brj/YUAOd5R5S1og
         NQLOrLL5sAs9KcxLYY25I/0WYNjkE/zkDT9WZG8HzExC1NLqDKbeiTHHsbbVR7HdJ4Qk
         RrGcPsfUfrZ/RDEXbUY9+ON3IlJwNospNlLx4UmSQNGlOA0tlSYAOSwhHBFZqpRM9aDG
         aKA+JduKM2+Wc6cyGxYo3Byr90kJM4lhvfVcgz3b+NJc5Z1QcYvvZxthg23jYBBzqZdb
         EIkL0cs12oQwXWVXJnAheba2IKVT0ijctpFGQ/XcNd3jf1gHkzCAMgyEd6sr4qbhgLfS
         qNXw==
X-Forwarded-Encrypted: i=1; AL+hErE0tatLLdc0nqKo6jdCHSnAiwEo8OB7So1jkYwsf2VNnIAcCpkIlMI8QWKvowsb2KrxS8IT4N5XuFVl@vger.kernel.org
X-Gm-Message-State: AB4q+uEiOuipa3FH7XY2xpaxLNHfmXNZGVXikX0u1HTZu2FPT6EvUR3S
	OMNpvNPprOx5D8AXMnxtIqwZgDNXogHmU36fPWjAafk04L1zayQ3k4r4
X-Gm-Gg: AZFdTZdMvOtd963vE6zsvY4y714Fkc7djQv9GbgRfaAUqbsOGYn/IxFfvk+X3AYA6Tv
	GlmfLan20JgZF6FKLLO+PvIhoRIkLt6dyuQlcX2za6MvY24GwPrdCfQEItlwrpeT5Ru7L9Vr8/p
	os/q6ge4P+0ken3L24j+SltLT+e3CfTMBH1FsBQ35G0iqgTb7t+k9JvcYSDOIQyuVC8qS2HNJho
	NDXAuUaMQkOpkmM5ksI0KfQ/RmZW3h4xLLCtzPOmNxYe1iRJh2DFgJogGSVvK1OYvnnqdw7O0FW
	U5UC0xkITfEx+44lQs31cC5VUwKQuxJbOPsaKcJuvpOxDOHZ1VBNRWmh12RhYEYeB5/bjNcRs+N
	fyLKK2E5kH0K62tEFb3PjJqhlwXLR1LwcGMpiMF7gU036hsdbWw0ROQuc3B2RRuWctXEw4424Zk
	lguptCbPZUmCFyhNNsanqI0kdHiFKBygtHalvHHj9qCgUpfWBv5evrFINcpPyERu/FiaYWGQVSR
	WHOQ9HrB61jj2uUxCHbQ9gS0l1u3GZzUG/Na8oHOzV4L+dH3LWjVkgNJ5ADaYOYJkuPTDuHKT2J
	5wAjLqoZNgwBo6UibGGWzkOHCRFyT3sC5wVrJcCjSCcNRLu8q0lEn5ETi5iHAKAq59mhSu2Xx1Q
	LC0Mc76PG7gAX3hlzvV7fAeK3fDCsUaBg
X-Received: by 2002:a05:600c:468e:b0:4bd:c852:6e2e with SMTP id 5b1f17b1804b1-4bdcf8ce5eamr41989645e9.21.1797945508747;
        Tue, 22 Dec 2026 05:18:28 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm288204645e9.14.2026.12.22.05.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:18:28 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH net-next] net/mlx4_core: remove unneeded local variable err
Date: Tue, 22 Dec 2026 14:18:15 +0100
Message-ID: <20261222131815.49288-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Remove the unnecessary local variable 'err' in
mlx4_SET_MCAST_FLTR_wrapper() and mlx4_SET_VLAN_FLTR_wrapper() and
return 0 directly, matching mlx4_DUMP_ETH_STATS_wrapper().

Found by Coccinelle (returnvar.cocci).

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx4/port.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/port.c b/drivers/net/ethernet/mellanox/mlx4/port.c
index e3d0b13c1..d4e3cb906 100644
--- a/drivers/net/ethernet/mellanox/mlx4/port.c
+++ b/drivers/net/ethernet/mellanox/mlx4/port.c
@@ -1800,9 +1800,7 @@ int mlx4_SET_MCAST_FLTR_wrapper(struct mlx4_dev *dev, int slave,
 				struct mlx4_cmd_mailbox *outbox,
 				struct mlx4_cmd_info *cmd)
 {
-	int err = 0;
-
-	return err;
+	return 0;
 }
 
 int mlx4_SET_MCAST_FLTR(struct mlx4_dev *dev, u8 port,
@@ -1820,9 +1818,7 @@ int mlx4_SET_VLAN_FLTR_wrapper(struct mlx4_dev *dev, int slave,
 			       struct mlx4_cmd_mailbox *outbox,
 			       struct mlx4_cmd_info *cmd)
 {
-	int err = 0;
-
-	return err;
+	return 0;
 }
 
 int mlx4_DUMP_ETH_STATS_wrapper(struct mlx4_dev *dev, int slave,
-- 
2.53.0

