Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973806;
	b=y6x6YWC+rNRkmsYeAHEvzPD/p5RZvVK9B+JIKEaj97rjvk6tA6fCma9npw6neSUdkrbg
	 F+FdrlZHjSc3hWM8i7UnSuqxB5rPBcp7lDjak2eZeQ3+dz/4KpQY3s2fmlsCEXyJzbWfp
	 UlVBNCmjgUAmweV60mhDPi3q/hd0pQxRAea7it0gFnCg721IxBTXc2EYriW0hQWXH+H3p
	 wIE1qYIweEVNH7QKKTYCrT52+R3N6eVcd8g1lgmz9O5/94bf/vHrHEWdM+588uD78a0BM
	 97zSvPeNXiA5ap2C/GIVjjhbd4Uc1Jt5L6F3GoijViRlgYDX3IxAGqRMz9TCCTRO+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7fFhlo6O0nU9FtqwL8/kGzvd3HNEMFxvycSI26XRbvs=;
	b=sRNrM5afOPQ+KBBZP3vMJTF+rUYkz5u+d34O+ZBPsYWTYVQzDEzUMvPv5IcuZC7BMbkd
	 ygPzpCxcMbEfDAyZLLxgKRcL7bslTq4VKOganm7FAbAf0t5TjFnTZkdqBrvxHK3qBLG15
	 bb2SxChYwofkbe34EBIJXmHUynk2xdcuejAUiiJwlddDXCiroU1f2Xq7KtoLwhDTa/+/z
	 mFs2G3vOyY7X3TgD6Jime7NO6tAm6OjQijH6u7UJGwWqkxPkaDzEBJ8Fj58xg58RpD6JD
	 3O746qyrbXHSQtbBeInMRloMbrzWKm6sKiwlS5GVXhnt/bF2Hfe2J65MEoeRyE8k8xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b="R5xqn64/";
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D78606A31D;
	Fri, 11 Dec 2026 07:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=R5xqn64/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796973804; bh=PUybDI2KhaDZ71PICsg4rZZucItPPX0W4v6ABSn1XLY=;
	h=From:To:Cc:Subject:Date:From;
	b=R5xqn64/a7m7aF/MuBw6Sukq8IJ43W4VY3NELHThoj0Apw1r5c2zEa4sxqFkds4wJ
	 DbCn6lwvRZ528x1vm4WUfjCEs8KZOEolmx5wvwocZZYGXY02a7rj+vlfgLqMwfsOXA
	 +spFGdc+Yho/P9Xy1HgI5ilAXMnkwdVyjXks/R51VFUovHNu/0SmTZYE7rlKb/AxsG
	 AIxrI+IuyoxnEFcuh+wZNZctEqOAQTxTiLVWu6sSWeovYPIoq9Iz3UFecd+rNbBQSv
	 yG62Qh18yD2tSCiUAY04btpLZssDPmTCdERoUj/Na0VbDYcNR+phakATH6Ce/6dT3P
	 2N4lApZl5xWRA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id AF4B444C0278;
	Fri, 11 Dec 2026 08:23:23 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Potnuri Bharat Teja <bharat@chelsio.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	oss-drivers@corigine.com
Subject: [PATCH net-next v2 0/3] flower offload: refuse a tunnel key wider than the VNI
Date: Fri, 11 Dec 2026 08:23:11 +0100
Message-ID: <20261211072315.1733689-1-acassen@corp.free.fr>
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

cxgb4, nfp and mlx5e match the enc_key_id of a VXLAN or GENEVE flow as a
24 bit VNI. They truncate a key above bit 23, and the rule then matches
another VNI in hardware. Software never matches such a key. Refuse it.

These were patches 2 to 4 of the tunnel key partitioning series up to v3
[1]. Its v4 [2] drops the enc_key_id mask they prepared for. They now go
on their own.

Multiple AI tools were used to test that series. They found these
problems.

v2:
- mlx5: use VXLAN_N_VID as Mark suggested.

v1 (changes since v3 of that series):
- Drop the sentences about partial masks.
- cxgb4: drop the mask check. Flower always gives enc_key_id a full mask.
  The key check is the one Potnuri reviewed, and his Reviewed-by stays.

v1: https://lore.kernel.org/netdev/20261209154644.254476-1-acassen@corp.free.fr/
[1] https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
[2] https://lore.kernel.org/netdev/20261209160921.274900-1-acassen@corp.free.fr/

Alexandre Cassen (3):
  cxgb4: flower: refuse a tunnel key wider than the VNI
  nfp: flower: refuse a tunnel key wider than the VNI
  net/mlx5e: TC, refuse a tunnel key wider than the VNI

 .../ethernet/chelsio/cxgb4/cxgb4_tc_flower.c  | 11 ++++++++++
 .../mellanox/mlx5/core/en/tc_tun_geneve.c     |  9 ++++++++
 .../mellanox/mlx5/core/en/tc_tun_vxlan.c      |  8 +++++++
 .../ethernet/netronome/nfp/flower/offload.c   | 22 +++++++++++++++++++
 4 files changed, 50 insertions(+)

-- 
2.43.0

