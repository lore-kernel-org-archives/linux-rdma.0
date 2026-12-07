Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683676;
	b=E+KfS+Pr6NAmFP1SqlgSROETs7WO/91DDZDFMtjoWhqZOC0ocviVj8nPlLv0+OU57QQd
	 pv+mKa8GinpHAlzkqoWjHaGEL1I6CCuWNssMVblLtqyPUM9DvYDfhz5AEzGmPMzOjjBup
	 5RsTqaAeiQeg3NHEB91OJHV8G6AmkxWTnGGuaIFScMpL+JtFNpjQTVQpEkPwyAAmTDsaN
	 6O20dSRGX7NzafzTGg45hWvHwskt5nt9bmt0NCxwrNxL3TkHsQ6HVHoxovS/EXdNqD6wJ
	 tyaw03LkYGLG94VKmv/mbox3xiUEzi5QHPAZw6BIfHGqeXjUBxNTgQ4IEFvmfBdNarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=UYzH92oXYwfzm6dEdobSzOSK5MskS5rAli/JqQFiAgw=;
	b=mLUYlBlwTKKlvse8FioAtcZo8zFia8Y96iy5XMWupC3b7btXuKIbEU9teFfG10Qw9mk6
	 cIpLQVQ485DmdaoSE5SjIacrTQT4natnzl2UrqR6WA4vvmPABwYY9M0buHbmAmVqs/E5r
	 gv7nJh8Z9HQNwhDtCLsE3gutlMQprUEBkSx91nopMuAcp54p18zK7uYm47swSo6fXSB2S
	 icJToDn9wk2JM0FALfkrdUDOhSN6Up509IRHA5yHfHYwSgOdC4djq3tZgtgw2KydAogHa
	 /vXI53XBR21KYwnci9Y2/AGUx15dAFOJiJva823iY2VSG4/1PusDzXkY4D1z9PjwZPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=adytcDGM;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E26606A333;
	Mon,  7 Dec 2026 22:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E26606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=adytcDGM
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVnoG2971485;
	Mon, 7 Dec 2026 14:47:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=UYzH92oXY
	wfzm6dEdobSzOSK5MskS5rAli/JqQFiAgw=; b=adytcDGM1TXWzZ/PvhoQV+cQs
	w1c+Gsk9T6rBQBZXVjZPENIL7ZmMqGZMLk35Gy/VX0TtEVljAJi2eP5V5EpDvnQk
	uUkRdFYQB/E8iH0X2BMOYavVHzDX/Qn7oOl0ax+zmKt9XaqSaIA+vWuA3OcGYiEO
	nKPUOTYqtk9niCvupr2DPbhiVSoCo7b20BriOI7voRj5SRZroK1Ohl+hVf5cZrEU
	cWh6ORINi+X/cJ+hBM6alGu0/M+l1SFlOXYK3F+tefoB9H4mJQ69pZlYzLPttoNG
	2/evRipL3dbbS5LbP3ws1UCLx0V1J+2VE7vTgBqXiqhOcLDZUUp8AoN0m22ZQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jceysnqs2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 07 Dec 2026 14:47:51 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::8e35) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Mon, 7 Dec
 2026 22:47:50 +0000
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
        Kuniyuki Iwashima <kuniyu@google.com>, <bpf@vger.kernel.org>,
        =?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?=
	<ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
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
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann
	<daniel@iogearbox.net>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman
	<eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai
 Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis
	<emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        John
 Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Alexandre Cassen <acassen@corp.free.fr>
Subject: [PATCH net-next v4 00/13] psp: introduce socket-less associations
Date: Mon, 7 Dec 2026 14:47:13 -0800
Message-ID: <20261207224731.1740952-1-toddfreed@meta.com>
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
X-Authority-Analysis: v=2.4 cv=CM2/zhrD c=1 sm=1 tr=0 ts=6b173797 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=NEAV23lmAAAA:8 a=hC3pH8gW1kpHrGnHmioA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfX7TNDHoWwZWkb
 HPaEEp0ho69FQDfSUqnuz2z6yQCm2uvRAevyGVzEWmnnAgsrJZoG5WxEgsFWBBYa/Xj5YGOWSVB
 ykoYsjuqxaOYMH9RNqT3du4Y6qoeeus=
X-Proofpoint-GUID: SY4gIAGIw2nlh1FxiOvmlGafNBy6cS30
X-Proofpoint-ORIG-GUID: SY4gIAGIw2nlh1FxiOvmlGafNBy6cS30
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MCBTYWx0ZWRfXz5gsny3x5WvM
 soBiIuM7WqGYwAqxOfTsAaI8cyIURbQoN3mi5XiOOcNcrfTQJ8ECwHeWWnIevVdNvEJlFl+yXhD
 8vhk3QA117k2q70SbyNXi5fTUdAWkOIsSw9OzgnkxCd+bYX44df2JrBseWXt6u52ldvZ4CkrNi4
 ZEP+kzTi58RxGKnZkAWmfJq4RR7t4bQIlWKhSb32WVUfgACkD4K4/d04Ivr+YLl8YHWJlLHT6l8
 zvj8XpU0ErMKsjZyjwSJaqQj0jkHvp8gWxXspmkrYEsWUvaB2U3a3S2omGHhNpybIdnjnGLUkjd
 LyeS1BuKd+kJEMJxX72NoJ5Qfy76vz1+1mr5UnZ2cJKXDTnu4sRf3TOCw35cjmuxgI17FlBx7GR
 n0mqMSIQWigsVxybgihdoRIDKnJS6eqKPnLKf4Ln++XDRfZL+puF93jQ1diqM4If/3zgoxbYvbN
 +G0awdgpw+rXLxKt/Sg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

PSP associations today are bound to a TCP socket when created. Traffic
on that socket is encapsulated in transport mode PSP, and encrypted.

This series adds PSP which isn't bound to a socket, which allows PSP
encapsulation and encryption to be applied to forwarded traffic. You can
use this to transparently apply PSP to flows, with help from userspace
to manage the tc rules and orchestrate key exchange.

Socket-less PSP is managed over the PSP netlink family. Tx associations
hold the peer's key in the device, and are addressable by ID, for the tc
psp encap action. Rx does not have any kernel state.

Since the kernel keeps no Rx state, it doesn't enforce key rotation for
socket-less Rx. Userspace must remove the decap rules of an SPI before a
second rotation lets the device allocate the same SPI again. The
documentation patch describes this, with ways to use tc to keep track of
the rules.

Series structure:

1, 2/ Prepare PSP to work with non-TCP packets.

3, 4/ Add the netlink commands for socket-less PSP.

5/ Adds a METADATA_PSP dst which carries a socket-less PSP association
on an skb for Tx, a new skb bit, skb->psp_md, which marks the packets
given one, and the transmit checks for them.

6/ Adds the act_psp tc action, psp encap and psp decap. Encap is egress
only.

7/ Drops packets which mirred or bpf send from egress to ingress after
encap, which isn't a supported use.

8/ Adds flower matches on PSP header fields, for Rx matching.

9, 10/ Add drv-net tests (netdevsim and hardware).

11/ Makes tc-testing run dependsOn probes outside the test namespace,
where they currently always fail.

12/ Adds tc-testing tests.

13/ Documentation for socket-less PSP.

A following series adds hardware offload of the psp actions and flower
matches, PSP tunnel mode (which is offload only and therefore not
included here), encap on ingress (also offload only), and the mlx5
implementation for switchdev mode. It's available in the tree below.

Relation to the PSP fixes in net:

 "psp, tls: don't send offloaded contents in cleartext"

 https://lore.kernel.org/netdev/20261124010601.3995693-1-toddfreed@meta.com

net-next doesn't have them yet. Patch 2's message, and the notes of
patches 5 and 6, refer to "net: don't fragment decrypted skbs" and
"psp: don't encapsulate ipv6 packets with extension headers" from that
series.

When net is merged into net-next:

 - net/psp/psp_main.c conflicts around psp_dev_encap_ok(), which both
   add: net's only allows TCP, this series' (patch 2) takes any L4
   protocol. Keep this series' version of the function, and its comments
   above it and above psp_dev_encapsulate().
 - tools/testing/selftests/drivers/net/psp.py and
   tools/testing/selftests/drivers/net/config conflict: keep both sides
   (imports, constants, the list of test cases; the CONFIG options).

Relation to the netfilter fix in nf:

 "netfilter: reject: don't quote decrypted payload in icmp errors"

 https://lore.kernel.org/netfilter-devel/20261123231835.2356740-1-toddfreed@meta.com

Packets which a PSP device decrypted don't have to end in a local PSP
socket. They can already be forwarded or bridged today, but with
socket-less PSP that is the intended use, e.g. a router that decaps and
forwards. The netfilter reject expression in netdev and bridge chains
builds its own ICMP errors, outside icmp_send() and icmpv6_send(), which
the net series' ICMP patches cover. The nf patch applies the same rule
there. It doesn't depend on this series, and the two don't conflict.

Relation to the iproute2 series:

 "tc: add the psp action and flower psp matches"

 https://lore.kernel.org/netdev/20261112192426.397604-1-toddfreed@meta.com

adds tc support for the psp action and the flower psp matches, which the
tc selftests of this series need. It waits for this series' uAPI in
iproute2-next, and needs no change for v4: the tc uAPI is the same.

Trees:

The full tree, with the net fixes, the nf fix, this series and the mlx5
offload series, and the conflicts above resolved, is at:

 https://github.com/toddfreed/psptc branch psptc

The iproute2 series, plus tc support for the tunnel mode of the offload
series, is at:

 https://github.com/toddfreed/iproute2-psptc branch tc-psp

Testing:

 - netdevsim: drivers/net psp.py passes (75 tests), and tc-testing
   psp.json (16 tests), with tc from the iproute2-next series.
 - mlx5 (ConnectX-7, FW 28.48), two hosts: drivers/net psp.py passes:
   58 pass, 14 skip (GMAC versions not supported by the device),
   3 xfail (netdevsim only).
 - Each patch builds without warnings with gcc and clang, allmodconfig,
   W=1.

v4:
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

Todd Freed (13):
  psp: get netns from net_device instead of sock
  psp: take the psp nexthdr from the packet on encap
  psp: declare psp_assoc_set_tx() in psp.h
  psp: add support for socket-less psp associations
  net: add METADATA_PSP dst to carry a psp association on an skb
  net/sched: add act_psp for psp transport mode
  net: drop PSP packets redirected from egress to ingress
  net/sched: flower: add psp_spi, psp_ver, and psp_dev matches
  selftests: drv-net: psp: test socket-less associations and the tc psp
    action
  selftests: drv-net: psp: test that software encap on ingress drops
  selftests: tc-testing: run dependsOn probes outside the test namespace
  selftests: tc-testing: add tests for the psp action
  Documentation: networking: psp: document socket-less associations

 Documentation/netlink/specs/psp.yaml          |  91 +++
 Documentation/netlink/specs/tc.yaml           |  53 ++
 Documentation/networking/psp.rst              | 185 ++++-
 MAINTAINERS                                   |   3 +
 .../mellanox/mlx5/core/en_accel/psp_rxtx.c    |   4 +-
 .../net/ethernet/mellanox/mlx5/core/en_main.c |  33 +
 drivers/net/netdevsim/psp.c                   |   4 +-
 include/linux/skbuff.h                        |  10 +
 include/net/dst_metadata.h                    |  12 +
 include/net/flow_dissector.h                  |  18 +
 include/net/psp/functions.h                   | 130 ++-
 include/net/psp/types.h                       |   4 +
 include/net/tc_act/tc_psp.h                   |  23 +
 include/uapi/linux/pkt_cls.h                  |   6 +
 include/uapi/linux/psp.h                      |   6 +
 include/uapi/linux/tc_act/tc_psp.h            |  28 +
 net/core/dev.c                                |  56 +-
 net/core/dst.c                                |   5 +
 net/core/filter.c                             |  11 +
 net/core/flow_dissector.c                     |  27 +
 net/psp/Makefile                              |   2 +-
 net/psp/psp-nl-gen.c                          |  60 ++
 net/psp/psp-nl-gen.h                          |   8 +
 net/psp/psp.h                                 |   7 +
 net/psp/psp_assoc.c                           | 122 +++
 net/psp/psp_main.c                            | 166 +++-
 net/psp/psp_nl.c                              | 244 ++++++
 net/psp/psp_sock.c                            |  16 +-
 net/sched/Kconfig                             |  13 +
 net/sched/Makefile                            |   1 +
 net/sched/act_mirred.c                        |  11 +
 net/sched/act_psp.c                           | 471 +++++++++++
 net/sched/cls_flower.c                        |  77 ++
 tools/net/ynl/Makefile.deps                   |   1 +
 tools/testing/selftests/drivers/net/config    |   6 +
 tools/testing/selftests/drivers/net/psp.py    | 737 +++++++++++++++++-
 .../net/lib/tc_redirect_ingress.bpf.c         |  13 +
 tools/testing/selftests/tc-testing/README     |   1 +
 .../testing/selftests/tc-testing/TdcPlugin.py |   2 +
 tools/testing/selftests/tc-testing/config     |   2 +
 .../creating-plugins/AddingPlugins.txt        |   1 +
 .../creating-testcases/AddingTestCases.txt    |   4 +-
 .../tc-testing/tc-tests/actions/psp.json      | 427 ++++++++++
 tools/testing/selftests/tc-testing/tdc.py     |   2 +-
 tools/testing/selftests/tc-testing/tdc.sh     |   1 +
 45 files changed, 3020 insertions(+), 84 deletions(-)
 create mode 100644 include/net/tc_act/tc_psp.h
 create mode 100644 include/uapi/linux/tc_act/tc_psp.h
 create mode 100644 net/psp/psp_assoc.c
 create mode 100644 net/sched/act_psp.c
 create mode 100644 tools/testing/selftests/net/lib/tc_redirect_ingress.bpf.c
 create mode 100644 tools/testing/selftests/tc-testing/tc-tests/actions/psp.json


base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
-- 
2.53.1-Meta

