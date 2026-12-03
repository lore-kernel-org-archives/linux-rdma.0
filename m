Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341739;
	b=IIWWjQMKXR7KetfyH0usSUION8nSGxH5qrBkz0NO88ZRpMkOvYuOSLrEeYcEeqHOjiEN
	 x2/6xocev/jNWiC0XczQ+YZKwDPZYH7v3oXv1KEy/500iUQ6UK/pEFqM9F25amcExe/zy
	 5HzJkhnX/4ohaR+eSuYvTrOBJSMOhAos57PTUBJh9haVLPV34Tc58J/LFxwb7TQ9Hby+T
	 3bLrPDGMrqVpTExM/xeUIj/FZLBJWuPlN6NqWlGpQU93d1NRpk+971O/q3nCDVxjwfRan
	 P1YjEhfITOh30XjT0r/lC3K3BPRKoFVatfFEblj4xH9Xkm6aaN6Tg4Ug1ZxDMlQHJVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sBZmXi4STG0UHkk8eGGsdZL2PgheAEOzGnkZQOhQJYI=;
	b=ZQ+V39i3bFWCIqqqEgJGyibo53Rk4XrohYylgEQCbhbCaSoBhGU1oF/8+yzHPjK85oEk
	 opzQq797TFCYqZE3h/f9M29+Nr34bR8aL6uoc9kT3dZqFDpSNOhfniGoIKxPVsGGkTill
	 R+rWCY5tjEgoxj4H9Hd91LPQghqGnpZr+T/SbIZBkqcSK4mW7cPgBr7k971zLQnHtkM0Y
	 +6IzlnS4439Lba2uoBSgvp04S79I8fUj58DGABJsEEBaX1dYGWMFLe2w0waA1NNGi7Udc
	 OYNyU1/eESYDCcaonxyp19Mh4mPQkL/6CowG9oNRqHf85GIS09e4YUUXShcCZ2jtsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OQWmOoiI;
	arc=none smtp.remote-ip=209.85.128.97
Received: from mail-wm1-f97.google.com (mail-wm1-f97.google.com [209.85.128.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF43606A684
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 23:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF43606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=OQWmOoiI
Received: by mail-wm1-f97.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so2013605e9.3
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 15:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796341735; x=1796946535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBZmXi4STG0UHkk8eGGsdZL2PgheAEOzGnkZQOhQJYI=;
        b=OQWmOoiIK3J5RYq4eb6W50Xx4QLYCwHpOkKp/THnEb8zlTaFaZWkeIQ1nI58JW7XCr
         2bw00o1k2VR5pERwp1OOjedKr1wA38aSI0LWXSyOtTk5CVvqWjrLW1EbPEi6sizFzfLP
         MBbk+qnzx4Jl54AqQr7370gi9rTzoEv2tzKsb9WA+SF5itpoMpwQq79mbijWkFVTxoOI
         381QNKw4CKDv5yLQS8fJpLVRb3kwXUa7jAlSniaDlM/NUaYTTc4cV2XdE5oSbihrUXla
         FsQKnRv/XFumbD7MNgUNGPjdpCN4hXFBkOEpobB85bBNVBtcExaCvFvA1IuYImSDxKvw
         c+3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341735; x=1796946535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBZmXi4STG0UHkk8eGGsdZL2PgheAEOzGnkZQOhQJYI=;
        b=wBrCvln56cWLQLNbGku7Zy9yLloR/XOQjvjl4B6wAUxfKZtraAIPVxS5hYtn5oUNeQ
         svGK5tYE5WCgW2Rw1o5NW+RbwMVHPp5acnusNM4nPHbkH3rOjUJaaCutPp1WT6H/SOsd
         L2k8MzVNuG7WjS4lLQxuihmrKex+3LZacw/AuiadP8vGVcxN8pRWd65W14cRmgbH9m78
         PUc6qyQTijcoljndX0J80D3ixuVumAPli48NrRaaNMDrGd+scnLlYzJWO0pWjrwvv9/E
         /M1tfH1zmeW9O0UNzaWmrXOFt+QVGODbXamwvcOJBtKqff6+VZOtGuWz1jXKcEnJh7gE
         ykuQ==
X-Forwarded-Encrypted: i=1; AL+hErG556Dn9Z2lOw0Yl5rhyr1PE1KkvdXIjXvn251ON0PcDwfZRF5+Q0kZ5Pu/2ncyWjEtbl2DkaA99YUF@vger.kernel.org
X-Gm-Message-State: APuU4Z/hTuwRxaG4BukAt4feHB/5fnUDX7O2/bMdK2IvmkxdGDKbKaoV
	2+5ZykmlpfRqM60hDyz5gjzVS7ypGYrfoDdG99x4dumKZjBm9Fg5GOuclfh7joHZza92T2eILRM
	cUg0XoHUiGAitk2GLATN6wW3zZTplw3ymgtqA
X-Gm-Gg: AZFdTZeIjKEY9Gax5C88PfrlsVeljwxxjTv9swCsm792lGxdRL4AvkyuLwT8t11qoCA
	R7fLvEruMXrJNz8LV/uBIbRDCMcZHuWOoAZXqV4EGo2U4vqpuWEfl9sLb4TDkoqYsY/Fr4Efyro
	KbosOx/uGJfvR20po5fTDoCQBshwdNfyAs1j9Nbcn9yC6MnSn0eaqX3DxaGeX2wxZ96NL7BIwEy
	P+8fsFQn46P+cVfyJCqm+kPmDFl1QPtksxxelUUUjOinqiJo9ph5r0i6di5ADIw3w3gz7yaJr0o
	eQlZGDg5GHVe6pn1SOutjFfalDVWNa5icJhpAm1f8PTVpv9vRjM6DPoJPcrSgiRb7yMj70xSrUT
	5P53yJzkxg5/SvYfhcAIwNxre/ZSeOmaPrNM0b/I=
X-Received: by 2002:a05:600c:4f07:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bbeb8ee95bmr4285445e9.29.1796341735451;
        Thu, 03 Dec 2026 15:48:55 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5b1f17b1804b1-4bbea11babesm1710025e9.7.2026.12.03.15.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:48:55 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 1052834103F;
	Thu,  3 Dec 2026 15:48:24 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH v2 3/3] RDMA/core: Use the CM source port in IP route lookups
Date: Thu,  3 Dec 2026 23:47:20 +0000
Message-ID: <20261203234720.2428689-4-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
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

IPv6 relies on "ipv6: Use the selected nexthop for source address
selection". Without it, IDs hashed to a nexthop group member other than
the first fail address resolution. With both changes, address and route
resolution of 64 rdma_cm IDs per destination over two-way IPv6 ECMP with
hash policy 1 split between the devices on every run. A legacy multipath
route went from 64/0 to between 30/34 and 33/31. Four destinations
through a nexthop group, three of which failed for every ID before, split
between 23/41 and 39/25 with no failures.

Reported-by: Rohit Patil <rpatil@everpuredata.com>
Signed-off-by: Shiva Lingappa <slingappa@everpuredata.com>
Co-developed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
Changes in v2:
- Note the dependency on patch 1 for IPv6
- Add the IPv6 nexthop group results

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
-- 
2.53.0

