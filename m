Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551294;
	b=srAMTaRpjEhHPHl68p38FjBziCDrNl95gZf01ZmGjR5tAO5hLw4M7cuNPmfx+0wiPYpJ
	 1S0CbuCdbOTZWUgSTcB/LoMOA5Fzz71MmMdDVviaZxxA05qABx3cQVWLM4yfqOn7LGxb1
	 MVTy03fDmXX0HFad3TSooT9lXkYeorjIvNq8t6E4Qumdlh185FpFd0FFG5bdbPRCJbjkH
	 GLHRbH/HIVKw5giyyIW8INi4HqfJPO+mNcUQq1/rI5Yq1u05FZs/ovwR0lJEYukVREFll
	 gMm3+h5SAE1wkc/TSm7uyjZ5M5/El8xWYvqjideFiQGJ4/kmsNMgJox2DdnZfQAlSgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=cFYPnZvT1Bs9i+CZuZyveGOApuiZCglHZYK1I8M3yd0=;
	b=Yf6kf3RZ1grqtOIzh8mwPF1kurWeSTU8H4UKcQkzNFH/CSubtvEOvjdNCQUyXURg2mg8
	 8rQrQorsgXHU+Hv+ijuZ3Jq3Fc1fiemJKJsXf8BBAE61hr0toHjk0oyQUo/3yduYb33hY
	 deMETjeG/RUd2hhoUyfUFdmjc1VfZkfj2jFPSyAFcqcJpZ35QFbVnkbkK7Yd9eXfx62Ig
	 Zxy0VXFlly1VLD8YexLdf9lNxIJ77gMFQJ4T8sK5H5JERwLKbnkxSZE/1acz7HuIy2RwB
	 m/jsiy8R2tRuDGy+VfoJOsxV339dG6JP8RibUIeQ7gYMQVEq/0S4F8zRVN3nyiU2TzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eOyRxM7j;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C6B606A323;
	Thu, 17 Dec 2026 23:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C6B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eOyRxM7j
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMUQL1304553;
	Thu, 17 Dec 2026 15:47:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=cFYPnZvT1
	Bs9i+CZuZyveGOApuiZCglHZYK1I8M3yd0=; b=eOyRxM7jnzbPOUggpfeduicE9
	dguRoIhmwbI3vJXtf42X0ERAkmPKwy4JD812tIRMEY+NazBmJWfooBPZbVEPrrlH
	o52XeZ5Q1kXJ072Vb9Z7e3dPAxaKUvSplXrUfn81RgtxXF/FdXTpdZatuAbOckVr
	1maAqKbfWqi+THVhTdXC4e+txqgdJUZYH0OywCIM90Gq3QPYv93JxBQgveK6g2/J
	D/nta7CcqKYsbddJVhKaaYk5m9zBv5UpamtlMMrPI7d48vn9fG2DF24pzzOFJLst
	SkexYxneaH72216p5vK4vhU2H9CesbYnUlZzAVKqT9a5hh4Pv+dp+6IKgsbXg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jmad065qs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:47:36 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::1e0f) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:47:35 +0000
From: Todd Freed <toddfreed@meta.com>
To: <netdev@vger.kernel.org>
CC: "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?=
	<bjorn@kernel.org>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu
	<cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim
	<jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky
	<leon@kernel.org>, <linux-doc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni
	<pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed
	<saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan
	<tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
        Qingfang
 Deng <qingfang.deng@linux.dev>,
        =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan
	<skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu
 Baerts <matttbe@kernel.org>,
        David Ahern <dsahern@kernel.org>,
        =?UTF-8?q?Jonas=20K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu
	<hangbin.liu@linux.dev>,
        Alexandre Cassen <acassen@corp.free.fr>
Subject: [PATCH net-next v5 00/12] psp: socket-less associations and tunnel mode
Date: Thu, 17 Dec 2026 15:47:06 -0800
Message-ID: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX1K1wpkh6uceD
 lRUjttAaCaACcx/SXNjXWll8sddYCPYb5Hr7jUHt2k423GqHCMv8BOvmNaruSjd9FOGEVhCphRf
 5cbl8hGYu4n4gLxh25yarhzz6KeJhJJPg3QHb7ZwCb/9dj/3McWK0UO4uueAJ7yAoSe5GowkOm7
 MB3jmujlMT2J4JwIJZolT4XXuicGzyJ73Y6rXjDMjfze7NeGOivVlPbEsrW5FFte30GUmJlqnuY
 6PGK4IKdtcWuEG/zLMusyvy26UIurcFWW/uk/e6a/PNwSqIhJEi9148zqGFzaw4T0hMHtep+kyT
 BFXbOYlnLlAmrg/MwPpD5Ums5Ck9r9oUXhqrGzV4ecZxzvie9oVLK8em+1cCoaQLlcBLkDgtlQn
 1+8uTwCSndpqDyO4948c0aZ6WpquRDL9sgVT8A7D9gSt4nCAyplD9kH8olLb2pP4oxS49spHeHi
 JbD4A9Th0kc10rGdx2A==
X-Proofpoint-ORIG-GUID: aRnIKx2xRr8ktRClBUzBVef3ESm3vJ3C
X-Authority-Analysis: v=2.4 cv=dt5OmFg4 c=1 sm=1 tr=0 ts=6b247498 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=NEAV23lmAAAA:8 a=kG0nNuNs1d3m08F9sEoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: aRnIKx2xRr8ktRClBUzBVef3ESm3vJ3C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX/1ucgxGI10Q3
 oxiTA47gUEkwR9Vjr3rENm6BFevSNGGKBfcAzFjoCu18HyNP6p3HaR1GrBNFBZxPis8FCcvKVI2
 7/90pV94FWWUCau7KMmtbGcSByGnUQU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

PSP associations today are bound to a TCP socket when created. Traffic
on that socket is encapsulated in transport mode PSP, and encrypted.

This series adds PSP associations which aren't bound to a socket, and enables
PSP tunnel mode to be applied to forwarded traffic. You can use this to
transparently encap flows in PSP tunnels, with help from userspace to manage
the tc rules and orchestrate key exchange.

Socket-less PSP is managed over the PSP netlink family. Tx associations
hold the peer's key in the device, and are addressable by ID, for the tc
psp encap action. Rx does not have any kernel state.

Tunnel mode uses a PSP tunnel device, like a vxlan or geneve device in
external (collect_md) mode, and the tc psp action:

  ip link add psp0 type psp

  # Tx, on the representor of a VF: offload only
  tc filter add dev eth1 ingress protocol ipv6 flower skip_sw
      action psp encap assoc 7 src_ip 2001:db8::1 dst_ip 2001:db8::2
      action mirred egress redirect dev psp0

  # Rx, on the PSP tunnel device: routing to VF by SPI
  tc filter add dev psp0 ingress protocol ipv6 pref 10 flower
      psp_spi 0x80000001 psp_ver 0 psp_dev 1
      action psp decap
      action vlan push_eth dst_mac 02:00:00:00:00:01
          src_mac 02:00:00:00:00:fe
      action mirred egress redirect dev eth1

  # and a catch-all drop to drop any unmatched packets in hardware
  tc filter add dev psp0 ingress protocol all pref 100 flower
      psp_spi 0/0 action drop

The psp encap action is the analogue of tunnel_key set for PSP tunnel mode. It
supplies the encap metadata for the packet, including the Tx association. The
driver offloads it with the redirect to the PSP tunnel device as one
encapsulation. PSP is intended to be used with hardware offload, and the psp
encap action is offload only (skip_sw).

The PSP tunnel device itself drops all packets on transmit.

Rx forwarding is also offload only. The decap rules go on the PSP tunnel
device, and like the rules of any tunnel device, they reach drivers through its
indirect block and can't be skip_sw. The PSP tunnel device receives the
packets which a PSP device decrypted but no offloaded rule took, where packet
capture sees them, and drops them: it neither forwards them nor passes them to
the stack. It takes only tunnel mode packets (nexthdr IP or IPv6), so a PSP
device can serve tunnel mode and PSP sockets (transport mode, nexthdr TCP) at
the same time.

Since the kernel keeps no Rx state, it doesn't enforce key rotation for
socket-less Rx. Userspace must remove the decap rules of an SPI before a
second rotation lets the device allocate the same SPI again. The
documentation patch describes this, and the catch-all drop rule above.

Support for the PSP virtualization cookie (VC) field has not been implemented,
but it would be a natural extension. Decap rules which route on it, rather than
on the SPI, would need only one rule per VF instead of one per tunnel. This
would scale better, for some kinds of tunnel mode deployments.

A following series adds offload support for mlx5 in switchdev mode. It is
included in the tree below.

Series structure:

1, 2/ socket-less Tx associations, and the netlink commands for
      socket-less PSP.

3/ The PSP tunnel device: Rx, and a transmit which drops.

4/ The act_psp tc action, psp encap and psp decap, both offload only.

5/ Flower matches on the PSP Rx state, psp_spi, psp_ver and psp_dev.

6/ Offload PSP matches and actions only to drivers which opt in.

7-9/ Hardware offload of the PSP matches, the psp action, and its stats.

10, 11/ tc-testing tests, and drv-net tests of the socket-less netlink
        commands (netdevsim and hardware).

12/ Documentation for socket-less PSP and tunnel mode.

The tc-testing tests need

 "selftests: tc-testing: run dependsOn probes outside the test namespace"

 https://lore.kernel.org/netdev/20261215191146.970734-1-toddfreed@meta.com

Relation to the iproute2 series:

 "tc: add the psp action and flower psp matches", v3

 https://lore.kernel.org/netdev/20261217-tc-psp-v3-0-toddfreed@meta.com

adds tc support for the psp action and the flower psp matches, which the
tc selftests of this series need. It waits for this series' uAPI in
iproute2-next.

Trees:

 This series and the mlx5 offload, on net-next:
 https://github.com/toddfreed/psptc branch psptc

 The iproute2 series:
 https://github.com/toddfreed/iproute2-psptc branch tc-psp

Testing:

 - netdevsim: drivers/net psp.py passes (67 tests), and tc-testing
   psp.json (20 tests), with tc from the iproute2 series and the
   tc-testing dependsOn fix.
 - mlx5 (ConnectX-7, FW 28.47, arm64), two hosts, in switchdev mode,
   with the RFC series: drivers/net/hw/psp_tunnel.py passes with IPv6
   and IPv4 outer headers (18 pass, 2 skip: the GMAC versions, which the
   device doesn't support).
 - Each patch builds without warnings with gcc and clang, allmodconfig,
   W=1, and with the netdev CI's build checks.

v5:
 - Transport mode is dropped. Includes v4 patches 1, 2, 5 and 7 (Willem)
 - Tunnel mode,
   - New patch 3: the PSP tunnel device (ip link add DEV type psp), in
     the vxlan / geneve collect_md style. It receives the tunnel mode
     packets which a PSP device decrypted, while it is up, and drops what
     its tc rules don't redirect.
   - act_psp: encap is the PSP counterpart of tunnel_key set, with the
     outer addresses (dst_ip, src_ip, tos, ttl), and is offload only:
     it requires skip_sw. decap is offload only too: in software, it
     drops the packet.
 - PSP matches and actions are only offloaded to drivers which opt in
 - Selftests: the drv-net tests keep the socket-less netlink tests of v4
   (patch 11); the software encap tests are gone, with software encap.
   tc-testing: tunnel mode encap and the PSP tunnel device; the flower
   tests run without a NIC (they were skipped in the netdev CI).
 - psp.rst: tunnel mode, a recommended catch-all drop (psp_spi 0/0, for
   every PSP device) to drop in the device what no decap rule takes, and
   hardware offload.
 - The tc-testing dependsOn fix (v4 patch 11) was posted standalone.
 - Rebased on net-next, which now has the net fixes v4 depended on.

v4: https://lore.kernel.org/netdev/20261207224731.1740952-1-toddfreed@meta.com
 - New skb bit, skb->psp_md, which act_psp encap sets along with the
   METADATA_PSP dst. The transmit checks go by the bit: unlike the dst,
   which a later action can drop or replace (e.g. tunnel_key unset),
   nothing clears it. It also keeps the dst lookup, which is slightly
   more expensive, off the paths of other packets, e.g. those of kTLS
   and PSP sockets. The bit takes a hole next to skb->decrypted.
   (Björn, Sashiko)
 - New patch 7: mirred and bpf drop packets with skb->psp_md which they
   send from egress to ingress, with SKB_DROP_REASON_PSP_OUTPUT. psp.rst
   said this was unsupported, now it's enforced. (Sashiko)
 - act_psp keeps one METADATA_PSP dst per possible CPU: the refcount of
   a shared dst was a point of contention. psp_md_alloc() takes its own
   reference on the association. (Björn)
 - psp_dev_encapsulate(): pick the outer UDP source port in a helper,
   psp_flow_src_port(), and pass it to psp_write_headers(); remove the
   unused sport argument of psp_dev_encapsulate(). (Björn)
 - flower: psp_ver only accepts the PSP versions (0 to 3), matching the
   uAPI comment. (Sashiko)
 - tc.yaml: add the psp action's attributes. (Sashiko)
 - Selftests: test that packets sent to ingress after encap are dropped,
   with mirred, mirred after tunnel_key unset, and bpf_redirect() (from a
   new tc program in net/lib); the key rotation test also checks that
   Tx associations don't become stale. tc-testing: document the probe
   stage in AddingPlugins.txt and the TdcPlugin.py template. (Sashiko)
 - psp.rst: the drops above, and the privilege needed to rotate the key
   or allocate SPIs. (Sashiko)
 - Patch 2's message: refusing fragments and extension headers is not a
   behavior change for PSP sockets only with the net fixes. (Sashiko)
 - Rebased on net-next.

v3: https://lore.kernel.org/netdev/20261124221758.3230929-1-toddfreed@meta.com
 - psp_dev_encapsulate(): refuse a packet with a checksum to complete
   (CHECKSUM_PARTIAL) for a next header other than TCP or UDP. (Sashiko)
 - Document the sockless_assocs list in struct psp_dev. (Sashiko)
 - The METADATA_PSP checks on the transmit path are now behind a static key,
   enabled while any METADATA_PSP dst exists.
 - flower: psp_dev 0 is rejected, PSP device IDs start at 1. (Sashiko)
 - psp.rst: rx-assoc allocates SPIs from the same space as rx-spi-alloc,
   so stale decap rules have to go before the device rotates, or as soon
   as it does; list the drop of a packet whose socket gained an offload
   while queued; a packet redirected to ingress after encap is delivered
   locally with skb->decrypted set.
   psp_xmit_md() kernel-doc. Selftests: assoc_sockless_tc no longer
   relies on tc to reject decap with an association, use the rekey
   series' helpers, and tdc 3203 and 006b match the kernel's extack. The
   tc-testing dependsOn fix says which probes failed. (Sashiko)
 - CC the maintainers which patchwork flagged.
 - Wrap lines over 80 columns (psp_nl.c, cls_flower.c), fix the unused
   variable and argument warnings in psp.py. psp.py keeps socket.timeout,
   which ruff flags (UP041): it is TimeoutError only from Python 3.10, and the
   kernel's minimum is 3.9.
 - Rebased on net-next.

v2: https://lore.kernel.org/netdev/20261119013103.1092559-1-toddfreed@meta.com
 - Moved the mirred, bpf and time-wait validator fixes (v1 patches 6-8)
   to a net series, with Fixes tags. (Daniel)
 - Don't store Rx associations at all (Daniel)
 - Keep socket-less Tx associations on their own device list (Daniel)
 - Documentation: the userspace key rotation contract, and the use of tc
   action cookies, filter handles and a chain per key phase to track
   decap rules. (Daniel)
 - act_psp: add .get_fill_size. (Sashiko, Jamal)
 - psp.py: use ctl_file_write(), and _check_data_outq() to wait for
   retransmits. (Sashiko)
 - tc-testing dependsOn fix: add a Fixes tag, and document the probe
   stage. (Sashiko)
 - Outer UDP source port: only use sk_hash for TCP sockets. (Sashiko)
 - flower: don't offload a rule which uses the PSP matches, and reject it
   with skip_sw, until a driver supports them: some drivers would offload
   it without them. (Sashiko)
 - Moved the drop of a packet with both a socket offload and a
   METADATA_PSP dst to the METADATA_PSP patch, with the rest of
   sk_validate_xmit_skb().
 - Say that encap on ingress isn't supported, rather than hardware
   offload only, in act_psp.c, psp.rst and the commit messages.
   (Sashiko)
 - psp.rst: an encapped packet is dropped if it loses its association
   or the PSP device is unregistered, not when the association is
   deleted. (Sashiko)
 - tc-testing: the tests of rejected psp actions match the kernel's
   extack, the decap with an association and encap without an
   association tests are dropped (tc rejects those itself), and the
   flower decap tests also probe for the psp action. (Sashiko)
 - Rebased on net-next.

v1: https://lore.kernel.org/netdev/20261111005533.6436-1-toddfreed@meta.com

Todd Freed (12):
  psp: declare psp_assoc_set_tx() in psp.h
  psp: add support for socket-less psp associations
  psp: add a psp tunnel device
  net/sched: add act_psp for psp tunnel mode
  net/sched: flower: add psp_spi, psp_ver, and psp_dev matches
  net/sched: limit PSP offload to opted-in drivers
  net: flow_offload: add flow_rule_match_psp()
  net/sched: act_psp: add hardware offload
  net/sched: act_psp: report hardware stats
  selftests: tc-testing: add tests for the psp action
  selftests: drv-net: psp: test socket-less associations
  Documentation: networking: psp: document psp tunnel mode

 Documentation/netlink/specs/psp.yaml          |  91 +++
 Documentation/netlink/specs/tc.yaml           |  83 +++
 Documentation/networking/psp.rst              | 217 ++++++-
 MAINTAINERS                                   |   3 +
 include/linux/skbuff.h                        |   4 +
 include/net/flow_dissector.h                  |  18 +
 include/net/flow_offload.h                    |  39 ++
 include/net/pkt_cls.h                         |   5 +-
 include/net/psp/functions.h                   |   7 +
 include/net/psp/types.h                       |   4 +
 include/net/sch_generic.h                     |   1 +
 include/net/tc_act/tc_psp.h                   |  24 +
 include/net/tc_wrapper.h                      |   8 +-
 include/uapi/linux/pkt_cls.h                  |   6 +
 include/uapi/linux/psp.h                      |   6 +
 include/uapi/linux/tc_act/tc_psp.h            |  34 ++
 net/core/flow_dissector.c                     |  27 +
 net/core/flow_offload.c                       |  28 +
 net/psp/Kconfig                               |  15 +
 net/psp/Makefile                              |   3 +-
 net/psp/psp-nl-gen.c                          |  60 ++
 net/psp/psp-nl-gen.h                          |   8 +
 net/psp/psp.h                                 |   7 +
 net/psp/psp_assoc.c                           | 124 ++++
 net/psp/psp_main.c                            |   4 +
 net/psp/psp_nl.c                              | 244 ++++++++
 net/psp/psp_sock.c                            |  16 +-
 net/psp/psp_tunnel.c                          | 361 ++++++++++++
 net/sched/Kconfig                             |  14 +
 net/sched/Makefile                            |   1 +
 net/sched/act_psp.c                           | 478 ++++++++++++++++
 net/sched/cls_api.c                           |  56 +-
 net/sched/cls_bpf.c                           |   7 +-
 net/sched/cls_flower.c                        |  82 ++-
 net/sched/cls_matchall.c                      |   6 +-
 net/sched/cls_u32.c                           |   4 +-
 tools/net/ynl/Makefile.deps                   |   1 +
 tools/testing/selftests/drivers/net/psp.py    | 112 ++++
 tools/testing/selftests/tc-testing/config     |   3 +
 .../tc-testing/tc-tests/actions/psp.json      | 530 ++++++++++++++++++
 tools/testing/selftests/tc-testing/tdc.sh     |   2 +
 41 files changed, 2705 insertions(+), 38 deletions(-)
 create mode 100644 include/net/tc_act/tc_psp.h
 create mode 100644 include/uapi/linux/tc_act/tc_psp.h
 create mode 100644 net/psp/psp_assoc.c
 create mode 100644 net/psp/psp_tunnel.c
 create mode 100644 net/sched/act_psp.c
 create mode 100644 tools/testing/selftests/tc-testing/tc-tests/actions/psp.json


base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
-- 
2.53.1-Meta

