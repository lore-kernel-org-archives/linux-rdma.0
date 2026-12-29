Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513673;
	b=tYNvQD8gqF6ScdDnxxyBBHSXeiCKp+2ewRi7bbNTcpyRvD9p5oPYc6w4ucG/+7nSxVdz
	 ZHy9HPNfgi8oo51+t6BNXEZdzeLLDrTRQRykFPomtSwubBYljEcHCKmdKPX/WAyLKqo9b
	 yw2RQ85o3v+WLIEROHISR+MkmxGyyBGide2SRPQs27LqDvFZcw4R4L1pePuQvBb6tBp2B
	 8LX9vvGkij0vDReF5nNUm4UsShfRD5fgbrAjnmFZX1el4eHMw+B03Pb9siz2tc8+EfMKK
	 sRwwXyuLp37RYtthRlnbL6ee4HLt//4bqUGFK5nKrjkqXWuiruMbWbmg3ISLtoBDbeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513673;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=gSF+PrZWeuwZypE91VBP3UX0i9Dc2he/IdtssxjNpAI=;
	b=i0Gz50Ff9nKvWjZCuR48pKeo4PqO73JlIHRykU7M2LabrqoPYR5oCwRMsxCdW5ryaBl/
	 +x6X4kXCh8lMgfds+TXS35SwF8UyLOcmHUla/PGa+EQiXHnRCgLDEYBSJ+QRQryh1RmvD
	 8Qd3LO/4cXws87wwsinwPZXRFCbj9eJlYbP2ujruzZKbBiJ5xfMEKDIrsbgAIbcEetm16
	 sh7XCnrYAlpMTkexQ3CrbK3FIo5pS7vZ/2Lkh/UYDSYc0k1aD5IveHxHftgZuY8AfPIZW
	 ZsW+Kq5DbazecalQxjaMGoQ2NFgV984RxTkcWkab4fl/Z8f2Hy8/dzxpFND1fCsebAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=smail.nju.edu.cn;
	spf=pass smtp.mailfrom=smail.nju.edu.cn;
	dkim=pass header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=iprzW2ik;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9700A606A683;
	Tue, 29 Dec 2026 03:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9700A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=smail.nju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=iprzW2ik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
	s=iohv2404; t=1798513647;
	bh=gSF+PrZWeuwZypE91VBP3UX0i9Dc2he/IdtssxjNpAI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=iprzW2ikXEZHLILupHQf8uZAuI7UZ+M/ljtGuhL4hzXe6S/SMoJJ4d7nDmqnIXAJH
	 9kplzYuzKyi5QJXnxl9kVfYsLnSuYcJXFEtAfiBLZbABu1a49PsRNJfHdq0bFMnT1G
	 quwhfDA/tIIaXfAzaMGkAezc8wMt/s7k95zFIfiM=
X-QQ-mid: esmtpgz11t1798513642taf6f22b2
X-QQ-Originating-IP: WFqxqQUf1qeoiysL9aNPJ1eD38isv0v/9/fFIiloPeg=
Received: from hepeiyang-vm.wu.lxd ( [36.152.24.145])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 29 Dec 2026 11:07:19 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5220507733824988997
EX-QQ-RecipientCnt: 6
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peiyang He <peiyang_he@smail.nju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc v2] RDMA/cma: Skip P_Key lookup for iWARP in cma_bind_loopback
Date: Tue, 29 Dec 2026 11:07:06 +0800
Message-ID: <66EBE94BD218E0FF+20261229030706.1140577-1-peiyang_he@smail.nju.edu.cn>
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
X-QQ-XMAILINFO: OdagxnCWHD+yV2BXeRvW5C35VrkVSy2C0D4EfDrvtjXovRiJe1xkRHTR
	Wa9G1xfDK7vO2Y+KAaAwzRswuMj97Qn5A7MHVInAGPytrXjdTnKNV0+16U0KhoUoiWa7Kj7
	94tASHomOcQmAkqav3hINQSjJNdjgKWK15/Uy0vNJ7GaNJLkwGU8sCv02tl5lJbcFQJuFM2
	p6bNlyEumYnaJ6WCMNj7yOuYKAfExkOfSQNNAiQAp4SOHY2+WxUzESRD7UgcOsEQ6xjO9cT
	Vsr0qxnOOKrR63Ete6mbhgUUzo8/ijRDm2sUJ69FPN9tE218M8VnumbNOKYAlicgWjSs8CO
	bVHJYhcXuo7VCnKU4MOdHTEHqvqJTQopVPbYHar2EI+ZqsDAK2KeTDUBXDy8/yBRBbI7R7l
	Ows9nF29tlxHoFfPzZUgHkDlp9Dq6qyt+8csZkWMYOanNNFmgQWu12KadkJK/yjKhIdlLBq
	y6AHBt0y5JSbEinjXfaWL4hS9jqvEcahUMaBYVNwN+LYfX9udgRxFGwNrkLkw0L8qJPMWy9
	Gnxe6F5M6LmbZ/dHMjldK6wnJBPOfkuinEXklP4DTMXr4eyC93CWK6nGyWoEGi/rLEVCA+L
	/Q1MPsb1ltFhYAI8imcHjMJxXMJEm3sgicE8ykc3tKWw6R/3erOXbCnTIfJQAgCZKW5bunN
	XmLpcnxGazZxPGYqgo+rVkh7Dl4a1n1FWYmeetAyC1YcA7okopk2xEXBHEd/U2uCG162nCc
	POWBPOCU790MqO1dDO/sQv4S/xqb6juNyQf/1qOr3U3lD1AFZieZMC3lYvlK61i1LFgHvBj
	0k4AgphFI1tGB8aAtvrHM3l6AwOjsSLRkkacfEL0FDWnR7jLpvDD96uVq7FdfF8VVdMav5L
	uR9K1yKYCbJqNxfALZ7dMQSLr6FlabJ2zTMjwZedjxDKyZiyAKpUo4HpO3QcZQ+XNELDmXW
	snFVFHVp6HfehasEAzhAXNByyTLTjzz3W5oHdq6L0AW6Z4q/+1lX8NE8kAkOxXT0yoiSXWy
	XdaDg7tbHyB0PcTtWXbWESieXDZv7rn+PQMLMa02nz9M8AIuMKI5tR2pB9/QKiwM1cz9VzG
	g==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

Calling rdma_resolve_addr() with a loopback or ANY destination address
such as 127.0.0.1, ::1, 0.0.0.0, or :: on an unbound rdma_cm_id invokes
cma_resolve_loopback() and cma_bind_loopback(). From userspace, this is
triggered by RDMA_USER_CM_CMD_RESOLVE_ADDR or RDMA_USER_CM_CMD_RESOLVE_IP.
When cma_bind_loopback() selects an iWARP device, the call always fails
with -EINVAL, preventing loopback address resolution from succeeding on
iWARP devices.

The failure occurs because cma_bind_loopback() *unconditionally* calls
ib_get_cached_pkey(). Because iWARP has no P_Key concept, iWARP drivers
including siw, cxgb4, qedr, erdma, and irdma leave port_attr.pkey_tbl_len
set to 0 in iWARP mode. As a result, ib_cache_update() does not allocate
port_data[port].cache.pkey and ib_get_cached_pkey() returns -EINVAL.

Initialize pkey to 0 and skip ib_get_cached_pkey() for iWARP ports using
!rdma_protocol_iwarp(), while still calling ib_addr_set_pkey() so any
stale P_Key previously left in dev_addr is cleared, for example after a
failed AF_IB bind before ucma_query_device_addr() reads it. This leaves
IB and RoCE behavior unchanged.

Fixes: 07ebafbaaa72 ("RDMA: iWARP Core Changes.")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
Changes in v2:
- Sashiko review addressed:
  https://sashiko.dev/#/patchset/5BBAE24F232BD8A2+20261228154034.1072694-1-peiyang_he@smail.nju.edu.cn?part=1

We found this bug while testing RDMA-CM loopback address resolution on
siw. RDMA_USER_CM_CMD_RESOLVE_ADDR and RDMA_USER_CM_CMD_RESOLVE_IP calls
that should succeed consistently failed with -EINVAL; inspecting the
code along that path revealed the unconditional P_Key lookup in
cma_bind_loopback(). After this fix, those calls succeed and complete
ADDR_RESOLVED and ROUTE_RESOLVED as expected.

 drivers/infiniband/core/cma.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848dc83..aa1f614d25e9 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -3450,7 +3450,7 @@ static int cma_bind_loopback(struct rdma_id_private *id_priv)
 	union ib_gid gid;
 	enum ib_port_state port_state;
 	unsigned int p;
-	u16 pkey;
+	u16 pkey = 0;
 	int ret;
 
 	cma_dev = NULL;
@@ -3484,9 +3484,11 @@ static int cma_bind_loopback(struct rdma_id_private *id_priv)
 	if (ret)
 		goto out;
 
-	ret = ib_get_cached_pkey(cma_dev->device, p, 0, &pkey);
-	if (ret)
-		goto out;
+	if (!rdma_protocol_iwarp(cma_dev->device, p)) {
+		ret = ib_get_cached_pkey(cma_dev->device, p, 0, &pkey);
+		if (ret)
+			goto out;
+	}
 
 	id_priv->id.route.addr.dev_addr.dev_type =
 		(rdma_protocol_ib(cma_dev->device, p)) ?

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.43.0
