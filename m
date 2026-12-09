Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832570;
	b=f7xELMG9AxLXy/ziVSOM6eKPHYfP0S+Mmn0eYb3+/eUYAhQMnkHui3Us0w/kgBRvcKt2
	 fp6VVLEPSTq/F67nbDoM+AfoZVxDdrLZrCtonUuNAdjSsgyHOccEisbIXAKXbcX2KAYuG
	 Z6xdCpzkOLN5ieJ7NEfoWWyL+t4ZI1uAfbx+bIcwLWSjzm6StoVaHs6IKRUjRXhh7rVk0
	 +gg2fmwAIr19S84XrIqqptvbndPK2XA54nFNZ97Psllw/8fTFlcm8QV/ZuuIbJ1Jg1F6J
	 qeYY0mwISrxyj91+7yTIsgT0/pbar628tU4CmSqhWBgiI2AaPCtyabdtTSOkDaTvZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832570;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BoXr1D5pRruLluDJeCAWDbW7tHXb98ae+HCqcJuwx7k=;
	b=aFrf3euZ4HlE8JcqzDMjLaiCWnzkIlV873s03s8InZx1DklllMBTX6vGiZllbfY2Mm9K
	 9BImL+aPRazZaSbsNAZnaLa5UwTvj/qwTta1LJzYgp1GMEMJkPPEhQUkmtl3sPJLfYHhY
	 W+yPhnPUyhTaae8JwH0wGqM6zBq1rscvTyzpHWcsCjg+pw3dKLtYhaEabym59452bw8Lq
	 tdkmuQZHDxB9FVnNIj/ZsREsH4yehAGRr/lIhbigpNaUYsKLVGoJzmi6b+pf+/ERYsPIn
	 1SiBGHpu4psJtLspJvNBmoKHJKYJi2iMxuMu9fiW0j41QxMrumZRWUVnJo386Srpi6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=rFZGkH3q;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A490606A32F;
	Wed,  9 Dec 2026 16:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A490606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=rFZGkH3q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796832567; bh=y1mmwMivzVW6ZOFJ5uyZKpNRljbl55gJjVecX3C/v3k=;
	h=From:To:Cc:Subject:Date:From;
	b=rFZGkH3qLbUfD2mwFr9Co1ijULQRxiLYXIuwI8rczYwmcH/h8Fv7bYNkmyt7+g+iF
	 i7nmIP9S6JS/mubfYXQ9MW6WXVNIImQ2U44DBnk9/y2tahOXiZLzChZqbp71QnSak2
	 cEebCSMgsiSS6NqomZ+rUZvlEHGP0rED3FzB1loE/+m3lryH4HAWv609R669gN7yNj
	 +JGQtYuiTXn34UataIVgs+EWKDfdj/Gn5i2BF0s9Hh2sat2aR2ko4RSk7NRuArbeyj
	 S7yv92XAeHpg3GNaiVOvEqAkaN+8u47Z6KGWnc5kDowMH5M0BPjA7YRXsPfqqOttXF
	 Bq2CLzqJmHMBA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 0769944C0042;
	Wed,  9 Dec 2026 17:09:27 +0100 (CET)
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
	Jianbo Liu <jianbol@nvidia.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>
Subject: [PATCH net-next v4 0/6] tc flower: tunnel key partitioning for RX queue steering
Date: Wed,  9 Dec 2026 17:09:13 +0100
Message-ID: <20261209160921.274900-1-acassen@corp.free.fr>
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

RSS cant spread GTP-U traffic between a few endpoints. The outer headers
barely vary and mlx5 does not hash the TEID. One flower rule per TEID does
not scale.

Add a flower key for the GTP-U TEID with a mask and offload it on mlx5e
NIC flows with skbedit queue_mapping. One rule then steers a block of
TEIDs to an RX queue. This "TEID partitioning" supports fine-grained
session placement. In a 5G mobile network, the UPF can place a session on
a CPU by allocating its TEID from the right block [1]. Any scheduling
algorithm can then pick that block.

  tc filter add dev eth0 ingress protocol ip flower skip_sw \
      ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
      action skbedit queue_mapping 1 skip_sw

The TEID key reads the packet as received, and software matches it
too. enc_key_id keeps its meaning, the key of a decapsulated tunnel. A
later series will add the same kind of key for the VXLAN and GENEVE VNI
and for the GRE key. This series builds on an earlier GTP-U work [2].

Patch 1 adds queue mapping to mlx5e NIC flows. Patches 2 to 4 add the
TEID key to the flow dissector and flower, with its test. Patch 5 offloads
it on mlx5e NIC flows. Patch 6 documents the result.

Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode. GTP-U needs
flex parser profile 3. The selftest passes under QEMU and skips on a
kernel or a tc without the TEID key.

Multiple AI tools were used to test this feature.

The iproute2 support is posted separately as v2.

v4:
- Reduce the scope of the series to the GTP-U TEID only.
- Replace enc_key_id without a tunnel device by a GTP-U TEID key that
  software matches too, as Jianbo suggested [6]. Patches 2 to 5
  replace patch 10 of v3.
- Drop the enc_key_id mask. The TEID key has its own mask, and RX queue
  steering no longer needs it. Patches 1 and 5 to 7 of v3 go with it.
  Patches 2 to 4 of v3 still fix a key wider than the VNI and go in a
  separate series [7].
- Patch 9 of v3 fixes a bug of its own and goes to net alone [8].
- mlx5: keep the TEID match to NIC flows, as Jianbo suggested [6]. The
  eswitch part and its min inline check are gone.
- Rebase on net-next.

v3:
- cxgb4: add the Reviewed-by from Potnuri.
- selftest: skip when tc or the kernel drops the mask.
- mlx5: new patch 9 refuses the tunnel keys that mlx5e used to ignore
  without a tunnel device. Patch 10 now only lets enc_key_id through.
- mlx5 outer key: refuse a VXLAN or GENEVE mask that leaves no VNI bit,
  like cxgb4. In v2 the firmware refused such a NIC flow and tc got
  EINVAL without a message.
The selftest and patch 9 changes follow the Sashiko review of v2 [4]. The
sashiko.dev review of v2 found the VNI mask one [5].

v2:
- cxgb4: also refuse a mask that leaves no VNI bit.
- cxgb4, nfp and mlx5: add Fixes tags.
- selftest: run the enc_key_id mask test in software only.
- mlx5 queue mapping: refuse it after any terminating action.
- mlx5 outer key: refuse other tunnel keys and representors that need
  inlining.
- docs: drop a wrong sentence about skip_sw and name the tunnel ports.
- nfp and selftest: wrap two lines over 80 columns.
The first six follow the Sashiko review of v1 [3].

v3: https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
v2: https://lore.kernel.org/netdev/20261117092915.255194-1-acassen@corp.free.fr/
v1: https://lore.kernel.org/netdev/20261109131039.959438-1-acassen@corp.free.fr/
[1] https://gtp-guard.org/articles/5g-upf-pump-up-the-volume/#benefits-of-range-partitioning
[2] https://github.com/acassen/research/tree/main/UPF-flow-steering
[3] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261109131039.959438-1-acassen%40corp.free.fr
[4] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261117092915.255194-1-acassen%40corp.free.fr
[5] https://lore.kernel.org/r/sashiko-outbox-220570@kernel.org/
[6] https://lore.kernel.org/netdev/e70f147f-d9b0-46b2-8104-2c1f7ceb782d@nvidia.com/
[7] https://lore.kernel.org/netdev/20261209154644.254476-1-acassen@corp.free.fr/
[8] https://lore.kernel.org/netdev/20261209154503.252869-1-acassen@corp.free.fr/

Alexandre Cassen (6):
  net/mlx5e: TC, offload RX queue mapping in NIC flows
  net: flow_dissector: add a GTP-U TEID key
  net/sched: cls_flower: match the GTP-U TEID
  selftests: forwarding: tc_flower: test the GTP-U TEID key
  net/mlx5e: TC, match the GTP-U TEID in NIC flows
  docs: networking: describe GTP-U TEID partitioning in TC queue
    filtering

 Documentation/netlink/specs/tc.yaml           |  8 +++
 Documentation/networking/tc-queue-filters.rst | 17 +++++
 .../net/ethernet/mellanox/mlx5/core/Makefile  |  3 +-
 .../mellanox/mlx5/core/en/tc/act/act.c        |  1 +
 .../mellanox/mlx5/core/en/tc/act/act.h        |  1 +
 .../mellanox/mlx5/core/en/tc/act/rx_queue.c   | 67 +++++++++++++++++++
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 29 +++++++-
 .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  1 +
 include/net/flow_dissector.h                  |  9 +++
 include/net/flow_offload.h                    |  6 ++
 include/uapi/linux/pkt_cls.h                  |  3 +
 net/core/flow_dissector.c                     | 31 +++++++++
 net/core/flow_offload.c                       |  7 ++
 net/sched/cls_flower.c                        | 35 ++++++++++
 .../selftests/net/forwarding/tc_flower.sh     | 58 ++++++++++++++++
 15 files changed, 274 insertions(+), 2 deletions(-)
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c

-- 
2.43.0

