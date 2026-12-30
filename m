Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662935;
	b=c2wbx+a8cXKDUXcP1R3QKrTk2wlc37Yiabh2OFAd2vbhTQM0gLEpzt7VAKF/oMXO/h/P
	 AQAUocYMS0IGOP6lcUGSAa915xqH0d5+2NPIkN+LzV6cvRaUP+jVb4cahHb6CTbKjjik6
	 NGeC3IFaj2RACmpMWO346w7Ty/ibaouuoha3cv3sgGGSNFIK8IYnYzfHiFXcNBz6Khuyc
	 Y4mY3lI8B3O/KKRYAeVvcDIlt8jzZ56PAI94H/w+Xz3/ARxtLuU+nVhS3IhaYEzd/sr7G
	 K07eogk4M5+c0vXwski9dr2XgqZVAkoGR4XH4dakbron/KXFBbm7KHiXZVHVWrsfJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662935;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ss0li6ounDBm+VHYb6uA2YVgFBYh6zaheTqlFn9u2m4=;
	b=sGKUxEFBBEyK7yaOMUfsLd6VSiWD8k7S0We1eg6oZdWvNGyQoyaZ0wu76PrMJm7QNrjw
	 R8DdPxWQjzQWJCOiKpa25649QqA2GKr5xdsvxtSA3pKQJBaLnqp2L2cJx9O9e5Tfbl0N0
	 s9xeDd6KKNGw70MpkY66RBZhZgwdkJp2CJd/sV9bom4VMb7Xlcpffrg916QpUL1mj5VG0
	 abjgmwp/Z1fU15nPHUQUhL9nOcsO62Rzz/x+R2THkVZHTfpG10jsjMwbRE3y2O+WQoqNq
	 Ns30NSzG/IxP0gzJp4ymypOyb/BbeCJhmHxbCfE/W13U+6j4krclhB3e0Km9+R5AcUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=z6HPJ++q;
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1A0606A31F;
	Wed, 30 Dec 2026 20:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=z6HPJ++q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798662929; bh=Ss0li6ounDBm+VHYb6uA2YVgFBYh6zaheTqlFn9u2m4=;
	h=From:To:Cc:Subject:Date;
	b=z6HPJ++qY1HfrItKUSgbPzyhHZPPIEd4FqT5lPqLa548uihxJ5yuHYu2ihRu/wa7i
	 lsyOVeArKKmE9T50DT/N09lFoJhi25IiOBiBCFbDgjLg9meFZyDDlDNXzawRhtNROm
	 /ynhU6p5ntJsEQrr7qoSgWQCCn6QV+vkCzhNULEg=
Received: from martis.localdomain ([218.26.159.112])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 8DB2E8EC; Thu, 31 Dec 2026 04:35:27 +0800
X-QQ-mid: xmsmtpt1798662927tyqoibgl7
Message-ID: <tencent_96471A26CC5FBA6D4169633C4BB2C9629406@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQZJfEes7MRlxTVQent96s1Ft9Lh3oeYCUKFfH+7hA
	 kfTuNCKn04JSdwDh6Tql6hO9/1hEZnQNkjWYaWFwtD1Bu44rcaMd2W0W9wdVJ6XpRZBRBiHCGOqy
	 GuU1IiKyU8z4kCNTAlkvbIYFl+2MalUEB99Kk1cMBGPQnb8+uZCK4X049jXpRbQypKvRepDuqQDp
	 cTjnvSftY+1HE3lCmWR8r2pbRsquvyq3CtDV2yGIPZAeCFKjSrlUXFzQqNawdjXiZ8O74pHxE+Zc
	 aF0EbgqtZY0eLgznTssFYMy2bK6aZSq+CSIqlFjom2DyqzuNu6JmG1zCBrD76z2LhzjWG2zOaqX/
	 ZlPap9yeEgLSZiVmcpFZDREDIMwAB1xnj94TQa5+BkDd8XO6P68DXErOHNAdb3kKe/kgP+wLPEPJ
	 BSiKwjnuswLK1FZTf1FluBRjabHzLzGySaM7BxcNPosh1Hxv19HzHyfRu4Syu8pjJ3XxGjVAZdZQ
	 x3DbQuKwVJJPgWBL4XPC6L656Wb3V1ksqmQu5qzp5Xn/ovAqhSZ6/6NTbNMD02mACv+igO9//Gtv
	 Y5dU0fYpocjsdWR8PBKFnM7zI8jeMQgo/JwjFoRG6yvX9Kln3Ami6pm5ks+1D1CkkswEPkTGELKu
	 k45QX3hazZBxckMfoKmQdpIFPKZmcggfH9CFROgsDjOsk2T3KWJYG8xC7QYN8d1VZ7tWkReJ/QB7
	 8asvArAHDYt5af2iXi7TGJtsC/cj1Q7ATRRA2NLnfAgA+rVYgi/zKnZHt0/V6aS4GmXh9GTmOKzG
	 02pEOIV7CYDQsJimE0xcsIpp368vw1raUPeDSCqTNvCpyd71/dhYzZacJ4Qc7P25eHFiI/LgueTG
	 T4usiDuPDEpq/KgjkU6mkdArIEdY3kgLQKJni89dxibAr34VTgPogetjsbyFO+1+HNIgwpJm5FyK
	 NP6X5NqIBMAxVUFtehyrZbXjtqP6sNpx4DBUAag10DF6XZNftw/+j5Y9YBwg+rY/6ygbxh854O22
	 RM23yutcVKT6N41+iB45Dyx/cx/BCWm4YTAiqQ57gLwtc0+yMIjun3hXF5hL6kwYe8l3vRYWJgGU
	 q837ehjWrqR6f4GlaWGdS+xkDMP7d+Y/d0aYeV
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Haoxiang Lin <1328216639@qq.com>
To: linux-rdma@vger.kernel.org, Zhu Yanjun <yanjun.zhu@linux.dev>, Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Shirong Qu <qc_n3ep@outlook.com>, stable@vger.kernel.org
Subject: [PATCH rdma-rc v5] RDMA/rxe: fix stack out-of-bounds read in rxe_mcast_add/del
Date: Wed, 30 Dec 2026 15:35:13 -0500
X-OQ-MSGID: <179866291361.677320.6062650590474139158@qq.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rxe_mcast_add() and rxe_mcast_del() build a multicast address in a
6-byte stack buffer, ll_addr[ETH_ALEN], and pass it to dev_mc_add() or
dev_mc_del().

Those functions read ndev->addr_len bytes from the supplied buffer. When
an rxe device is bound to a net_device whose hardware address is longer
than ETH_ALEN (for example ip6tnl0, with addr_len == 16), they read past
the end of ll_addr. dev_mc_add() also copies the extra stack bytes into
the device's multicast list, which is visible in /proc/net/dev_mcast.

Size ll_addr to MAX_ADDR_LEN, the upper bound for addr_len, and
zero-initialize it. This keeps the read within initialized memory without
restricting which net_devices can be used with rxe.

Note that this patch only addresses the runtime stack out-of-bounds
read; it does not provide full RXE support for ip6tnl0 or other
non-Ethernet devices.

This issue was found via manual code inspection assisted by AI/LLM
analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
attaching a multicast group on an rxe device bound to ip6tnl0 and
observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Cc: stable@vger.kernel.org
Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>
---
Changes in v5:
- Clarify in the commit message that this patch only fixes the runtime
  out-of-bounds read and does not provide full RXE support for ip6tnl0
  or other non-Ethernet devices (Zhu Yanjun).
- Add Reviewed-by tag from Zhu Yanjun; no code changes.
- Link to v4: https://lore.kernel.org/linux-rdma/tencent_506324AF2ED27894602EFFE1D8BE94C2C70A@qq.com/

Changes in v4:
- Drop the addr_len != ETH_ALEN check, which would have broken multicast
  attach on devices such as TUN (addr_len == 0) (Zhu Yanjun).
- Drop the NETDEV_PRE_TYPE_CHANGE rejection in rxe_notify(); it is not
  needed to keep the read in bounds.
- Reword the subject and commit message, add Cc: stable.
- Link to v3: https://lore.kernel.org/linux-rdma/tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com/

Note: AI assistance was used during problem analysis and draft preparation;
all code changes and commit text were reviewed by the authors.

 drivers/infiniband/sw/rxe/rxe_mcast.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_mcast.c b/drivers/infiniband/sw/rxe/rxe_mcast.c
index 5ca9211ab..94670908a 100644
--- a/drivers/infiniband/sw/rxe/rxe_mcast.c
+++ b/drivers/infiniband/sw/rxe/rxe_mcast.c
@@ -30,7 +30,7 @@
  */
 static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
 {
-	unsigned char ll_addr[ETH_ALEN];
+	unsigned char ll_addr[MAX_ADDR_LEN] = {};
 	struct net_device *ndev;
 	int ret;
 
@@ -55,7 +55,7 @@ static int rxe_mcast_add(struct rxe_dev *rxe, union ib_gid *mgid)
  */
 static int rxe_mcast_del(struct rxe_dev *rxe, union ib_gid *mgid)
 {
-	unsigned char ll_addr[ETH_ALEN];
+	unsigned char ll_addr[MAX_ADDR_LEN] = {};
 	struct net_device *ndev;
 	int ret;
 
-- 
2.47.0

