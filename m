Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468477;
	b=U1M7b4H7vgkImaG71xKcVFcem0ZYUtWxnQDLjwB3QFaP+anygky4p8VHV4lWzEOArkWY
	 umHyfoCXrkOZM9I5UsP61Nfa5yuAigkwSYsiYAx+HoRnW//kBQmdTQ68VDuWK8idPcPeY
	 1Y/Td9lF83ZI9qJYCwfFRAeDPyZyVNIszUSO9RR8RkG3h+FMUgzssl+1FXwpVKq3UzHdu
	 34VNVxR6vaD+FR4/vVr5LUFmJgmqEwfnWbtfXurSTgvYfiQtZ5ja4YS9alSF7Jbgq96FG
	 EnnoIsGi9p437Udoj0YtwMnM3XRbjuybAXLFWg0tEoEUv/rGMX+AMDlaQU7UR5mCBvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468477;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xr3vEFYah1lW3u3ZlScJ31G7BIKzMflaRufxDemGFpY=;
	b=aC9E9RB1JmL8xD6Q84VAx+zwA8sTSnAeTyWLsa8nh5Obu0FdmQtQoDpFCcIMK7gc0PkH
	 btvePFpGban/zJQVPXGXVNi+nUuGF+PkGirs9ldhWFvyPPrKSOvMFEJ9oM/GWC+3EkTeM
	 0PqoxlCDfBE8/Fah0k5rgcHygWVhhNQLv1V+KZxOzZKkgvoZr4kmhP4SmlnL1qsOcyRem
	 I9JlDURHsfWUOxv6ukSYJZ+wI3uoTZURLE9fVE1yJtujPNEn/DIFdSO9E0/UPYKI/fu5L
	 OyBzTxWDuNSQYXlTcOHyEBw7gGRc3xqsCRYIJlDo3Cn1RvzzG5+C6krizc+AwwdcQHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=cxruAMdM;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC83606A31F;
	Mon, 28 Dec 2026 14:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=cxruAMdM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798468468; bh=Ka/quASTV2N9CVwdKUmRnaxOnKh4WAheejFAhuHd9uc=;
	h=From:To:Cc:Subject:Date:From;
	b=cxruAMdMoYs0q+kMWTl79vqq7OVPkWYrCJwdWUB9agCqxghNtQEdTOek3776BNskI
	 p8M5pRLROHxfbTNGnFS6+wnRIyH+E6RZ9pQoy9+JWAVCpQFIcfTmPaVb5j+xgfwZcT
	 d1VbVx9OAaR2lR++L4AR/JXNoW83ZVRaZ323BtIfaVxT+8Hu05Xpq6ReTtFdqqN1W5
	 yQQbfYFJz6c3CtRItrWi+eiGvTWA+i0domlAHqWCzjsgPhjjf5GoOW0bd8OdIRBFwy
	 YKW8bMsxUh6TPv/qvr3H6ABYMD0TBVxEEQccDAa932fSymfKBVhBzY7YrBZRrSm8Z1
	 dQMRuZd7jKHnQ==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id C0F4C44C0DB8;
	Mon, 28 Dec 2026 15:34:27 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Boris Pismenny <borisp@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Jarod Wilson <jarod@redhat.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net v3 0/2] net/mlx5e: IPsec, fix invalid derefs on xmit
Date: Mon, 28 Dec 2026 15:34:18 +0100
Message-ID: <20261228143421.2496980-1-acassen@corp.free.fr>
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

TX data-path of mlx5e casts the SA handle of any secpath to an mlx5
SA entry and calls its set_iv_op.

. Patch 1 covers a packet with an RX SA. A TC ingress filter redirects
  it in sw after IPsec decryption.
. Patch 2 covers a packet with the TX SA of another device. A TC
  egress filter of a bonding slave redirects it.

Tested on ConnectX-7 in NIC mode with lockdep and KASAN. Both redirects
run without a fault. A packet with XFRM_GRO is sent as received. Crypto
offload TX SA over IPv4 get the same IV as before with and without ESN.

v3:
- Also skip a packet with XFRM_GRO (Sashiko [2])
- Patch 2: refer to the drop proposed in xfrm (Sashiko [2])

v2:
- Test the direction of the SA and not XFRM_XMIT (Sashiko [1])
- New patch 2: no longer read the SA handle on TX (sashiko [1])
- State the filter match for crypto offload with GRO off (Jianbo)

v2: https://lore.kernel.org/netdev/20261223001236.2696968-1-acassen@corp.free.fr/
v1: https://lore.kernel.org/netdev/20261217212006.1833772-1-acassen@corp.free.fr/
[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr
[2] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223001236.2696968-1-acassen%40corp.free.fr

Alexandre Cassen (2):
  net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet
  net/mlx5e: IPsec, fix oops on xmit with the SA of another device

 .../mellanox/mlx5/core/en_accel/en_accel.h    |  5 +++--
 .../mellanox/mlx5/core/en_accel/ipsec.c       | 19 -------------------
 .../mellanox/mlx5/core/en_accel/ipsec.h       |  2 --
 .../mellanox/mlx5/core/en_accel/ipsec_rxtx.c  | 14 +++++++-------
 .../mellanox/mlx5/core/en_accel/ipsec_rxtx.h  | 13 +++++++++----
 5 files changed, 19 insertions(+), 34 deletions(-)

-- 
2.43.0

