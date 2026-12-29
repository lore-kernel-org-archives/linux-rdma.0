Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536779;
	b=REMnO8yLz2mxn7B5O7nLdb69Sz55pwd8Jrg8n9SL9PxTcvd4R4C+M2jgCpfOA8AtDRVA
	 BhU8xVnJR8Y71uJAP1DZLQwq48in++AbOPurJ/SJVO+BtIVaGhAnH/DfZiTS1vckmqiWd
	 mINmkx9HTN+EGNzRxK/CPnX4DoxbWDzz0lI3HD0PrOwx2MfPUxyOjxBH6Vv+lj9gDpsiv
	 HsjGG8LhEu//BfwANsdxb2aEKC7N55KgMA6cfou5+0LRmvOKeDoT4I8yDV0ucL3RFru+W
	 yq4RU+zrSM1wjbivK++9pvqNj8usmZ/4oAIjlKOPrY61c+mdYYdvWcWeM0lDuRTuVLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536779;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=E/d8KP0HD2SwkKnsmBhzDZLZHaKWAdhePhElJShBR30=;
	b=kNjuBPyQtLy+LSKBZ2qX2Ma/T2x5N+s/atRT2lBxtKp4N+fsBFa1KhtccDayknVuVImm
	 HkERZdS9gsnsGnDcUsX77keTekNPlpIDIUBd4/jqcW7mcbywZA2bDvK4NE26wQjrIP0V/
	 t5nn/anbcc/NjxLFi6+92e5HpsNyG/dftUwsVdpGM9b9waPfLjDZ6KC+/dBcnuq5jtSIS
	 ilmNTJxW/RJbAlPrux5QbEt3YrD75omR+A3fsT61yqOH42pYfRGtgK2PTExYLYJmlszuu
	 PsdLiZd+TvUYWfk2lXdlzShL/UHNXv3hZv/jszBAS1slxA/8qBop6Auj5TfcEd/W4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=DG19RFNV;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E85D606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 09:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E85D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=DG19RFNV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798536773; bh=E/d8KP0HD2SwkKnsmBhzDZLZHaKWAdhePhElJShBR30=;
	h=From:To:Cc:Subject:Date;
	b=DG19RFNVjvdX4bxbv15Jc9e8oEDKtFosfNvsNwGZHn23KnU8cWd6Gz/u3DWjacGTO
	 b92EbDrl4LPzmWGd9wPzijfWX6V783YtFs4FzfW7IUJNOhz0S3u2OsQ8W1OnQbNtYU
	 DEUkxhcLNgdW5P8MfPx94tdzpS2Cr60XpQPLCh20=
Received: from martis.localdomain ([110.178.11.222])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 83184419; Tue, 29 Dec 2026 17:32:49 +0800
X-QQ-mid: xmsmtpt1798536769tfzyaexus
Message-ID: <tencent_0280C9528B211E7B98027F8AB6B5A518F108@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQZ5IqAkFGK/dqBnUfaX6HARKaukn2reQ1eYmFflkg
	 yX7LBtjCCnY81kcCROyGu1VRilsMa+DArkMHU1YwXmDDejRR3YP5xNL+LU/ZWDEYUwS6u79Hf97W
	 qiZ0i0LZvSnm7+WXHsUG0NZqv20jox7RWk27T/I0RCI/dfkxnvxKsHlCjMelDUAZ8O1Q4Xke4NPU
	 z5oXf+fKNEdgtntKEUY7PnV5D+H+6tGm+O7OtkRkHObxb/+LNlZ0OweBJ39/W1HgOjd+gklrpPnR
	 CLfM3XQ4RcStJzRaIQTtpO35XOGaev/m1UAbzCBCNIhcfHJwAv0e1Yb7jpYdqr6gJbZ/TbCUSh0E
	 Ha9XDlpyU5tXP0DuymSAtBnmczK5LI01ViBA+g47N036b9Mmn3glmq+/o3vz7kSpkp26/PG/ZYEd
	 PPJr7pdMyHiiaoDI/SeyZdCC5SZ4mrybT5YgppkLn3JhdVdcumxlcx/kYUPvywOOTJbkDEjA0dnC
	 THwH0cp97fuSKe/gMeWoZNOngiVS7h7SjuuqcQ6DTkkTsZdgEw/bOTvbStm7tMECfs7XC0uH4ywj
	 mIRgO+UTCLufiEcg49bEQscul+4xuz84WUJEfeWhQEtYh8895008xLaxNFJTph90QqslgCymJQRW
	 Sbx8KDOMs0n7YJtXiO553VNqkd/564AmKFHtGPllKIBAzRVyUcQvoHx2H/+Rh0Ak+RgF858wlNyw
	 y93RwmzMa2AfDqQksXZaQK47p7eG+ia3QAxrptkDRwT1ClAL3mirgOlwi35u86Jb6GzkRhAnWa2z
	 AVA2K0k94yR4bHwnKN70HpsoHmoJUy/cb85+coHROR7YUY3iqEwDwu43ruUpMYlM5Thz4zqvaLYE
	 SWJYXJJcbP58AWikMdKbf3XQKMHTmMT7RWumW3FUkqzSb28Feji9Z7i8IAqtP7kutd+1yMsiS33z
	 Nj76FWw37HynDlo+69yzEfEhPi9LEzin+BkzUUXJB6lwDLozCM3nue1ste+moVRon2MnPeTNj28r
	 Rp1tSaDZZzBh4LQHQeO8/xvtxK4KDfjrT3QhGPJ7Tx6SuEDTW7eOQzx9449HEYdOCuJt4i6Q==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Haoxiang Lin <1328216639@qq.com>
To: linux-rdma@vger.kernel.org, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: ShiRong Qu <qc_n3ep@outlook.com>, Haoxiang Lin <1328216639@qq.com>
Subject: [PATCH rdma-rc] RDMA/rxe: check ndev->addr_len before dev_mc_add/del
Date: Tue, 29 Dec 2026 04:32:57 -0500
X-OQ-MSGID: <179853677707.2398164.13371471637096530481@qq.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

rxe_mcast_add() and rxe_mcast_del() allocate a 6-byte stack buffer
ll_addr[ETH_ALEN], populate it with ipv6_eth_mc_map(), and pass it to
dev_mc_add() or dev_mc_del().

However, dev_mc_add() and dev_mc_del() read ndev->addr_len bytes from
the supplied address buffer. When an rxe device is bound to a non-Ethernet
net_device whose hardware address length exceeds ETH_ALEN (for example
ip6tnl0 with addr_len == 16), dev_mc_add() and dev_mc_del() read past the
end of ll_addr on the kernel stack and copy those bytes into the device's
multicast list.

Validate that ndev->addr_len == ETH_ALEN before calling ipv6_eth_mc_map()
and dev_mc_add()/dev_mc_del(), returning -EOPNOTSUPP otherwise.

This issue was found via manual code inspection assisted by AI/LLM
analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
attaching a multicast group on an rxe device bound to ip6tnl0 and
observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Co-developed-by: ShiRong Qu <qc_n3ep@outlook.com>
Signed-off-by: ShiRong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
Note: AI assistance was used during problem analysis and draft preparation;
all code changes and commit text were reviewed by the authors.

 drivers/infiniband/sw/rxe/rxe_mcast.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
--- a/drivers/infiniband/sw/rxe/rxe_mcast.c
+++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
@@ -38,6 +38,11 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
 	if (!ndev)
 		return -ENODEV;
 
+	if (ndev->addr_len != ETH_ALEN) {
+		dev_put(ndev);
+		return -EOPNOTSUPP;
+	}
+
 	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
 
 	ret = dev_mc_add(ndev, ll_addr);
@@ -63,6 +68,11 @@ static int rxe_mcast_del(struct rxe_dev *rxe, union ib_gid *mgid)
 	if (!ndev)
 		return -ENODEV;
 
+	if (ndev->addr_len != ETH_ALEN) {
+		dev_put(ndev);
+		return -EOPNOTSUPP;
+	}
+
 	ipv6_eth_mc_map((struct in6_addr *)mgid->raw, ll_addr);
 
 	ret = dev_mc_del(ndev, ll_addr);
-- 
2.47.0

