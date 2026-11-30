Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067440;
	b=vPUlBCeiJuNCUH8CsPP3yhyRAbI3mQuJaTt5iwCv+xi2+CaEOzox+w8onqanunRfxrtk
	 6S2OHnu+D3HUV1Fv/H6dQfW4gH1PvvYRUaqpy2msTAEMRhwuhzaL7H1BUSqOUqMsWjoWQ
	 FVRrO5yvTsVlWwnixbwXg+Dhw+7oRKtYX4+Sz7LrHnvNBE1z/E8vCj09Eg8UnRWH8wine
	 Y/KaVkGfrNi5/tfyF9dp97x0kITnDtyh4C0zB5Ol4kc5jglXOTtkWnG7BOdmkv9TM6Kqn
	 8aaRdLSSC8UAaMhUs85lGojgWYGu0lE48/lc6m/e7FDjzi0QehtIPRyhdzS4P4nzLCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BB21oCrD23SZW/+MTtwDYmeqMpA6g/ea78z2Vo8esrM=;
	b=W1ykqNwI/Mdpk91C/OqbmWyqt9VtuYcrfJe6o1JcDVrVRrPRrFxo9V/pFKpRHEGEtJp8
	 PDT6kq+QpxHU6HzQSE1bE6UZZ9gtav4bnuisImpPVla3Bi/Rnf5dRGDcSXnc63UGG1i/S
	 BsyGfoGO69bLw8q5ssJTZRSTf6CcXOjTIhKgf0mpZ7ztvsfw+RMc2g3f4SswoRqGcNDzV
	 /YhyrsV+SBwWCnoFeVlOIf+X680mPLgsEZneOPpFLb3y1Z6mfHSEZtTlyg5MJHI24WVyf
	 YlOhz1f0bD3Cy3c5Mcy+Tn+GUkkc6inAt9EvBvj6SZjLXQD94n5/3IYHXpz07SAOoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=s+eK+AJQ;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BCC606A325
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 19:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BCC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=s+eK+AJQ
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cddc250d815so4144566a12.2
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 11:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796067439; x=1796672239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BB21oCrD23SZW/+MTtwDYmeqMpA6g/ea78z2Vo8esrM=;
        b=s+eK+AJQx6uJRR6oZptG6lHKa96mx4GHL92pBb9ohfH1XFktPOviYMSdKmX2HElDYu
         zzYkd3cHbu7o8ozgR1FELqm7auXfMcIz4JiNy+RnDsb3RqPc7zQfEKN+mR3cZTn7PL0D
         nPm98/zNp+nE99ePGTDrD3uKx7FGne8zFCXIt51gWbxdDXdW2m0BZuxiSRnm7S5JI/os
         cCiyFBc+GzXfJfFIWtrJaYjRC9YUdOxv+l4nARGbo2zcugDzWt/3v8X2WR/ZiGGJxidP
         kUUesbuNeVHvwXYJgXwjY60rjrFEvlYez5+tKWaGDLsiN+ngG8nhtPSzO3TwQ+aTNds+
         ozvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067439; x=1796672239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BB21oCrD23SZW/+MTtwDYmeqMpA6g/ea78z2Vo8esrM=;
        b=DhnOlF0ouOQS2r6lzsTnAbtLoreAOiLWKWcTTQo/zpNhNjGNckqGqcIZC2WZFXO9kL
         v4E2aBljBYIZWkHYloPxMRK4ejjTOMC52PUnQ6m6ZDG2Cmte7fkV+3AO1Pmp4cceqs0B
         dktdQNfUvoVnkjrBCHAq/qUwUJJk/BQaupMPa020C8jHjRRAIJ3UQZgu1LWJkc+8a5Qx
         yRok80Xf54dbh9zF+CVymShGmq/gmhil7zczC3W81jX4rZdpbWoD24xYeYoZksfl65Mh
         p+yePAe4DXiDKpW7wgIjJ7+67dbqC+nGeQSqpf64iydQNpjRFJt7HXA/auKdbv2xLiFI
         lgVw==
X-Gm-Message-State: APuU4Z/zIrofE/GfRwwT0J8F9YrNGsSurPWUEgJUU3WQWl25Gaz4uxiA
	QthN8kf7GvO1F4Cv2N4E3UMq/7La2sa0RbqSfHMGrQAo55wU2TXtrlJlaYB8LNhv7P5hRzHDepQ
	2lSMsA5ul9WlnFRfqo7Twl0rgOG83mjS9Cumq
X-Gm-Gg: AZFdTZeqOC7+rfRwSyCgu5SLREHsReNm4doNk2q2SQKypYheIE5u81kGaWsmWHQDc5F
	VKKnjcQUkJfvihTAEpv04OJiPzyqaPN2Cdrx1AwNfhPbKx1kjw5rx0KJlV3EzosiwW3RhAoBwhV
	sqgLOek6kTCU5d9rsO+J4/f8Rv5gTnl3Ew7M50f+zotyuWtLHv1w7M1mSUt2NqWUdMr+cYEBrlH
	zmzlRPdxWWKa7v/fEaayHN009k00ZdszpZxpfIwC87WHnT4T3AxUvskA7SQyXShB5Nh5l1TtldJ
	2R0xZJfhGMa45bD+nV/BTyzGlpRBodonpzmoGyOVXu3qIC235/4g7lcahDbzi/jXE33QPs8ofRS
	PH5l8L8yvNeNj94L8BfkzEOdwX4uL6APQ2A4YY/U=
X-Received: by 2002:a17:90b:3d92:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b41c8de8d7mr30676424a91.18.1796067439117;
        Mon, 30 Nov 2026 11:37:19 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b535eb5f06sm3500389a91.1.2026.11.30.11.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:37:19 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 432463401E8;
	Mon, 30 Nov 2026 11:36:48 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shiva Lingappa <slingappa@everpuredata.com>,
	Rohit Patil <rpatil@everpuredata.com>
Subject: [PATCH] RDMA/core: Use the CM source port in IP route lookups
Date: Mon, 30 Nov 2026 19:36:48 +0000
Message-ID: <20261130193648.3170657-1-tmenninger@everpuredata.com>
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

addr4_resolve() and addr6_resolve() leave the flow's source port zero.
With wildcard source addresses and identical routing constraints,
connections to the same destination therefore select the same ECMP
nexthop, even when fib_multipath_hash_policy includes L4 ports, leaving
the other paths idle.

Populate fl4_sport/fl6_sport from the source sockaddr, which already
contains the CM-assigned port. This provides per-connection entropy
with hash policy 1, or policy 3 with the source-port field selected.
The normal RoCE CM route setup retains the selected interface and
destination MAC.

This is the CM port-space port, not the RoCEv2 UDP source port, so it
does not reproduce downstream switch hashing. It also changes matching
of source-port FIB rules without an ipproto restriction, independently
of the hash policy. Policies excluding the source port retain the same
multipath hash.

Tested over IPv4 with an NFSv4.1 flexfiles client (nconnect=16), one
data server, two-way ECMP over two 400G ConnectX-7 ports, hash policy 1
and default FIB rules. All 16 connections used one device without the
change. With the change, connections used both devices on every tested
mount. elbencho 1 MiB direct-read throughput increased from 46596 to
92726 MiB/s.

IPv6 address resolution was checked by resolving 64 rdma_cm IDs to one
destination over a two-way IPv6 ECMP route with hash policy 1. Device
selection changed from 64/0 IDs before this change to 31/33 after.

Reported-by: Rohit Patil <rpatil@everpuredata.com>
Signed-off-by: Shiva Lingappa <slingappa@everpuredata.com>
Co-developed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
NOTE: Rohit's report was internal, so no public report URL is available.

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
-- 
2.53.0

