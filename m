Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658840;
	b=pvOsehyrKUf0EulRQtN9R0ryJN2BA0b2VjZN4yq8QPjYZIcMszE6jxHNpMZ0OCPKgOd8
	 YCnZ6oGT0b/90gU0elZABhYoi6Fk9x8/NEPPJxAc3pbWoUH6KYj54hVaXIRGuMIYBfhOY
	 LI8RmpSdtnMYa9r7p4RNbRYixt6pCQJ8NHc+MEqQdOYngzQDDxcU4i7tmb788diZGPBaC
	 yVTkRkrru2NzBIyhAuXdMtlwzLodNlez54MGomJo0HH5libvrYldFY+L+7wHLZHoTHCsO
	 VbSM7mlNqaez0V7eo20PTN/xpfCblP65OQEhKvyaDAqCI3FUns7oc4AJaWHnccLxjww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658840;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fwD1Z/Se5SKam6uMBFKIKzhcw0sdk4tYGlmt2OqZLTA=;
	b=jlHreRZScmhQqcM5LO6xGL64vwshY1uAs/A8R985Gc/PmWMFUBXwgE8Smejua2xQj3HD
	 Gw1ASEB17bUb9ELBkMPiU3G+7+J3MFNgvyB8p9ipEtQbzVsNEnCfjmNneFoZwnuxClDSL
	 N70khrpP5IxTBGR2BDb+43+rmHKx9NQZNj3XIzijXf9blFeeAcxyZP7nbNkpCIYN+/kXV
	 pqG23KrWa6ec7Hkie/mrVElObzVVVjCOcwdZsQqQqaJQtCc3/b+tMc/jkIv1MCzk3fCzm
	 MOvrrx4MiPaQeuPhcnoI9EqNa+hDVH8zveuY+JbNhrNvygq7U9ieXMSHMv2hJjfiQow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pVe2Gs+G;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EE3606A31F;
	Wed, 30 Dec 2026 19:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pVe2Gs+G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798658828; bh=fwD1Z/Se5SKam6uMBFKIKzhcw0sdk4tYGlmt2OqZLTA=;
	h=From:To:Cc:Subject:Date;
	b=pVe2Gs+GgKbzf9xA/vAqWXoXJndVXbk1GwtnfKFC+IdtKKmm6OfCtYDQQ6y8y8bie
	 NRm9ll4ltkPqwdnrGUcP36cMYYK6iBb9tsYN6Dn455E9CY6tt1QMjz+lPi5VzVcQxo
	 8cEF1m+0Rnnsjoh6MoyY2PN1wpR3QGd0vnADdSUo=
Received: from martis.localdomain ([2408:8427:9c90:7c99:cdfb:cd39:9461:5a6a])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 6C6150ED; Thu, 31 Dec 2026 03:27:06 +0800
X-QQ-mid: xmsmtpt1798658826twvkcuwhu
Message-ID: <tencent_506324AF2ED27894602EFFE1D8BE94C2C70A@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznhP+wcIZd4o7ClNLYFkReqrsib9jqsAvVfKYr1aPbBdnFE4pTzl
	 AGdBNR6MqmllFvqWwxUD2E/CTUMqMBtlYJEdLHP6Fz8/ovX0+rhCTWAfyj8obH4x9luM3YR/xKoo
	 nNBZg8SIt5PljuAQd3lDw7PFxiOgtMZqgIUI/ZCwwcHWE9/QCUV0L7dL+OP9N1/qrSjOJjA+hGhu
	 3J3J74/hawtxB2jD01x2AE+PaorV1CDBsOc7r+83GU3yRjqGoUnZqRb4xxGZtS6RqOWayungJQtU
	 vwrLv083VPSaUSXLstAGMTASjd5zoYpPMvLw7uIuBUBPuWRgYfCczio+9KeTOfVzIq0apzkN6s/a
	 PZlhqbZDwEzhwZFXD7Hn39MPR+Afwe2kjkAkZHMvX7sokkS6T/Jk6/EyQynzl6GkTnXzS3gQ7arS
	 Fs6Otve819L9Xx7CGO4kUH+LYJ7NDim5z6FT8eSoxSdbNtry0/TgWpzvtj3IoGHbco93/RVeRWxv
	 jbMd1uA9FmAIcOdxHbCcnGsm6ZvdOEGACmKZayJCUXEXSj9zdmRYXNRuRG9oZavErpTTizyM7HLP
	 LMY8vKa8P2J5Q+8NcWMgrRSAgP+fhGCNuTWCKgoipNqhar8l4v4PfXYKv9v52VpNXe5fiPpcB9sq
	 sbP80j8tXeG8+xVOwSDGK1lqTrFShcYJUdsZqOGJLrD1gX7wpDakxB+TAa3+viWM8Pcak9xkbCJW
	 4ajeiJ/v2o55LtDrHT+OtvuXcfGlbZlaA/lhzDKgKZP19YFVGXCiuVpvaxmWvNHXfGvtJEPQITdn
	 9zrLZxur1VbcZ1+LggVFn2yd6G2yen1UG0M6V3Ku08GM4KlZgMXyK6ozwFbfECZcaF7CaSQ50Dmu
	 ml6xBvnFaWwXIzsLaibrQ/EePCtEqMaNgRHZpiRqNJO0bao+sel26DVfgsWOh5NsEk8FLq4FShNQ
	 aylPppdRXIhjBm7QBvhhrxuOWXcQm7CkipAJfOJl9rGp6e+W2++y2D/TBsatUp6EqPFY7Fu7tkDF
	 /p+BU/eG+rPTKv0+tEIlctEU9tTsmcOZCC+xdKybmhSLz+rTu7gH2b50vB+c52cI3etrxEgrDcS4
	 WjNYVzcjHqePWYsREF4BNmZdzJmg==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Haoxiang Lin <1328216639@qq.com>
To: linux-rdma@vger.kernel.org, Zhu Yanjun <yanjun.zhu@linux.dev>, Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Shirong Qu <qc_n3ep@outlook.com>, stable@vger.kernel.org
Subject: [PATCH rdma-rc v4] RDMA/rxe: fix stack out-of-bounds read in rxe_mcast_add/del
Date: Wed, 30 Dec 2026 14:26:54 -0500
X-OQ-MSGID: <179865881473.570649.13609465817474302925@qq.com>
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

This issue was found via manual code inspection assisted by AI/LLM
analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
attaching a multicast group on an rxe device bound to ip6tnl0 and
observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Cc: stable@vger.kernel.org
Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Haoxiang Lin <1328216639@qq.com>
---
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

