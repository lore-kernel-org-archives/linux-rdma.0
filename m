Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271316;
	b=won5s8wMZ4wNolSyKB97nvm6DEOXU+3IiFnlm7UGgyXJ9PWXCgjoi8wpoVNyvoqzNPxl
	 8EExS+Vh5Kzs664UQykeqUw3Okk0ioPfBc5G7JSbyKua/xIgdmHgAyts+0z0zpAlDl287
	 jhattE482VsQuiVCWrNO6iJtDqXcLMxrVC1x7Edx5q41afrqH1eulc5rDuI8dnTb4itb+
	 2b/l8nE+Cr2HHdDNcON9sxbDGXI0pLB/9x4Yvn5ImGAMtwdB48XwMYLk4Zecz4rmII65U
	 7zasW+k3jC0P8ircCqu1Fvv4TcRniWwDHTrTnH8gx3kSxxT1jIB8fokkt9fXn7J21KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yOT+17r2C6DAULVOVvTLFrzbR7Nbv0EXxNRgukiz2dU=;
	b=P+pHR+f5kFzlF67GSpMPryMemEf5xXXSsO7LlN8Qiojrz0OszNPrHAYb7hZf1v0XrL0Z
	 QqIEa539UFhFlQGZ8/x+1ViOiQ76AgiECCG1hi6NrxrCnzY1VAvNVsqX1Qp+HbWKkKiMk
	 t2QZXtNya80Ko0w0m3ZTo7rj7PPh0tiEri4AKPh8zwS3+D8lzziCxJIcf4Xqr/UQzP2wj
	 L9ODqSTO0+LalSqbPRN+Dk5VdJghAt4oOHF1c4VV45Vvs8rQgIp6fUqOryHxYAIbJQGtO
	 63zAAhO1/PwsKt8N9xPleOOypuWFjDmrbOE0uygtKvc08eDA5ZR0Iyve1+MlFQ3etNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=p7137sUI;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B9E606A31F;
	Mon, 14 Dec 2026 18:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=p7137sUI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797271312; bh=CglbqYQ8ReI+rYma54+XgccaLPac8E4NJz1vTFudH8s=;
	h=From:To:Cc:Subject:Date:From;
	b=p7137sUIXA7UAr/osItdkwi4Qj3sGrkaE81bkp3bE3oq4NCW6bJvbbLBJgOeM5eA+
	 +aCpp/4UUIBzQ6HNF4CAdAh304622fxbhqR2fG01JjobrxYkJJGUx/J0+Jahd1TaEa
	 AbK2tFmqyEqUfiMr99WLrhNyH5DwlUx1lYP1VpLG6h30gk1sxol0wX3A6+re4V/GsL
	 CBjfjNNteiSdPHwoAVG70DYx3PUvkNDY0yGt3NJknlnnLBvqT1SXpErzBBi0A3foiD
	 E2oNR8hGYxantdhZMIBx/A187EZZeDkFDq6SKd/+FLYi7Hl4uMcfdIF9LKBfmPDg/y
	 zThO75ISkZSgw==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 0795F44C6E42;
	Mon, 14 Dec 2026 19:01:52 +0100 (CET)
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
Subject: [PATCH net-next v5 0/6] tc flower: tunnel key partitioning for RX queue steering
Date: Mon, 14 Dec 2026 19:01:36 +0100
Message-ID: <20261214180145.1290933-1-acassen@corp.free.fr>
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

The iproute2 support is posted separately as v2 [9].

v5:
- mlx5: check the queue of a rule against real_num_rx_queues. The
  lockless read of num_channels could be torn.
- flow_dissector: ignore a header with another GTP version. Patch 5
  notes that ConnectX-7 does not check it.
- selftest: send a GTP version 2 header. Report a skip on an old tc or
  kernel and fail on a refused filter. The negative check uses its own
  handle and removes its filter.
- docs: say where mlx5 offloads the key. Move the channel note under the
  queue_mapping item and fix its off by one.
- mlx5: patch 1 notes that a rule skips the VLAN and MAC filters, like
  an ethtool rule.
- mlx5: move the GTPU key after CVLAN, away from the tunnel keys. This
  series and the net fix [8] then apply in any order.
The first four follow the netdev Sashiko review of v4 [10].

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

v4: https://lore.kernel.org/netdev/20261209160921.274900-1-acassen@corp.free.fr/
v3: https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
v2: https://lore.kernel.org/netdev/20261117092915.255194-1-acassen@corp.free.fr/
v1: https://lore.kernel.org/netdev/20261109131039.959438-1-acassen@corp.free.fr/
[1] https://gtp-guard.org/articles/5g-upf-pump-up-the-volume/#benefits-of-range-partitioning
[2] https://github.com/acassen/research/tree/main/UPF-flow-steering
[3] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261109131039.959438-1-acassen%40corp.free.fr
[4] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261117092915.255194-1-acassen%40corp.free.fr
[5] https://lore.kernel.org/r/sashiko-outbox-220570@kernel.org/
[6] https://lore.kernel.org/netdev/e70f147f-d9b0-46b2-8104-2c1f7ceb782d@nvidia.com/
[7] https://lore.kernel.org/netdev/20261211072315.1733689-1-acassen@corp.free.fr/
[8] https://lore.kernel.org/netdev/20261211071934.1730398-1-acassen@corp.free.fr/
[9] https://lore.kernel.org/netdev/20261209160948.275391-1-acassen@corp.free.fr/
[10] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209160921.274900-1-acassen%40corp.free.fr

Alexandre Cassen (6):
  net/mlx5e: TC, offload RX queue mapping in NIC flows
  net: flow_dissector: add a GTP-U TEID key
  net/sched: cls_flower: match the GTP-U TEID
  selftests: forwarding: tc_flower: test the GTP-U TEID key
  net/mlx5e: TC, match the GTP-U TEID in NIC flows
  docs: networking: describe GTP-U TEID partitioning in TC queue
    filtering

 Documentation/netlink/specs/tc.yaml           |  8 +++
 Documentation/networking/tc-queue-filters.rst | 18 +++++
 .../net/ethernet/mellanox/mlx5/core/Makefile  |  3 +-
 .../mellanox/mlx5/core/en/tc/act/act.c        |  1 +
 .../mellanox/mlx5/core/en/tc/act/act.h        |  1 +
 .../mellanox/mlx5/core/en/tc/act/rx_queue.c   | 67 +++++++++++++++++++
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 27 ++++++++
 .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  1 +
 include/net/flow_dissector.h                  |  9 +++
 include/net/flow_offload.h                    |  6 ++
 include/uapi/linux/pkt_cls.h                  |  3 +
 net/core/flow_dissector.c                     | 33 +++++++++
 net/core/flow_offload.c                       |  7 ++
 net/sched/cls_flower.c                        | 35 ++++++++++
 .../selftests/net/forwarding/tc_flower.sh     | 67 +++++++++++++++++++
 15 files changed, 285 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c

-- 
2.43.0

