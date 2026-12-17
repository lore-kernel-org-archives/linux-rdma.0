Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543862;
	b=4SkpImqUiMQ1OLqM6YLLo9UeCIzRFVZl2n55uo8bQ93bm7iVRnjUoZsFxJSnaSmYaXGJ
	 IkUI3kXcXQIAymsQX5ChTeyEGhMD7j7tZo44Stm0FqLCX0BnV8TPgjun0ZAvL1x+GwIzg
	 fESUK6RYRoiYSRqLK/2Sr3XLP5iytQ5Oiqdw9WoEyOOSdmXc+7E7fr/S2vbwHRzHiR6Xh
	 tsGygbd249jbYZgzp5pRVwfrU5sHlxuCRA1Y1T69imENwPFBwCgPopvf9W+yEo2MpKP8X
	 CVJQenRRGOqL8fMaLoTUV5VQrZ3VngzGf1htUdioefN9QAgZSZyIpvw3qtOFSGKoshg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MTSMKP72swpJPFfZhUOepNnFBeJaISOC70PFCKQrTG8=;
	b=OoeR/5f/UbGbPysZtdRW42ko7wzW694rtCPpXtUiL+RKDX0AMkUTAp8cfUIFLig3McRj
	 FVKwa7a0ayvMYfbnMDGI0ysQt6hY22pZ0wSrHe6PS2RvLo37lg8DZuzmk4RXJv9wCVhL8
	 /wUiaUekuuehUYSHtEhAJb5y6m+HU81ixIk6LDIhROKdaH+Zqru6KJFAQSMADBb3nz6q8
	 grmQ4fn/Xxuet0PYCyNuGhs0EMQgjh+90LF9OBENn/4O8T6l1tvY/CKcLZz+Cx5iUQ739
	 pR6kjFB+u7qCbqCxfnY3kycIUcsDUsdi0T3Z6VHF+mPNsQlI8FypbogV6aa4LtMR9Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Q5aaUkEE;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B07606A323;
	Thu, 17 Dec 2026 21:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B07606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Q5aaUkEE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797543859; bh=4UhblwPVG8HVi2kV1JkDkooPHGe7Wcp9qdR1/qdlMWY=;
	h=From:To:Cc:Subject:Date:From;
	b=Q5aaUkEEffYY0kVVkCgTJnWEvzQ4wxn8KM+98xVciuL5uan0et3FeGiYozK45pf9o
	 V0gT8gvFPN2qzdtECHgE9FFNDsEX+iIjca83cElrsx6IsdBLX58oKzoBzYfTpGTQgq
	 yZMSPf55TuncohVOAJ0ADGWKUHbRy4KhMY683fRq4ED2nVaojoprhrGTh1z5tCYZu3
	 ecXpz83hY3m2EaqhXzyshUiRp3t/oQ29SmboGAAYBhepCkpxAFEacnIeS4oMMf7ueL
	 CuIyjDwtbikv/vpMx98Ksqa/hc5p9uzwrVTPoT4TKeyXyWqwhS05oa5a65K9LIQHrw
	 vtV3cNBcF2jvA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 19B0044C000C;
	Thu, 17 Dec 2026 22:44:19 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Boris Pismenny <borisp@nvidia.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net-next v2 0/4] net/mlx5e: TC offload with IPsec packet offload in NIC mode
Date: Thu, 17 Dec 2026 22:44:07 +0100
Message-ID: <20261217214412.1857499-1-acassen@corp.free.fr>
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

TC offload and IPsec offload are mutually exclusive on a mlx5 netdev.
In NIC mode, this series lets TC filters run with IPsec packet offload
in tunnel mode. In switchdev mode, TC offload and IPsec packet offload
stay mutually exclusive.

In software, xfrm_input() passes the inner packet of a tunnel mode SA
back to the receive path. TC ingress then matches it at chain 0. The
series gives HW the same order (Jianbo req [1]). A chain 0 filter
matches the packet before and after IPsec decryption. With IPsec packet
offload, a filter that is not in HW only matches the packet after
decryption (as today).

Example, in NIC mode, of a filter that matches the inner packet:

  tc filter add dev p0 ingress pref 1 protocol ip flower \
      dst_ip 198.51.100.50 action mirred egress redirect dev p1

. Patch 1 keeps the SA handle in reg_b on a chain 0 miss.
. Patch 2 sends IPsec decrypted packets to chain 0.
. Patches 3 and 4 let TC filters coexist with the tunnel mode SA and the
  policies of IPsec packet offload.

A filter with goto, ct or mark stays mutually exclusive with IPsec
offload. Transport mode SA and inbound crypto offload SA stay mutually
exclusive with TC offload. Nothing depends on skip_sw (Cosmin req [2]).

Tested on ConnectX-7 with firmware 28.48.1000. In NIC mode, inbound
traffic of tunnel mode SA ran with drop, pass and redirect filters, in
IPv4 and in IPv6. Outbound traffic ran with a redirect filter up to the
IPsec TX counters of the device. Without filter, inbound traffic of
transport mode SA and crypto offload SA ran too. ESN and PSP did not run.

v2:
- Drop the devlink param and its TC chain (Jianbo)
- Tunnel mode SA only (Jianbo)
- No eswitch change.

v1: https://lore.kernel.org/netdev/20261214195423.1399212-1-acassen@corp.free.fr/
[1] https://lore.kernel.org/netdev/2f8b8157-fb99-42fc-b7b0-358ab083008d@nvidia.com/
[2] https://lore.kernel.org/netdev/64935ec449f56b584c3c0a968b13fd019291b51c.camel@nvidia.com/

Alexandre Cassen (4):
  net/mlx5: fs_chains: keep reg_b on a chain 0 miss in NIC RX
  net/mlx5e: TC, add a table for IPsec decrypted packets
  net/mlx5e: IPsec, check the eswitch users only in switchdev mode
  net/mlx5e: TC, allow filters with IPsec tunnel mode packet offload

 .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |   1 +
 .../mellanox/mlx5/core/en_accel/en_accel.h    |  34 +++-
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    |  45 ++++--
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 152 ++++++++++++++++--
 .../net/ethernet/mellanox/mlx5/core/en_tc.h   |   5 +
 .../mellanox/mlx5/core/lib/fs_chains.c        |  10 +-
 include/linux/mlx5/driver.h                   |  11 +-
 7 files changed, 224 insertions(+), 34 deletions(-)

-- 
2.43.0

