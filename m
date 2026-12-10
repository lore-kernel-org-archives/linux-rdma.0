Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910474;
	b=ABKE1oilM0TFP0dX6r+/HoWG7Sjxm5yMxIkjW+yfjVl75X3d9mz3ynfJmyJdRj6YRL9q
	 65X9Hj7r0af8AK3W6HV427nqz66UEhm4BZSG1kR8vTMSP1oMQBR5kYZkGc4uDtSQW4/O8
	 qewFF7ONTqrUnlhW0VmmAdrvf5vvg/QbrRh2PVs1Hbacy1Eldrnr8o+Flx0Jt3FysH6/X
	 GDfPV3aORmdRrCl3g4LYVUijMKjXV8nEN8U8JMOvgKXc/Th3kAI1QPIvthRTX5dY2HZCv
	 CsCBChXVGx1OpzwC+A4BiD8jq+mwvQnhRRDFv5UPDhmLGN51lYyxRUSujF5cHeDsk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lQSeJ2WkK/Ir6PqDq2Jo40Yo5/PjtcSxpfKcTSFg/0I=;
	b=Y70jwfBXa2lZ7WHYfmXvb/a0To3s+2haS0164l7oYBfLxBOgWN9DZYbpDE/ql/30axfh
	 9jR2fHSfmx7nGwsjStAkzgEeOhvQv5+bVxBrrLBULMP/zwF8yLvRMJUlkzqFhtB9Wbxn7
	 CzbhYLtaS+HoC/QIb836CFmSKsS5+8Iq1Snbxrnj+soS9FHYvgthQtnUYW8PIqzzEuHUw
	 IZ2G5Ij6E2lRwWCZtuMdd5elWiBvEv62Vtn1+O0hiOEF1Eih2Ki5HPzmug7mGO469XYIf
	 ynrO5k6Ko8tjSQ8FsEr5j4V9Ht8nC/L0TZNzceRFGKVLcR908UaVcaFc8CmNNihW9mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=BKhpOqlj;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D66606A330
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 13:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D66606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=BKhpOqlj
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1345484b3a.1
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 05:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796910472; x=1797515272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQSeJ2WkK/Ir6PqDq2Jo40Yo5/PjtcSxpfKcTSFg/0I=;
        b=BKhpOqljGXCIwpViBK1RsyFI1y5KyEdlCZEzt9DAc9ZR92mHHhzv2IoSEvZqRpzKsa
         SQdzO0TH8SX/t0/UCpR2AKzhUlsE+2Ma/3GD/EbEb1Ywo69HP+tLAXm3tRLDSQ0XFDpi
         nyrgA+xdU7vJPxjhTFVRwV4lnuw3/TYVvRrI0tJOh42nr1k72cIg1M4k4XG4BJLg3XXU
         zHWp6ai54qAM2QxfxmqTJajIExLdykjD50r2u/scz6d/uEjE6QlOF4/tmswFZgZYN1z4
         KNWge4KBwGrUODfnuXLcfh8EPMkpEtb0uldW5buwFZ/rwZSNubvvpBwmoFe1lA8ou1nJ
         nM+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910472; x=1797515272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQSeJ2WkK/Ir6PqDq2Jo40Yo5/PjtcSxpfKcTSFg/0I=;
        b=UQtbmMBhh9tr8i9RN1/2rpgeB0twQJC/VH2pelNtKrW5LIJ3r1MXls5HbBxTkYUi5X
         c+bCk2RQKjH+ONN7e4Q10DgqdNf0pSEQtQ3a4p+Tb0mxewiK6G/q2e3f4WZuskrbm12J
         UaDsqhD8YEMIsEJeFZoinx81vnHZdA/yxrPtoYZO/5Rpl+U4vX/moSn8+uNysA5tq56i
         g2iORIWQjkUaCBGCnOS7nHtFPqbSyJWPPLA+VXAyrTRsdPr8BHZQEaUT3us4NUA0d0UD
         t8zGpTB42ZeYHoSEqiEuaWZNP+G9q8G9KqoSLbi8P4b7zEX4zdg2kx9Asq0PEPQvLGR1
         hYSQ==
X-Forwarded-Encrypted: i=1; AL+hErHH0iihChEYsqP2tNjeb08x5UwLdMbT7CA/blxx9ZTlN9HZSMkXDVF/q8jknefIwuxVuX5PXV0hbdOX@vger.kernel.org
X-Gm-Message-State: AB4q+uGKpaYgTJe8ESdnIcbcI0ez1LnA7SAPMmwrRCrZNXXajZ3MgWby
	ZurlILTxCYmr8CHyVUjbVjXFzDAxUgvbwKUNha50aeOlWF0qHyx1nOFQan7YMMB+6r4YzKD7Qp4
	meym/+tyhOLlxzcqMzaFB1LsPFs9bx9Tbhk4x
X-Gm-Gg: AZFdTZeV2QLaIlhLFDo+OjKO4uDJyW9fiFlNiSMjNVvcmJVBVJ2b0fd/W73C47aHbHA
	TzAIicLjIBAWahxMIDNd/VCa/8oKlGYWGFcI5uwALC5IvKzjEr2Rl0b6xmjAfPBYMIdODhF0kd4
	wBDmxKcTv9MnP/K+OgflLNwZauF/Az7DKqOemJuqJSwrHOMS0e2GVcAMELhT+9lofJac8YeTgwd
	xCy7OVHCTz/OyLfkhc8SUBbM05WkW49TKNvLDkG6keOhFPTNlOyS6MegMgYjSE+sPG215KtNIyF
	I51gfxkk03S7hyx8ENbOo7qcnxCRwzGhvH6Mgv9ccpUr+WVEPLcHSfN0JXVBq/UyDgbkCLL23LV
	52jLUZJ2VmiJXfWbJQpy2PayBY/zLJSfLk1PTmfE=
X-Received: by 2002:a17:90a:c4f:b0:3b8:a67d:915a with SMTP id 98e67ed59e1d1-3b8a67da110mr1223182a91.31.1796910471912;
        Thu, 10 Dec 2026 05:47:51 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89d615b5csm1591175a91.6.2026.12.10.05.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:47:51 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 5B284341704;
	Thu, 10 Dec 2026 05:47:51 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	linux-rdma@vger.kernel.org,
	idosch@nvidia.com,
	dsahern@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	bharat@chelsio.com,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH rdma-next v3] RDMA/core: Use the CM source port in IP route lookups
Date: Thu, 10 Dec 2026 13:47:29 +0000
Message-ID: <20261210134729.4294-1-tmenninger@everpuredata.com>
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

From: Shiva Lingappa <slingappa@everpuredata.com>

addr4_resolve() and addr6_resolve() leave the flow's source port zero,
so every rdma_cm connection to a destination hashes to the same ECMP
nexthop, even with an L4 fib_multipath_hash_policy, leaving the other
paths idle.

Fill in fl4_sport/fl6_sport from the CM-assigned port in the source
sockaddr. RoCE route setup keeps the interface and MAC chosen here. The
CM port is not the RoCEv2 UDP source port, so this does not match switch
hashing. Source-port FIB rules without an ipproto restriction can now
match these lookups, and hash policies without the source port are
unaffected.

Two existing problems now vary per connection instead of per
destination. For an IPv6 route through a multipath nexthop group, the
source address comes from the group's first nexthop, so RoCE address
resolution fails for connections hashed to another nexthop. iWARP
drivers that repeat the route lookup (cxgb4, irdma, qedr) can pick a
different nexthop than rdma_cm. Both are tracked separately.

Tested with an NFSv4.1 flexfiles client (nconnect=16) over two-way ECMP
on two 400G ports with hash policy 1. All 16 connections used one device
before and both after, and read throughput went from 46596 to 92726
MiB/s. Over IPv6, 64 rdma_cm IDs per destination split between both
devices with no failures through a legacy multipath route.

Reported-by: Rohit Patil <rpatil@everpuredata.com>
Signed-off-by: Shiva Lingappa <slingappa@everpuredata.com>
Co-developed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
Changes in v3:
- Drop the IPv6 source address fix and its selftest. Ido will fix that
  in net-next as a follow-up to his nexthop lookup series.
- Describe the IPv6 nexthop group and iWARP cases in the commit message
- Shorten the commit message

Known problems raised on v1 and v2 that this patch does not fix. Both
already happened per destination, and with this patch they vary per
connection.
- IPv6 routes through a multipath nexthop group take the source address
  from the first nexthop, so RoCE address resolution fails for
  connections hashed to another nexthop. Ido plans to fix it in net-next.
  https://lore.kernel.org/all/20261208144734.GA1087364@shredder/
- iWARP drivers (cxgb4, irdma, qedr) repeat the route lookup and can pick
  a different nexthop than rdma_cm. Reported, no fix yet.
  https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/

If you'd prefer this as IPv4 only until Ido's fix lands, I can resend.

Changes in v2:
- Add the IPv6 source address fix and its selftest ahead of this patch
- Add the IPv6 nexthop group results

v2: https://lore.kernel.org/all/20261203234720.2428689-4-tmenninger@everpuredata.com/
v1: https://lore.kernel.org/all/20261130193648.3170657-1-tmenninger@everpuredata.com/

 drivers/infiniband/core/addr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/core/addr.c b/drivers/infiniband/core/addr.c
index bdaa3eb83bcc..6b80cc2c84c8 100644
--- a/drivers/infiniband/core/addr.c
+++ b/drivers/infiniband/core/addr.c
@@ -382,6 +382,7 @@ static int addr4_resolve(struct sockaddr *src_sock,
 	memset(&fl4, 0, sizeof(fl4));
 	fl4.daddr = dst_ip;
 	fl4.saddr = src_ip;
+	fl4.fl4_sport = src_in->sin_port;
 	fl4.flowi4_oif = addr->bound_dev_if;
 	rt = ip_route_output_key(addr->net, &fl4);
 	ret = PTR_ERR_OR_ZERO(rt);
@@ -411,6 +412,7 @@ static int addr6_resolve(struct sockaddr *src_sock,
 	memset(&fl6, 0, sizeof fl6);
 	fl6.daddr = dst_in->sin6_addr;
 	fl6.saddr = src_in->sin6_addr;
+	fl6.fl6_sport = src_in->sin6_port;
 	fl6.flowi6_oif = addr->bound_dev_if;
 
 	dst = ip6_dst_lookup_flow(addr->net, NULL, &fl6, NULL);

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.53.0

