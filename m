Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831212;
	b=xyNMR83VuaGDJz4B761+iEDbawSqFbH4Za2nWDQfp2302/3KWWMnYOIpQZacpoGQkhLD
	 HXHfDaIqKZN0tJ45muWRq3FRoL8jtLN+IWQfPy0Z7cmvc0/CTPZPP7ZZWZtz2YL0i+mLG
	 QFauDQIgCNMYeaH8OoLrU2kmQmRk/O0yRedEpZtwS2F6OQ0iIsx5cIl1Q8bd6aISMMGs+
	 DsH9DyxDL7Y84nj9z3xCAgTMJv1o1f4+GIm7k7HmekIaSLkNrVtzC/toxvvRB4RNbfHSy
	 SZtsHOeMJ6Zz2PaLNex6s/KLpJeimHs0ILKf2c00fcp8I2h60LTqVvf+77dXX1AesGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=haj4jy8cd0IUobwkG/NqV2kiDxSZl5d8Jf3PtEuNUh8=;
	b=4lDyX+kvy2hSzhIb/y3UlhVBLc3vAQj7hHLf5t820r9Dh6beI2Rx/Z+YbonK7q7Y4L1N
	 UekVYhG4E26ujTYOR4PyQZAKXjGB6y2NuzwrzQI5GC0Hm9zJLbkoi5igqXNFm4ZfwBboI
	 45Sep04xBLBOkPq03ZSonR01rknPxGfoxV0/pY48SYyR4PQ9MdjElOMW5HpADZbJEAREW
	 TD+5cswfHtr8mLn/ziCP/Nd7hKhBRQdqLzQLUvry4rgzRS4go3HtkTj5+rPtTtfqHgOGg
	 fwM5lxaT/SSvR48U6s2D/1wfTCbROMmNg5hrasdbX6wdZ5zan7mY34S/X5I4Uqhvo4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=eX2Y5bCC;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70418606A32F;
	Wed,  9 Dec 2026 15:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70418606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=eX2Y5bCC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796831209; bh=U0NBC67uLDEzvIjTzQv6qkycTAgkw8V1KqJXtfHObyQ=;
	h=From:To:Cc:Subject:Date:From;
	b=eX2Y5bCCCI1Yn83rrDaQDy+ZD+Cs39iqHwiS/49OIw36hqzU1bPmy/jDOTQNMTVTr
	 H7cyvpFLaWdz5wyQiJrD3APu/ohwntqONsrd85PSBoEROrZjgU0oi7UV/iUn6VZ9KB
	 CRs9tn7olspfcyY+hgQFR0gcebRefqvRLRbqFBOYqJT1Chu7Mrgt+DMnsN05VVYozq
	 NRJMFEmVpTE6LVJWlaEV732RXQil43iVubB52v0LDti1PLFUv9c+l1wmKN1NR9SVSG
	 2h48wSQMYkHER6K125jtSCT0gOBxxn1WIk9q4WMDKI+9rPlRmpGcGabVFyv4VBiEcH
	 +BDi6QcdQgmBA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 695A644C0E48;
	Wed,  9 Dec 2026 16:46:49 +0100 (CET)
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
Subject: [PATCH net-next 0/3] flower offload: refuse a tunnel key wider than the VNI
Date: Wed,  9 Dec 2026 16:46:39 +0100
Message-ID: <20261209154644.254476-1-acassen@corp.free.fr>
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
[1]. Its next version drops the enc_key_id mask they prepared for. They
now go on their own.

Multiple AI tools were used to test that series. They found these
problems.

Changes since v3 of that series:
- Drop the sentences about partial masks.
- cxgb4: drop the mask check. Flower always gives enc_key_id a full mask.
  The key check is the one Potnuri reviewed, and his Reviewed-by stays.

[1] https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/

Alexandre Cassen (3):
  cxgb4: flower: refuse a tunnel key wider than the VNI
  nfp: flower: refuse a tunnel key wider than the VNI
  net/mlx5e: TC, refuse a tunnel key wider than the VNI

 .../ethernet/chelsio/cxgb4/cxgb4_tc_flower.c  | 11 ++++++++++
 .../ethernet/mellanox/mlx5/core/en/tc_tun.h   |  3 +++
 .../mellanox/mlx5/core/en/tc_tun_geneve.c     |  8 +++++++
 .../mellanox/mlx5/core/en/tc_tun_vxlan.c      |  8 +++++++
 .../ethernet/netronome/nfp/flower/offload.c   | 22 +++++++++++++++++++
 5 files changed, 52 insertions(+)

-- 
2.43.0

