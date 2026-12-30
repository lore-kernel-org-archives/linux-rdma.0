Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614322;
	b=4PRArU4y7p/XSqLOlTd4OYOVhL80wa8LG7m3i4HNH4PEdP8hjuKVUPkaNsK4pl8DGEff
	 ngq0Yv7NjowrYz6qXlliA5avD8bng2gyyCALqPFFnQEDuXYgfd4j2QP285PH0TWY0c+Qy
	 Ki0qtIBv+P5+PF3KKi8mLQfwdNT9e8y6bcIEF5ae2EIf1eIQSjp1R3XgyUL418Dh2eyWN
	 NuxXtV0rwqhFptuhoKkEuBfgv7D9oLgaXnmIUCtofoaGEQW/RGkSuHk/j5bh/x7S5Iq/D
	 kOcH5KynlWa2qyrUHOJKtSZTaJrDlzRwlhpvSrDuI3ET9RRkj7PSsEgW24dAhwQISWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614322;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QtJITUolQ8iCOr6SeF6kiVboDU5d1wjuwDlAH8zDLbg=;
	b=LksY0MIca4aGWg6dGt1qHwFeDNmkBfZWMTkMLpOBtrbDgpziRyRKpGJmD+pgflc4WUxh
	 34YhKqcaVpfMfkeE4cA09fs8smZfzN6eCHTWFTQJH8J38pn5Ts+3SfbbOMrH39GXRH/fQ
	 XekK5+DKq0Qcmx8Yr70RJr/UXmOzKEBQJPZLExFh7FUQnnNBlyGTKIfJ0lT9u8mD39JRf
	 pbYTXMgMo3RMSxLi0v5Qz4ORpUboeSnYbyIlPDkoHRxf+zCuwn2AbUzf4VGFlHCvgoPAi
	 ycLkC1F7KRzmUomVGBHFSLycC1aOUG/ulxAeCN8Jfi1D00ir8bcoS20Ig0xlYDNEUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tf6PY8iY;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB67606A31F;
	Wed, 30 Dec 2026 07:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tf6PY8iY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Qt
	JITUolQ8iCOr6SeF6kiVboDU5d1wjuwDlAH8zDLbg=; b=Tf6PY8iYkkYXUmMr/f
	fc2JaNlV0MpKefD9xXp4YNxQ78aN2S36eytqOuj4hDon/vjad+GjdUTTK8Da/6ph
	yCQ6i4t3qAbgoLoPmHz1W7mFW/eFcZTeIXQPNQNmFVIuYuFccslqKoB89r69pXOZ
	2MwhIeueJoc3ewckMDL3TcBx8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDHpREhrTRrZzdNSQ--.1911S2;
	Wed, 30 Dec 2026 15:05:06 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Li RongQing <lirongqing@baidu.com>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/mad: Reserve hi_tid with XA_ZERO_ENTRY before registering
Date: Wed, 30 Dec 2026 15:05:04 +0800
Message-ID: <20261230070504.2571168-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDHpREhrTRrZzdNSQ--.1911S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFWrKw1UCr1Dur1fGrW3Jrb_yoW8tw47pr
	WUJa4UtFyDJa1Sva1DAw1DZrySya4xWay8ZFW8Kw1IkFsIvr1xKrWDKFyavFyakry8ZF4q
	vryUKw4kuay7CaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQNVkUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gJbq2s0rSIqzgAA3o

ib_register_mad_agent() publishes mad_agent_priv in ib_mad_clients via
xa_alloc_cyclic() before registering mad_reg_req under
port_priv->reg_lock. If add_nonoui_reg_req() or add_oui_reg_req()
fails, error6 calls xa_erase() and frees mad_agent_priv immediately
without waiting for existing references or an RCU grace period.

A concurrent response MAD with a matching hi_tid can look up that entry
in find_mad_agent() under rcu_read_lock(). It then bumps the refcount
from 1 to 2 and dereferences freed memory in ib_mad_complete_recv()
(use-after-free).

Reserve the hi_tid slot with XA_ZERO_ENTRY so xa_load() returns NULL
until registration succeeds. Publish mad_agent_priv via xa_store()
after dropping port_priv->reg_lock. The slot already exists, so
xa_store() with gfp 0 cannot fail.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 9a41e38a467c ("IB/mad: Use IDR for agent IDs")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/infiniband/core/mad.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
index 8124e0b5a87d..6c8731a1c136 100644
--- a/drivers/infiniband/core/mad.c
+++ b/drivers/infiniband/core/mad.c
@@ -437,7 +437,7 @@ struct ib_mad_agent *ib_register_mad_agent(struct ib_device *device,
 	 * function generated the MAD, so we must avoid using it.
 	 */
 	ret2 = xa_alloc_cyclic(&ib_mad_clients, &mad_agent_priv->agent.hi_tid,
-			mad_agent_priv, XA_LIMIT(0, (1 << 24) - 1),
+			XA_ZERO_ENTRY, XA_LIMIT(0, (1 << 24) - 1),
 			&ib_mad_client_next, GFP_KERNEL);
 	if (ret2 < 0) {
 		ret = ERR_PTR(ret2);
@@ -487,6 +487,13 @@ struct ib_mad_agent *ib_register_mad_agent(struct ib_device *device,
 	}
 	spin_unlock_irq(&port_priv->reg_lock);
 
+	/*
+	 * hi_tid was reserved with XA_ZERO_ENTRY above, so replacing it
+	 * cannot allocate or fail.
+	 */
+	xa_store(&ib_mad_clients, mad_agent_priv->agent.hi_tid,
+		 mad_agent_priv, 0);
+
 	trace_ib_mad_create_agent(mad_agent_priv);
 	return &mad_agent_priv->agent;
 error6:

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

