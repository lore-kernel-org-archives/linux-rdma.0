Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505219;
	b=n9iSwFo0ltKxQ93/3kAXiAWCzTUJm6unKnWWeu7yeT1BOtKqpCbuP3pYr/aB7LRR+y/r
	 5JSLQUAj/ZMm/0rUBFrnuxG6WSFS5go6ENjDf5FtpTFa5xeolbvP6Yuv9BTXAq/wmUSAv
	 Y7BOjhNi1/f7WwjXenK7nYKK/uTiMTsMFoBVVJB8g4Ohc59oOvTp6tAMRYjw0K/DNSG95
	 wu5EzbK/S3JQD5ZMf5F4dgxyPTVm+FLM3bIKqgeRRqCkmm8UUc1sLsbMaIWrm7d2KAywP
	 1wdj5aWMhfrivQ7JXtd8oU+bx3ydL7HwajGB9dAo/fY9TVHK2Qm//VQH6OSWXEfFbqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505219;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=SiIbSJ6g2vDumBchEpsnR2Z3xvxOzm9YqmojuzeqhjA=;
	b=kMdEbUGtosh1p/U67w2EyUv63k/30j/L3I+0Aw0/P7JHX1MGlPWtIQTacsvwJxTTB8O+
	 voX7098IPFO2AYKmsHWfrxBNYCcWWMb+0zA7arxQno9sFNix3vZn9qkRX80m5z4uWShyV
	 iqoVNpdYLcJ75KCYjt/8YnOLyAJSlq9Bs5rxy5FMm29r5MSy+mwzqexIwypjVeiyqKdoX
	 34ol+BgxoE8I1isUt+mlLzfXzZuQrCfPku5VdzZyFxw+wq2A26z3BHCCiju9lTkiv0fVx
	 W2sdrQyJ+KAI1oOW5B5TjtAblU2J8zeaR5yoZnxESxel6nTUIXvymKqJ7H9uvGdQRhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Zr7SdPsO;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467BD606A33D;
	Thu, 17 Dec 2026 11:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467BD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Zr7SdPsO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Si
	IbSJ6g2vDumBchEpsnR2Z3xvxOzm9YqmojuzeqhjA=; b=Zr7SdPsOj3d5rrMCe8
	mMqJ6JLVCcdVciydSoBoGsiTl2hjiIxU+gOcIfEB1VX+LX/LsXv8sA62t1NDSZJu
	LcIQSNzBZBQZILT4v4VVA+zMRiIUZPv5JFpIJLsrnDjA/UZRLTdgl6/QyZC+OG64
	Y7sccCAy5Ut51ewZaUpKRKxVQ=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3v5qYwCNrA1a0Pg--.14203S2;
	Thu, 17 Dec 2026 18:59:38 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH net v2 0/2] net/mlx5e: TC, Fix CT cleanup for NIC flows
Date: Thu, 17 Dec 2026 18:59:30 +0800
Message-Id: <20261217105932.3833168-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3v5qYwCNrA1a0Pg--.14203S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw4xCw1fGF47Aw45Aw4fKrg_yoW3ZrXE9r
	WagF1fCr13Z3y7Kws2krZYvr1xK3s5Xrnxur1UK3W3Xa40y34DGrs3Zryvqr1Iga1xGryr
	tFnI9w4rAryIvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_db15UUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Rz6mmsjwJzsEAAA35

This series fixes connection tracking cleanup for NIC flows in mlx5e.

Patch 1 releases the CT label mapping when a NIC flow is deleted or
when flow setup fails after acquiring the mapping.
Patch 2 uses the NIC CT context to delete a CT action, avoiding a NULL
dereference during a switch from legacy to switchdev. Mark Bloch found
this during review of Patch 1. Thanks, Mark!

Compile-test passed.

v1: https://lore.kernel.org/netdev/20261213054248.926697-1-fuwh1120@163.com/

Wanhui Fu (2):
  net/mlx5e: TC, Fix CT label mapping leak in NIC flows
  net/mlx5e: TC, Use the NIC CT context when deleting a CT action

 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
-- 
2.25.1

