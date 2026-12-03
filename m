Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267771;
	b=PJRWAp3XvV5xAN3TwJOgGtRlukw2gMQ2nTC99ejzZUuLFd1OmoXk3Szxf5kAUfLfbax5
	 Z4oNTii4COxNexmL3yawjPL7WvCVMDBnQGQHGZONWVEJkDNKaysChGlFd70enPivKYZi2
	 /AZ2DL7ZNONrOgUQN+dsuFFeA+xEJuqe8Yxz956i6TMj3po54cReiYHst4AeZzCgjAgpx
	 x5lxmRQnR8EiCZew7+o5o+nC8CwDanNXpJHXpdgT6XfZM/6D5mlEzNmaAq+uLiyNBR3xa
	 5Tb5E9kiXSlUVxZPLXGepOrYsckg4KWNB4aKNZgc3hhKVPG9sfw/hkcXN8LSnT7kBAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267771;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lpJCU78Ntyg/1rSxH2CsDl8GT5yOctT/O8m5+jcmhI4=;
	b=IqZ33m3ybAJfSmxRrsLh1I+PHtWCGtS9TWfk1NNMYA2jbGIhoRiPOe4F2PGhLOflR54U
	 vaD1qniUExRxhAMBUqDSV4NsFX5IfiEP+4fIV5uYMx1W2Q5N9lYuTIVJVqCKDZnj6DxOv
	 sZBr9/+vJDduUXeokQaghq9bI5LIjlU65QG4mBzgnq6IjZhpEk0DPnauDISFAYPi5T0CO
	 P/J6tiNBml91FoG85RH562E+t5vVk0FUxAUj42PwEo64IwKAMKlWr0BCKzrZ7EKPBIPIZ
	 nNHKqdVKOVVoL6ygc12qwjtV/Ar9w2jhddPboEvfLddmM6SQd+d/IuyQ9SbshFhhqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b="RuL/ydol";
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC5F606A689;
	Thu,  3 Dec 2026 03:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC5F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=RuL/ydol
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796267768; x=1796526968;
	bh=lpJCU78Ntyg/1rSxH2CsDl8GT5yOctT/O8m5+jcmhI4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=RuL/ydolHS5Xnzef+INTu3CT6SZazuH8IgjkxAn9Dozl0PxoKHb/ifASQEbIlN9t2
	 FU7451mQEnM1X6jGTOwE9G7lecmTvXfQ+kAoA9hycC3w2bcTCbGsID7m6T+8NQo2JW
	 H2OpYxteg4vv/GDlvt7+4Xt65MlQLQ0wf0gD83rGDSmrwbQjLGPYvvL8LwKHyOTmh3
	 nIJR3mVcdke1SjcaINRVxBNAS38xh6l0/hPjEbZYWqPJ+V4ueUrOh+e1VMa+2UCe2E
	 Gsg2bqr/JisHipRJuziQ0Hg5mN2QDvETEcp3pviXccYmJ2KrUSytXcK1dpraRY7l7b
	 triXyHil0lVcQ==
Date: Thu, 03 Dec 2026 03:16:03 +0000
To: linux-rdma@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-kernel@vger.kernel.org
Subject: [PATCH v2] RDMA/irdma: do not acquire zero-reference listeners
Message-ID: <179626775864.1539648.17310868641558658819@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: e727230ffc3fb75f567ea267078a2dd708f33112
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

irdma_dec_refcnt_listen() can drop a listener reference count to zero
before taking listen_list_lock to remove it from the lookup list. During
this window, irdma_find_listener() can find the listener and call
refcount_inc() on the zero count. It then returns a listener that the
teardown path is about to free.

Use refcount_inc_not_zero() while holding listen_list_lock. If the
listener has reached zero, skip it and let the teardown path remove it
from the list.

Fixes: 146b9756f14c ("RDMA/irdma: Add connection manager")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
Changes since v1:
- Avoid acquiring a zero reference in the lookup path instead of moving
  the final decrement under listen_list_lock.

 drivers/infiniband/hw/irdma/cm.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/cm.c b/drivers/infiniband/hw/irdma=
/cm.c
index bc30e465c..8a84b6aef 100644
--- a/drivers/infiniband/hw/irdma/cm.c
+++ b/drivers/infiniband/hw/irdma/cm.c
@@ -1487,7 +1487,8 @@ irdma_find_listener(struct irdma_cm_core *cm_core, u3=
2 *dst_addr, bool ipv4,
 =09=09if (!memcmp(listen_addr, ip_zero, sizeof(listen_addr)) ||
 =09=09    (!memcmp(listen_addr, dst_addr, sizeof(listen_addr)) &&
 =09=09     vlan_id =3D=3D listen_node->vlan_id)) {
-=09=09=09refcount_inc(&listen_node->refcnt);
+=09=09=09if (!refcount_inc_not_zero(&listen_node->refcnt))
+=09=09=09=09continue;
 =09=09=09spin_unlock_irqrestore(&cm_core->listen_list_lock,
 =09=09=09=09=09       flags);
 =09=09=09trace_irdma_find_listener(listen_node);
--=20
2.43.0


