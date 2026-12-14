Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278073;
	b=B/YDABINR/T+HOOXedUjYKDrAtuKr5SUK6tYqNPLl5415xs/UTcsPS0Hd+y605Olp5FJ
	 L/EQ/K1/kCqq31TcuHCQ2oHNCPjKT3AK1vVwm5lZkiOajASyyMH+MI2bmv4NAO+KOr77w
	 DM/uGlR14J7Cd0OWLJUWuGqm8GLffO37TSAaQ+qHySo5mwtMcLfiDenEbIPPVM55HKxle
	 +nZt7Sg5vxunBMct+ciekV7Z+53csA1oc9hMIdAOl/AOpde2ZxcO1i0kRAxzBhynzi4bd
	 bhfUXbhY+2nIw6zxn0JNjgA93mdPYGMbmm94MSTz2zLMi8lXVOIyptMVMyTNfDY5jdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278073;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nMNOGcyrlyuje+r89UXK95UMv7/ZI0Rnhd6/ziEMt6I=;
	b=WUs6VxfXfdw8UtW5CX/WL4E8HDjGcipQ/ziOUIdVBAomelKtCu7+sBgRD5wSAKNLTmrC
	 u8YFNExTOUh22MbKyeYNGQP78h6EUqnAuUbbwaGw6BPV4KefNkTtyNSeeopeRUW43o212
	 UEaBLZlUabpqj4fHNfqLVxcxMY/Mdk9eQU0RKm5qGSIaQibH+1cIvHaxxUFHa08Btz2Pu
	 gsf1+3Ouvis7P6Q1kxFZuNzOnVTcog/k/A8lchznagaxsJQibC6Pc//lrBap4l3ZaFhSS
	 OfBR/jZJqnqTBL3VCpxPzRF09IA0HKxSnDyVtN6BVV5zHq19Ul3pC+ZocquIelUgFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=jEGTzFvx;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1760A606A327;
	Mon, 14 Dec 2026 19:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1760A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=jEGTzFvx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797278069; bh=I8+KRCpOmP+Kh1jezuYt5KX5+W6RO/pLthbiaVqd84E=;
	h=From:To:Cc:Subject:Date:From;
	b=jEGTzFvxMBvSj8paxCayxo1A2hjUzK0mcpA6Nak/M24ApZTfrCSkQhXgLmvnEs9OT
	 3REfvzMCPmRrUgjAdAvWoXoB+7ImXkd6hqYEjRTMjeV4d8lemi6cxZV2KB3aN2P7Rv
	 xX2VX+dpBj7wY9er9Xba6s82ssEvrNST6r93UjDgPk0v0gWBZ+H2J9DzSJX4ptaVcz
	 4yP031Iu00GfUN2TXw3fyapePrcdzwJNiENQJVPSSdoCbfB6kfq0X9uibSyLdoVMif
	 1Dh1cAEQBU7eUSmpgZnAZv0Pksswy4urtjhC58V5JZn+Mds+ZiEAkvh/tbxWCXK3v2
	 VcnPWoalt8gUw==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 632C044C0551;
	Mon, 14 Dec 2026 20:54:29 +0100 (CET)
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
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next 0/4] net/mlx5e: TC offload with IPsec packet offload in NIC mode
Date: Mon, 14 Dec 2026 20:54:14 +0100
Message-ID: <20261214195423.1399212-1-acassen@corp.free.fr>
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
In NIC mode, this series lets TC filters run with IPsec packet offload.
They match the packet after decryption. In switchdev mode, TC offload
and IPsec packet offload stay mutually exclusive.

Example, in NIC mode, of a filter of one TC chain that a devlink param
selects:

  devlink dev param set pci/0000:31:00.0 name postdecrypt_chain \
      value 5 cmode driverinit
  devlink dev reload pci/0000:31:00.0
  tc filter add dev p0 ingress chain 5 pref 1 protocol ip flower \
      skip_sw dst_ip 198.51.100.50 action mirred egress redirect dev p1

. Patch 1 adds a TC chain for IPsec decrypted packets and its devlink
  param.
. Patch 2 offloads the ingress filters of that chain index to this chain.
  This does not depend on skip_sw (Cosmin req [1])
. Patches 3 and 4 let these filters coexist with the IPsec packet offload
  SA and policies.

In software, a filter of postdecrypt_chain is only reached through a
goto action. In HW, decrypted packets enter the chain without one.

Tested on ConnectX-7 with firmware 28.48.1000. In NIC mode, inbound
traffic of packet offload SA ran with drop, mark and redirect
filters in tunnel mode. Transport mode ran with drop and redirect
filters. Outbound traffic, IPv6, ESP in UDP, ESN and PSP did not run.

[1] https://lore.kernel.org/netdev/64935ec449f56b584c3c0a968b13fd019291b51c.camel@nvidia.com/

Alexandre Cassen (4):
  net/mlx5e: TC, add a chain for IPsec decrypted packets
  net/mlx5e: TC, match IPsec decrypted packets in postdecrypt_chain
  net/mlx5: E-Switch, block only mode changes for postdecrypt_chain
  net/mlx5e: TC, allow postdecrypt_chain with IPsec packet offload

 Documentation/networking/devlink/mlx5.rst     |  16 ++
 .../net/ethernet/mellanox/mlx5/core/devlink.c |  24 +++
 .../net/ethernet/mellanox/mlx5/core/devlink.h |   1 +
 .../net/ethernet/mellanox/mlx5/core/en/fs.h   |   1 +
 .../mellanox/mlx5/core/en/tc/act/ct.c         |   6 +
 .../mellanox/mlx5/core/en/tc/act/goto.c       |   8 +
 .../mellanox/mlx5/core/en_accel/en_accel.h    |  34 ++-
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    |  40 +++-
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 201 ++++++++++++++++--
 .../net/ethernet/mellanox/mlx5/core/en_tc.h   |   7 +
 .../net/ethernet/mellanox/mlx5/core/eswitch.c |  15 +-
 .../net/ethernet/mellanox/mlx5/core/eswitch.h |   6 +-
 .../mellanox/mlx5/core/eswitch_offloads.c     |   7 +
 include/linux/mlx5/driver.h                   |  11 +-
 14 files changed, 336 insertions(+), 41 deletions(-)

-- 
2.43.0

