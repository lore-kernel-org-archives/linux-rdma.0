Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472475;
	b=2KRFw1POqohJ+j6WZFZu0jH12HdcEjhcZsYSgbCcFp8vQFu9YYHncnPY3ovsv8ZMiZUU
	 SVNj72evtJTtCu+KNm/S0vwt0/NkP23BdGblKkvmcpPiM8+wRshs3blhpRBaU8y0S+dCA
	 TzYw/pDE7saiG6w/WFh7dFtw6CVInc2SfiarFLzRSrTYmlVGabKgIrQlaRBCSmdiqRZJ7
	 tBDv3yjIsVdOeWAag+j6bYnL7rN49QHBx1KH7a7bWCsvwoug/KcT+4ElaDba2OixZiI5W
	 FgerUI2oFiHE6Qvwga1UInMEQs5Hs7QVz5Uc7UAvxIJAlclFOX05O4siT3r4GZiysHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472475;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=kL6/58F6H/orUKdNsWEmvdapBGi4dbjKlPegJL5M4cQ=;
	b=JKbBhZ76YIxIiMmL3qDUC2rWxddhHTXk/LP0p+CxCTvvFMDLcvt9DjxnU8UL4waSHjwy
	 xBUPzd6s+oPWoaUvO45BuAml01pv95/1Yr+Dtfg4S+5xdIGlqxPkp3xg8a9JHucggyTA/
	 5ZYSOReKHBvCIKvGddUpV85dHyRbCJxjZHFX8tT3TOwW2LZf5y7h3UMnLa9WbBqoC2oRW
	 yoi9g4WAiXvA6DeV/Z7d1ARN2wioMkSM0HPeWKtLqvcmiqdCQTTPhvYdO0QFJ5M15sDnV
	 ZAMInrzQVdXkGMuoPe0OLa2MRjU1ZJy63JLAihKtVvmbEhJpCgjBydsJP5BQhv8Kcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=C6eGiVA5;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7103E606A31F;
	Mon, 28 Dec 2026 15:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7103E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=C6eGiVA5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1798472449;
	bh=kL6/58F6H/orUKdNsWEmvdapBGi4dbjKlPegJL5M4cQ=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=C6eGiVA5P0egOb6RMJWQAj6JQuqixfluFnOkwKJfV6Fyo7twuZT2imW+CMruTPTXi
	 3FmuAeVm3g6mkbyT/q3MDcmRNGkm98dR2zFbRH8nQAUC06UHrKQtalAiBkomNxRGkP
	 IzbZ13F9Du2LkYAl4TYXGhtDXj1xoeLC2XFVpHIM=
X-QQ-mid: esmtpgz10t1798472445t5df3bab7
X-QQ-Originating-IP: isYgbi4YF+1qZ2EyEFz8MGXoOFzwDDLouWYrWc+yUEI=
Received: from hepeiyang-vm.wu.lxd ( [36.152.24.145])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 28 Dec 2026 23:40:43 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 18019960896500103594
EX-QQ-RecipientCnt: 6
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/cma: Skip P_Key lookup for iWARP in cma_bind_loopback
Date: Mon, 28 Dec 2026 23:40:34 +0800
Message-ID: <5BBAE24F232BD8A2+20261228154034.1072694-1-peiyang_he@smail.nju.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: NzOHSugmTg7Xr9MnSm/5prv1CXjK0Xi4R0clPTeBPlrChh3B3d6U/R2q
	eqqu7DnJ9Zcqd7n56/d50eW1caIVQWaU/4g9FLnyODgn3vu3yVYtQfH5BWP5ERD+503vzXN
	0VTx1624UD/XvLgIRGNumpAYaomtXHqhySVYhl5mRYc673dvhl+dlI5Oi2iPiN9DFR8TdbX
	D1aZV4w1LNrj1PB6sSBEbcvZda+VopFdS+fYbqqkIkc1NQy7fB2x5xF5ANPxWMku4pAG0D8
	4VA5U3/qHWm3WJi843nbJjW0vFHwpWsCD0Rji0jpLtx5MJu8XJfawLfDT1eUdowHUF8k6mb
	LAlcyZMu8sY8E1BPe8DjrAJKNLqLJXVrlYIM1KasA42omXqccc9ljCYJaPfSb3KhCPBXPm3
	yOEL1bxvE7tCtCdQNFLxtCG68WO2M/RUDJrDSLdWFyfv1Lj3Ay20pOxO8iaGJGeRLJL6Y6M
	CbGlzUkvZFz6iFzY7CzPJjhTwDXoBUSd94IKOeT9HsWPGdv0vP4SfR3FMn9NGKGfGLtPrit
	BxCtEXeON4nKQkKAUliYkauGLofASbmbHiUBJUP5Iz0pDepWqq2CjKrFhMPtYFK/4JCBYbS
	I+XrzEV0mnBKf5sG7VjZlNW7Ngp9Sf3UiTKrt/DnAYxKMT9RjSD+4ETdc0weIquhPKd0z73
	YnpiEPVnnJbx1wVkImSWZAiWsnk7j3sXm2KgGvR/IW932ltr0bf+EXls6B4NFQgj1xeDEYY
	MuaGo+K9d5FrdL/JO+6qH/QcV8ATIXWP5JwodrTq2IYxcLNCBL7YlAGFu9kslZOexCDnCre
	08FEHbAeQlxRzu0aX/w8y5G6chey9UlH514QhWQCrN75EQBjVxwWS4m2UFyg6ksocMRk5bP
	d8/BrKKBVQBU8Rw0hIP4WoS2sAL5Lj9uLC7IvsdqwwBNtgEW/ik8TdS6D75sL/Ycf1PudK/
	2sitdkT0PwhTroP/69g6WdoP4r1X18lBe82Te7/xADSeXWMIRWKBj6oSg5aCSXGfyG/fMvF
	pd8+VQua/4YckTuU6QECs5p7ej/z7V5H6wenBEPhXzzi2kDBWF7WU6EWnPgms=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Calling rdma_resolve_addr() with a loopback or ANY destination address
such as 127.0.0.1, ::1, 0.0.0.0, or :: on an unbound rdma_cm_id invokes
cma_resolve_loopback() and cma_bind_loopback(). From userspace, this is
triggered by RDMA_USER_CM_CMD_RESOLVE_ADDR or RDMA_USER_CM_CMD_RESOLVE_IP.
When cma_bind_loopback() selects an iWARP device, the call always fails
with -EINVAL, preventing loopback address resolution from succeeding on
iWARP devices.

The failure occurs because cma_bind_loopback() *unconditionally* calls
ib_get_cached_pkey() and ib_addr_set_pkey(). Because iWARP has no P_Key
concept, iWARP drivers including siw, cxgb4, qedr, erdma, and irdma
leave port_attr.pkey_tbl_len set to 0 in iWARP mode. As a result,
ib_cache_update() does not allocate port_data[port].cache.pkey and
ib_get_cached_pkey() returns -EINVAL. Furthermore, iWARP paths never read
the P_Key field written by ib_addr_set_pkey().

Skip ib_get_cached_pkey() and ib_addr_set_pkey() in cma_bind_loopback()
for iWARP ports using !rdma_protocol_iwarp(), leaving IB and RoCE behavior
unchanged.

Fixes: 07ebafbaaa72 ("RDMA: iWARP Core Changes.")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
We found this bug while testing RDMA-CM loopback address resolution on
siw. RDMA_USER_CM_CMD_RESOLVE_ADDR and RDMA_USER_CM_CMD_RESOLVE_IP calls
that should succeed consistently failed with -EINVAL; inspecting the
code along that path revealed the unconditional P_Key lookup in
cma_bind_loopback(). After this fix, those calls succeed and complete
ADDR_RESOLVED and ROUTE_RESOLVED as expected.

 drivers/infiniband/core/cma.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..1d738f63edb5 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -3450,7 +3450,6 @@ static int cma_bind_loopback(struct rdma_id_private *id_priv)
 	union ib_gid gid;
 	enum ib_port_state port_state;
 	unsigned int p;
-	u16 pkey;
 	int ret;
 
 	cma_dev = NULL;
@@ -3484,16 +3483,20 @@ static int cma_bind_loopback(struct rdma_id_private *id_priv)
 	if (ret)
 		goto out;
 
-	ret = ib_get_cached_pkey(cma_dev->device, p, 0, &pkey);
-	if (ret)
-		goto out;
+	if (!rdma_protocol_iwarp(cma_dev->device, p)) {
+		u16 pkey;
+
+		ret = ib_get_cached_pkey(cma_dev->device, p, 0, &pkey);
+		if (ret)
+			goto out;
+		ib_addr_set_pkey(&id_priv->id.route.addr.dev_addr, pkey);
+	}
 
 	id_priv->id.route.addr.dev_addr.dev_type =
 		(rdma_protocol_ib(cma_dev->device, p)) ?
 		ARPHRD_INFINIBAND : ARPHRD_ETHER;
 
 	rdma_addr_set_sgid(&id_priv->id.route.addr.dev_addr, &gid);
-	ib_addr_set_pkey(&id_priv->id.route.addr.dev_addr, pkey);
 	id_priv->id.port_num = p;
 	cma_attach_to_dev(id_priv, cma_dev);
 	rdma_restrack_add(&id_priv->res);

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.43.0
