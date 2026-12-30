Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639185;
	b=BiOKqdg75lsjJd+JZjzbylA51/KYTt1DsemUjZfnVf/uPB8j9XEYYfWXfkm2RPAwE2hj
	 glwXtcsPbSirdVk4lXeq5PsVG3wffwqPTb0STA0TfqhVw8a8LV+9YisYxqCxpxtKZql9i
	 NeNXQPsL8hjjZkv/wu1hjyU8WBKElWaQ8wJXCSecSLvqCIx6IuDI71075zCtvjzpQsytj
	 /h//WsfYs/0LA3Vese46leMpgeGZEjthTdkZvEN5fhH8WTFYiyxNQmcNSWcV0IUnyseaL
	 f+jjWSVSihTquOH3ONFuorBdDF4fiB+MfaZlax06zXYMc+vGN/jd01HCaesMXK6v/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639185;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-Sendblock-Type:CMS-TYPE:X-CMS-RootMailID:References;
	bh=bmsS8TOlZHu1vgRZ8SV8l7WeARhWjEY+73cW0TZoCvI=;
	b=dlk0okm4TGe0GJb5cuyUECsbhxAJl9YA51tmO6QkUcRD4qCcblaZDOa5xz6HPUH/jAG4
	 83DMVhLVl+8rSNmZvJyTrjKzk6F23mY2fOuiQXCPDyTX0qCAMV6SGKGWxGAyeNKWH1RoT
	 X9nFvb/PDchkXrGPIOAFJ/sKYzFK7bsl5Y/eRxg48xqdFedrKcOr5SP3CBasSJJCdFcxJ
	 c0Ga2EltDGxZ22t520Ko0dfpNLRnwtN5B8oiKR786fX7noFtIiUGOvK7rgFcGilO05bpO
	 8QmO0Rz2GGAF/Zg52PDrYg5S3rRMDF0SaDvUMAEMy0NrM+6vlaG9AeuslhDx5C5xcpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=NoLgc2qy;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76AF606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 13:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B76AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=NoLgc2qy
Received: from epcas2p3.samsung.com (unknown [182.195.41.55])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261230135941epoutp04cdf14a6aac6be9010b90cd358c850676~2DM5hmKKL3047530475epoutp04f
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 13:59:41 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261230135941epoutp04cdf14a6aac6be9010b90cd358c850676~2DM5hmKKL3047530475epoutp04f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798639181;
	bh=bmsS8TOlZHu1vgRZ8SV8l7WeARhWjEY+73cW0TZoCvI=;
	h=From:To:Cc:Subject:Date:References:From;
	b=NoLgc2qyWxKyFvQhoeCOr5B9+SJiQZ7H92TojLwoY+UO/btdw/28wXycrub6GQG7r
	 FnVJbt8yY55TW+Fpbe6fU9yU+dny66xOMn4PewKW9kTrxDS7nOqW5RhJkUpkEvG21N
	 OKLyjCJLjNBUBsOXjRvZn451gwOgpJ+Y46GyfTFQ=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas2p3.samsung.com (KnoxPortal) with ESMTPS id
	20261230135940epcas2p30dd01555c42d53b0e1c635725d82768b~2DM4myN8K1107311073epcas2p3O;
	Wed, 30 Dec 2026 13:59:40 +0000 (GMT)
Received: from epcas2p2.samsung.com (unknown [182.195.41.54]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jzsC050LHz3hhT4; Wed, 30 Dec
	2026 13:59:40 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas2p2.samsung.com (KnoxPortal) with ESMTPA id
	20261230135940epcas2p2958d82a2e80a02e81629821bf223e338~2DM4It6WQ1763717637epcas2p24;
	Wed, 30 Dec 2026 13:59:40 +0000 (GMT)
Received: from [127.0.1.1] (unknown [12.23.89.60]) by epsmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261230135940epsmtip16b4a943cbf0ad2753f8af7d20c102f62~2DM4CoWLU0265002650epsmtip1-;
	Wed, 30 Dec 2026 13:59:40 +0000 (GMT)
From: Juhyun Song <juhy167.song@samsung.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li
	<dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
	Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net] net/smc: fix use-after-free in retried SMC-D handshake
Date: Wed, 30 Dec 2026 22:29:42 +0900
Message-ID: <179863720386.595627.12998386009994276731@samsung.com>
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
X-CMS-MailID: 20261230135940epcas2p2958d82a2e80a02e81629821bf223e338
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
X-CMS-RootMailID: 20261230135940epcas2p2958d82a2e80a02e81629821bf223e338
References: <CGME20261230135940epcas2p2958d82a2e80a02e81629821bf223e338@epcas2p2.samsung.com>

smc_conn_free() drops the connection reference to its link group but
leaves conn->lgr pointing to the link group. A failed handshake keeps the
socket in SMC_INIT and a later connect() on the same socket enters
smc_clc_wait_msg() again. When the peer answers with a first-contact CLC
DECLINE, the stale pointer passes the NULL check. The kernel writes
sync_err into the freed link group and calls smc_lgr_terminate_sched() on
it.

  smc_clc_wait_msg()
    smc->conn.lgr->sync_err = 1
    smc_lgr_terminate_sched()

Clear conn->lgr in smc_conn_free() when the connection reference is
dropped. A connection that is already unregistered also clears the
pointer before returning. smc_conn_abort() keeps its own reference for
the early cleanup, so the link group lifetime is unchanged.

The bug was found by source review and confirmed with a KASAN report of a
use-after-free write in smc_clc_wait_msg(). The fix was tested with the
same reproducer and with a normal SMC connection and data transfer.

Fixes: 61f434b0280ed65495831f1b6e1a5c21a90f47c6 ("net/smc: Resolve the race between link group access and termination")
Cc: stable@vger.kernel.org
Signed-off-by: Juhyun Song <juhy167.song@samsung.com>
---
This fixes a use-after-free write on a retried SMC-D handshake by
clearing conn->lgr in smc_conn_free() when the connection drops its link
group reference. The reproducer is not in this public patch and is
available privately to the maintainers, and the fix was tested with
normal SMC-D connections and data transfer on a patched kernel.

 net/smc/smc_core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index 747d13adcb7b..fdb8c9ddf8ca 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1313,6 +1313,7 @@ void smc_conn_free(struct smc_connection *conn)
 	if (!lgr->conns_num)
 		smc_lgr_schedule_free_work(lgr);
 lgr_put:
+	conn->lgr = NULL;
 	if (!lgr->is_smcd)
 		smcr_link_put(conn->lnk); /* link_hold in smc_conn_create() */
 	smc_lgr_put(lgr); /* lgr_hold in smc_conn_create() */

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

