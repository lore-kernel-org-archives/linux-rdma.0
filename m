Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984767;
	b=dxnj2eDajmn/1D+sjD4552NH6E73BDqi5rZAagoKbPx+aMF4zdEeVjBYbKUsGBvrYbpt
	 Ods2NsQq5NuMkWTe4J+XC7NLyjMgQivXV3qfT7NLhr/ilDRQkn1PY6YQ1mL5Xl5OoHGJ5
	 aKgNqMtXNBEVKsX0eJTv/THPzzn3YJcELJ8FfIt+fXIf+MNN5kHcZTsl+7YHXzcpi6gPK
	 +Mj/PjIWkTUTFoJ/TeJOGF+/5UivZmA2R3D0FYa2vCwe2t5EGp2AMyrsYAbNorkbqKFYZ
	 aTAoCnxFjUYIEB2pLM/9dgFODYLYBKWlhli5UA3RMykdRHcRFDzlsuDbrn8/8+aLZkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984767;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dWiOhMHh21UK1+EgXWMxVXG/rxN+qQylP1yc5EAVjuU=;
	b=KUabdAp8UUQMRrrPO9tVqPYQakiJjUJiN+xojYttQ7iCfB0YE1GrRJsKiMkA0ykowqiS
	 wsC6fVQ2P6OeXBYoHd+PfNBRUuJC6To1gAjNXeBeKBZNAnffrcAm6zG/3FxC3JpbnAiu7
	 aBGmTJD+U04etZBfhxGsD9Vh7aNWyn6xMEOAhXFQSqtK/vjCP6U0aTPduLtn6X0sYIABB
	 QDudo6bdKDhBsKL9BL63fwcPORXyf/5py2gTv6doNDvvPxi6nHpfYNC7Oghu/CNSXJwoZ
	 p8SOPQO45BFA1geihvh0XVy2M6uax9mZsqA+NAnELqBhm5lsWl4rFtGP6lKMFWndb4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b="nUMc/4oQ";
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1B5606A333;
	Wed, 23 Dec 2026 00:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=nUMc/4oQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797984763; bh=bGL9CTdBlZ7dv00uTZ4Af07g0FJ7SRRlfqCO8FyItFU=;
	h=From:To:Cc:Subject:Date:From;
	b=nUMc/4oQfQQPkIpaVQzq/aaiRX98wcWntjVCmxA4MR5cXZtwEC+Cr3xB0+ERfg6xJ
	 n4s2lBgi6vkx7K/ggs21fP31Mbeg6vyN6EED87g+7Ik18a709rI2e1B2vD500ZA8wK
	 NYhuavulxobNQEDF0y4FbktQ3eizf+iulTv7zH3oI5xmaN4Ikb+05QoR5saxYH2naY
	 0okfzBBuaKCK5VCSCHVQdiA3IsHcoOJCsTBNlk01iItpFainmYbGPJM0X3s7iLbZI4
	 cQJ1DkI9TJrDpjajWZNtYhAWxaTufrgHPCpHmId1ZUFbxDMp19EG7VByO0h01KvD1G
	 HxRiRBaNaacjQ==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 52DA244C00D4;
	Wed, 23 Dec 2026 01:12:43 +0100 (CET)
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
Subject: [PATCH net v2 0/2] net/mlx5e: IPsec, fix invalid derefs on xmit
Date: Wed, 23 Dec 2026 01:12:33 +0100
Message-ID: <20261223001236.2696968-1-acassen@corp.free.fr>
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

Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode and also
under lockdep and KASAN. Both redirects run without a fault. Crypto
offload TX SA on the port and on a bonding device get the same IV as
before with and without ESN. Switchdev mode and IPv6 did not run.

v2:
- Test the direction of the SA and not XFRM_XMIT (Sashiko [1])
- New patch 2: no longer read the SA handle on TX (sashiko [1])
- State the filter match for crypto offload with GRO off (Jianbo)

v1: https://lore.kernel.org/netdev/20261217212006.1833772-1-acassen@corp.free.fr/
[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr

Alexandre Cassen (2):
  net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet
  net/mlx5e: IPsec, fix oops on xmit with the SA of another device

 .../mellanox/mlx5/core/en_accel/en_accel.h    |  5 +++--
 .../mellanox/mlx5/core/en_accel/ipsec.c       | 19 -------------------
 .../mellanox/mlx5/core/en_accel/ipsec.h       |  2 --
 .../mellanox/mlx5/core/en_accel/ipsec_rxtx.c  | 14 +++++++-------
 .../mellanox/mlx5/core/en_accel/ipsec_rxtx.h  | 11 +++++++----
 5 files changed, 17 insertions(+), 34 deletions(-)

-- 
2.43.0

