Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551308;
	b=c020TvhJmlIsxL7XErShGudeEFmJPPTEwt/f50aIpdGgptJ3mdNnlwDrSQSfT5l12xQw
	 FMTHRHNtd4Q1k0Tdj5djrjkx8Vlguim2PlPV00W7UArFd+EYmrILOejdFcGjf+a5TsLfA
	 Z8FaIhZmy8ZVBXY3xjPK0mbYoJ7zw8CK3FEIgwnGRQgFFoZGx76zF56L1YR51excIKkMR
	 /DcjHsGyjiArQbduTu57QR0AYEENaU/cPKhpCkhbljECUrk0nHCZRFigL3fHk/KWbCf1h
	 4b4fl5zfypgbPnG/lETlWS2WZ+zPLD0g8CAHaDRQn4b86U6u766+LSCaxEgmrZOt8YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=hTHZT+TpcrTG9QLfkY94+SaNGauv2+RzDJZnwD2yh3c=;
	b=IkgV+qVo91tZzj0fnH/cXHu7ZU+PqRp8YETuWx7LTZexTxjXhq5FJZiEY7JfdJifn3/2
	 9b7rwXC2ToZLtgjfxHnegN/5SvtxKvJr6nxvyo3c4EPPAP4iulkUuPUJZrevZZIMgVegY
	 Hr3zpRmhEDjh3TtIgcQYIEjE846YmCSKuH3NWdHve67/E7tCPT3H/6boLlVkrcJ6B2hYR
	 d7bD3exCAqqHsjTkrkyXOu8v2AsgRxoJKEPQ9hqM9kWaozYV7KkxT8KgEI8VfXYLNPY0q
	 S3qrgUiX3xagm9511UR2yxuOeg7ODDMemzSzC2KZ8M4YdqP+sOx3/99PmiykmdYvZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kaI7CDuK;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B489C60A262C;
	Thu, 17 Dec 2026 23:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B489C60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kaI7CDuK
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHMMYgg920718;
	Thu, 17 Dec 2026 15:48:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=hTHZT+TpcrTG9QLfkY94+SaNGauv2+RzDJZnw
	D2yh3c=; b=kaI7CDuKon7FUKTCn+jnMEbg+nqmgBf4YvTwAfI/K85NhbQ0LLnmq
	WXMXSIqD0Y4KjNPG/t0N3v9srlHoqFZUkn2JzXuioX26JkIPnQMAUsGw7jK0XfDP
	rQp+Yxu192qKUhhMVkXpnL/mBPOn6p45ULj9AeopHN/QXHiqLZJuZssyywTtzxbL
	rUrWX2wX/feUt1/pQGbavu/vOFTU6wnN42VhVnc7+/mkATDikeMf0C5Aeq2izsfj
	ID7X6wT3qQ7vv+/EBUIIL7eTXKJqdtuz3aYLqlALHzamDOQ8nrGbIDu+G9epBJ/P
	IKzlxS8Gj2ek2JbkugQJf1sHafzRm11Hw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm5e4qjc2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 17 Dec 2026 15:48:01 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::1e0f) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Thu, 17 Dec
 2026 23:48:00 +0000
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
Subject: [PATCH net-next v5 12/12] Documentation: networking: psp: document psp tunnel mode
Date: Thu, 17 Dec 2026 15:47:18 -0800
Message-ID: <20261217234735.3362754-12-toddfreed@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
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
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfXwL1ITcqfURIB
 3smx1B3E3kTz6UyP07y1fmiQhWJ/5wR1XvLACVC5mXuDklVEYBqOkNZlM2svZ+S6v6Ued84gUAE
 YpLRdEX+ZfUEYZ4kQbLAPOqBcfoucf0=
X-Proofpoint-GUID: j8-ZyWzyDVtTzH17UBbuQ9FDO2ufmxDd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NCBTYWx0ZWRfX4ZRvwdQMf8OR
 kJoTG2uCwUHiRTdDjXlYJD7dG9vMcdegUIbyq4xMW1CVNEKLBnqFR5MeWaHrcHmJ+zM1gjwuKQ4
 M44nR0muhd2V6wjbf1Nj7MMgsz6QyyJQkKeCTo3w1wvTPDr4xg5bv5UDo1GsR68bUWRBxcSMi2w
 iZmSBjK8OcF/r1GyTGgxgnPNmOV1S5QoFtfx6/nUGdwkK4USG0S/osSritSH4pPyLdWPpjh21Vl
 pLc/1YGmjbt0FPpxfTevLyW4CBKhSGWkguScF3AWeMxTvZd6hc2ElDw8oGg3rsdxwG45jFjYxOh
 i39stu4XNq9cI6P8OWFksgdDmJmvbBZnRek9wktheTHMtgmgUKNJCrT3Gtqixj8V9aFWZkDFaxG
 W1euGzxrIUL1qduabR8zyD5qFjK45h+Qx0lvYRt/uCcVxyEI7BTFWf7W3RCxXI41hGNM1uGTWEq
 ZPpnpJn7Q63/uoO0cbA==
X-Proofpoint-ORIG-GUID: j8-ZyWzyDVtTzH17UBbuQ9FDO2ufmxDd
X-Authority-Analysis: v=2.4 cv=T7AZ3PKQ c=1 sm=1 tr=0 ts=6b2474b1 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=U_y8lYiYyhHBU5rMqhb2:22 a=VabnemYjAAAA:8 a=nW_hhTPyd2T20tdeoUoA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01

Describe PSP associations, and how they differ for the socket and the
tunnel mode use cases.

Document the netlink commands for socket-less PSP, and what userspace
must do on key rotation, since the kernel keeps no state for socket-less
Rx SPIs.

Document tunnel mode: the PSP tunnel device, the psp tc action with
encap offload only, the flower matches, the catch-all drop rule, and
encap overhead.

Document hardware offload for PSP.

Add a Statistics section: the existing PSP device stats, the counters of
the tunnel device and of the psp action, and the PSP packet drop
reasons.

Signed-off-by: Todd Freed <toddfreed@meta.com>
---
 Documentation/networking/psp.rst | 217 +++++++++++++++++++++++++++++--
 1 file changed, 203 insertions(+), 14 deletions(-)

diff --git a/Documentation/networking/psp.rst b/Documentation/networking/psp.rst
index ceb1e232317f..5f0689345675 100644
--- a/Documentation/networking/psp.rst
+++ b/Documentation/networking/psp.rst
@@ -69,20 +69,40 @@ The PSP netlink family defines operations to retrieve information
 about the PSP devices available on the system, configure them and
 access PSP related statistics.
 
-Securing a connection
----------------------
-
-PSP encryption is currently only supported for TCP connections.
-Rx and Tx keys are allocated separately. First the ``rx-assoc``
-Netlink command needs to be issued, specifying a target TCP socket.
-Kernel will allocate a new PSP Rx key from the NIC and associate it
-with given socket. At this stage socket will accept both PSP-secured
-and plain text TCP packets.
+PSP Associations
+----------------
 
-Tx keys are installed using the ``tx-assoc`` Netlink command.
-Once the Tx keys are installed, all data read from the socket will
-be PSP-secured. In other words act of installing Tx keys has a secondary
-effect on the Rx direction.
+PSP encryption and decryption happen in the context of an association.
+An association holds the PSP device, PSP version, and either Rx state
+for decrypting and authenticating packets (the SPI and Rx key), a Tx key
+for encrypting packets, or both.
+
+Associations are used in two ways. First, a TCP socket can be bound to
+an association, and all packets flowing over that socket inherit its
+association. Second, socket-less Tx associations, together with Rx SPIs
+allocated without a socket, are used for PSP tunnel mode, with tc and a
+PSP tunnel device (see `Tunnel mode`_). This allows PSP for forwarded
+traffic, e.g. of VMs. The kernel keeps no state for socket-less Rx.
+
+An association is of one type or the other; that is, sockets may not
+use socket-less associations, and tc actions do not address associations
+which are attached to a socket. Device statistics count both.
+
+Securing a socket connection
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+PSP encryption can be enabled for TCP sockets. Other kinds of sockets
+are not supported. For a TCP socket, Rx and Tx keys are allocated
+separately. First the ``rx-assoc`` Netlink command needs to be issued,
+specifying a target TCP socket. Kernel will allocate a new PSP Rx key
+from the NIC, create an association with it, and bind it to the given
+socket. At this stage socket will accept both PSP-secured and plain text
+TCP packets.
+
+The Tx key is installed into the socket's association with the
+``tx-assoc`` Netlink command. Once it is installed, all data read from
+the socket will be PSP-secured. In other words act of installing Tx keys
+has a secondary effect on the Rx direction.
 
 There is an intermediate period after ``tx-assoc`` successfully
 returns and before the TCP socket encounters it's first PSP
@@ -141,7 +161,7 @@ torn down. ``connect()`` on a socket that has PSP assoc state will
 return ``-EINVAL``.
 
 Rekeying
---------
+~~~~~~~~
 
 A connection which has completed the exchange described above and is
 in the "PSP Full" state can be rekeyed in place without being torn
@@ -162,6 +182,145 @@ or the PSP version of the association. It is rejected with ``-EBUSY``
 if the socket has not completed its initial exchange in both
 directions.
 
+Socket-less associations
+~~~~~~~~~~~~~~~~~~~~~~~~
+
+Socket-less PSP is managed with these netlink commands:
+
+- ``rx-spi-alloc`` allocates an Rx SPI and key, like ``rx-assoc`` but
+  without a socket, and creates no association. It also returns
+  ``key-rotations``, the number of key rotations of the PSP device so
+  far. The key should be passed to the peer out of band, and installed
+  with ``assoc-add``.
+- ``assoc-add`` adds a Tx association with the peer's SPI and key, and
+  returns its ID.
+- ``assoc-del`` deletes a Tx association. tc actions and packets which
+  still reference it keep it alive.
+- ``assoc-get`` reports Tx associations, never their keys.
+
+Tx associations are removed when their PSP device is unregistered.
+
+Tunnel mode
+~~~~~~~~~~~
+
+Tunnel mode encrypts a whole IP packet, IPv4 or IPv6, and adds an outer
+IP header, UDP to port 1000 and the PSP header. It takes a PSP tunnel
+device, which works like a vxlan or geneve device in external
+(collect_md) mode: each packet carries its own tunnel parameters. There is
+at most one per network namespace::
+
+  ip link add psp0 type psp
+
+The ``psp`` tc action gives packets their tunnel parameters, and removes
+the PSP Rx state of decrypted packets:
+
+- ``psp encap assoc ID dst_ip ADDR [src_ip ADDR] [tos TOS] [ttl TTL]`` gives
+  the packet a Tx association and the outer addresses, followed by a redirect
+  to the PSP tunnel device (``mirred egress redirect``). A driver offloads the
+  two as one encapsulation, with the route and neighbour of the outer
+  destination, which must lead to the association's PSP device, and the device
+  adds the outer headers and encrypts the packet. encap is offload only: it
+  requires ``skip_sw``, and the PSP tunnel device drops the packets it is
+  given to transmit. The action looks up the association when the rule is
+  added, and holds it.
+
+- ``psp decap`` removes the PSP Rx state (the ``SKB_EXT_PSP`` extension and
+  ``skb->decrypted``) of a decrypted packet, so that the rule can redirect it,
+  e.g. to a VF's representor. decap is offload only too: in software, it drops
+  the packet. Note that it can't require ``skip_sw`` though, for legacy
+  reasons. Check ``in_hw`` to see that a rule is offloaded, and add it with
+  ``verbose`` to see why a driver didn't offload it. It takes no association.
+  Its filter should match ``psp_spi``, ``psp_ver`` and ``psp_dev``.
+
+On Rx, the PSP device decrypts the packet and removes its UDP and PSP
+headers. The PSP tunnel device then takes the packets which a PSP device
+decrypted, removes their outer IP header, and receives the inner packets,
+with the outer addresses as tunnel metadata (flower ``enc_src_ip``,
+``enc_dst_ip``) and their PSP Rx state. The decap rules go on its
+ingress. For example, for the traffic of a VF, with its representor
+``eth1``::
+
+  tc filter add dev eth1 ingress protocol ipv6 flower skip_sw \
+      action psp encap assoc 7 src_ip 2001:db8::1 dst_ip 2001:db8::2 \
+      action mirred egress redirect dev psp0
+  tc filter add dev psp0 ingress protocol ipv6 pref 10 flower \
+      psp_spi 0x80000001 psp_ver 0 psp_dev 1 \
+      action psp decap \
+      action vlan push_eth dst_mac 02:00:00:00:00:01 src_mac 02:00:00:00:00:fe \
+      action mirred egress redirect dev eth1
+
+The PSP tunnel device has no L2 header: a rule which redirects its
+packets to an Ethernet device writes one (``vlan push_eth``).
+
+The flower classifier matches what a packet was decrypted with:
+``psp_spi SPI[/MASK]``, ``psp_ver VERSION`` and ``psp_dev DEV_ID``, the
+ID of the PSP device which decrypted it. These never match a clear text
+packet, so ``psp_spi 0/0`` matches any packet decrypted with PSP.
+Together they tie a decap rule to one Rx SPI. Drivers can offload them.
+
+A decrypted packet which no offloaded rule takes is received by the PSP
+tunnel device in software, with its PSP Rx state, where packet capture
+and its tc rules see it, and dropped: by its tc rules (``psp decap``
+drops in software), or else by the PSP tunnel device, which counts it in
+``rx_dropped``. The PSP tunnel device passes nothing to the stack.
+
+To drop these packets in the device instead, without receiving them on
+the CPU, a tunnel mode PSP deployment should install a catch-all ingress
+rule behind the decap rules. ``psp_spi 0/0`` matches the packets of
+every PSP device, including those registered later::
+
+  tc filter add dev psp0 ingress protocol all pref 100 \
+      flower psp_spi 0/0 action drop
+
+To inspect such packets, add the catch-all with ``skip_hw`` instead, or remove
+it. These packets then reach the PSP tunnel device in software, where packet
+capture (e.g. ``tcpdump -i psp0``) sees them before they are dropped, at the
+cost of receiving them on the CPU::
+
+  tc filter add dev psp0 ingress protocol all pref 100 \
+      flower skip_hw psp_spi 0/0 action drop
+
+Where these packets go, and what counts them:
+
+===================  ===========================  =======  ======================
+Catch-all            Packets                      Capture  Counted in
+===================  ===========================  =======  ======================
+offloaded            dropped in the device        no       its hardware counter
+``skip_hw``          dropped by it, in software   yes      its software counter,
+                                                           ``rx_packets``
+none                 dropped by the PSP tunnel    yes      ``rx_packets``,
+                     device, after its tc rules            ``rx_dropped``
+===================  ===========================  =======  ======================
+
+``rx_packets`` and ``rx_dropped`` are the PSP tunnel device's. A packet
+which its tc rules drop isn't counted in its ``rx_dropped``.
+
+Unlike for sockets, the kernel does not enforce key rotation for
+socket-less Rx: a decap rule for an SPI also takes the packets of a later
+allocation of the same SPI. Userspace which installs decap rules is
+responsible for removing them in time.
+
+An SPI allocated when ``key-rotations`` was N stops decrypting with
+rotation N + 2. Comparing it with the ``key-rotations`` of a later
+``rx-spi-alloc``, or of ``get-stats``, detects missed notifications.
+
+tc can help with this bookkeeping. A tc action cookie (``cookie``, up to
+16 bytes) is opaque to the kernel and dumped with the action, so it can
+record the owner of a decap rule, its SPI and its ``key-rotations``.
+Filters added with a known priority and handle can be deleted without a
+dump. Giving the decap rules of each key phase their own priorities, one
+per protocol, lets one command per priority remove them on rotation
+(``tc filter del dev psp0 ingress pref N``).
+
+The outer header adds 60 bytes to each packet with an IPv4 outer header,
+80 with IPv6: the outer IP header, the UDP and PSP headers, and the ICV.
+The senders' MTU, e.g. a VF's, must leave room for it. Path MTU
+discovery doesn't work through the tunnel: a device adds the outer header
+after the sender's stack, and an ICMP error for the outer packet goes to
+its host, not to the sender. Size the senders' MTU for the smallest MTU
+on the path between the PSP devices, or have their TCP probe for the
+path MTU (``tcp_mtu_probing``, see Documentation/networking/ip-sysctl.rst).
+
 Rotation notifications
 ----------------------
 
@@ -171,6 +330,30 @@ The PSP netlink family will generate a notification whenever keys
 are rotated. Applications are expected to rekey their connections,
 as described above, before device keys are rotated again.
 
+Statistics
+----------
+
+The ``get-stats`` netlink command reports the PSP device statistics:
+kernel statistics (key rotations, stale events), and the device statistics
+defined by the PSP specification. The device statistics count what the
+device decrypts and encrypts, including tc tunnel mode offload. The PSP
+tunnel device counts what it receives, and what it drops in
+``tx_dropped`` (all it is given to transmit) and ``rx_dropped``. The tc
+action counts the packets it processes (``tc -s``), including hardware
+counters for offloaded rules.
+
+The PSP transmit and receive paths drop packets with these reasons (drop
+tracing, e.g. the ``skb:kfree_skb`` tracepoint), among others:
+
+- ``SKB_DROP_REASON_PSP_OUTPUT``: the PSP output checks failed, e.g. a
+  packet of a PSP socket which the device can't encrypt. In tunnel mode,
+  the PSP tunnel device drops what it is given to transmit with it.
+- ``SKB_DROP_REASON_PSP_INPUT``: the PSP input checks failed, e.g. a
+  packet which doesn't meet its socket's PSP policy. In tunnel mode, the
+  PSP tunnel device received a packet which its tc rules didn't drop or
+  redirect, or couldn't receive one (e.g. no memory, or an outer CE mark
+  on a not-ECT inner packet).
+
 Kernel implementation
 =====================
 
@@ -202,6 +385,12 @@ Drivers must use ``psp_skb_get_assoc_rcu()`` to check if PSP Tx offload
 was requested for given skb. On Rx drivers should allocate and populate
 the ``SKB_EXT_PSP`` skb extension, and set the skb->decrypted bit to 1.
 
+Drivers which offload tc tunnel mode should count the packets they
+encrypt and decrypt for it in the device Tx and Rx statistics. The
+statistics must be cumulative: they must not restart when the driver
+frees its encryption or decryption state, for example when the last
+encap or decap rule is removed.
+
 Deferred Tx key deletion
 ~~~~~~~~~~~~~~~~~~~~~~~~
 
-- 
2.53.1-Meta

