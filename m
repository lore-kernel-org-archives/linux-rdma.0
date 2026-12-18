Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589374;
	b=EnKC77Zplvb9eP1XkWzk08bg8hM+OSECrXC8JSBLx3qBMsT/RwaEzm96FDwD50OA+fJ6
	 p/z4k9rtgQ9Q8Jl7BhfN/6XeyQaWJDFk5w29CY6+IcQ4Ab9CQipbF5OEu0Vglg2QTkjvK
	 EyWSKCTKJn3FfP1DJPJHRb7OtbX1AZ85lUIQZ124XEr5EgOnR8eFyV74IxII/d0gIoP8J
	 Od/DduLq4Ygo9F+qbbKO/4MvbgupeGm47jaJ1B0YVoAHm4Ihw3EkwCKy6ModXgCe5OQE6
	 hB9tQ35+iMKqVPpsn2jSTIZQZMRZaOdiH9Aw33cUfOuSMhPN9Fg/nG6EovspN5GqczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E3w6DBmNB/EyyXMPGRLIs94Q5g74xZGSKqCen21sSM0=;
	b=BkZhmC9DYn16JrJ36J3Bn2DFu9ZnIj9byrxDdoSk1MBvOuyX2FmZ2Z8pUvtARhC9V5QQ
	 ptWCjvWoXqobMBWeii9mof9FJXlnUmxrtu+bLxJVHuIOQV8b3V68RYsf50LyHzI5M9qfV
	 FgT1r1arRHluoSfcSGVodeM+gmZ2fiNlYu+R9rn4u1nvE6kqYY9v/KJT34TB7FpGAQfnt
	 i9abUsT3ApLenvhiytQY7+P3R7YzvARnTUiGm+wWsv0VdjkXjppW+sCw602bc1BUzUWuF
	 gyeVM5dSrKpVV0Q/sZa9G1yyKle100vOWOWpSpSfsJKfE1BJiOInOJ1pgHllz/2iNgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sJyAFtoB;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28871606A6A8
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 10:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28871606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sJyAFtoB
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2018721a12.2
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589370; x=1798194170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3w6DBmNB/EyyXMPGRLIs94Q5g74xZGSKqCen21sSM0=;
        b=sJyAFtoBHrxy4viP3pQV725YjrHP73yZFP/VxyejGKvMS3rh5Y6fnO3bGReLFqAz2I
         IHKvhcWQWNDR7gF78F7g8eBiiKyBsSIvRDjoblNNKIh0nCQPHV4GJlCCNOvvZc9OPuHT
         wsMkgQth8u4jwPCM3vGXw2dMfaFNpIBYKSusbuYIB0GxlMF2Hww8mSTs7pZpdWolb55J
         PSSt+ORCKZk89BZ4mK+N7DBxE7mcnZ5LKDJSP6zEGEfP9BzyPmWPvAld4cVhqXDYnOcD
         6i78elKdcZb/APqH/sQVy0XXiPrNPk5/9hgosfLodk2PdUFEWDz1HWlheU7NldJa1QIH
         kqLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589370; x=1798194170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3w6DBmNB/EyyXMPGRLIs94Q5g74xZGSKqCen21sSM0=;
        b=ftSfDcsqJvp/tJrPXhT6OrhCSQukWIuicTXn9A2jWAeDtbxFtkOSaQG4U+JopO+O10
         O7GyXegBjZUBsLBIJKHfEIIMeVhI1ZRfL0qa2g2oYTZQQV4ZxHGcCJ2be5p6QrEPPn76
         /aII0qtgfbrc0sFNVQVanNTLIWlhQEndghHY5wp2PS3AarMzRodzzz1I84p8hcyfZ5EH
         BoksmXrGNvGUqPDBhOj0w4Gtybo9xdM9E5CBjlAiRX0PzDVR8GrBbxkjLBOuatSvOC9C
         WxibQi12h/NRddqUdNq/FAT+FPK3/ZAQSdpBJ+2gUN2DhZAZbw7whI3/7aErMMFBMyGu
         fjHQ==
X-Forwarded-Encrypted: i=1; AL+hErGkBAZTgIsIg1ydrTZJyasGLVtbYvtGxPojT1zJXixzxv+dhwblBnC1NUooXp/lY2nx9AgVQk0VD73G@vger.kernel.org
X-Gm-Message-State: AB4q+uGvLrhqYa1hRAt72lzD4SQcysKt4PA7YtslG8fvWQ2t41CfEXHs
	RJ+ltaWV0OMwkHcFXv/qPQUo6fY8e5/jUkfbzou3e2FodMCcqOdcRo0zX4UzvUtGZw==
X-Gm-Gg: AZFdTZf9S3dRGeqV1dVtjJVLapr4jRUUAXxdWPzWsCjnucLGT3zQmsauQsD7yui+zq9
	aAlzfYVtvhtZXZeq9EpRIPrhLRRMz7SLIsaCjWTkhuNhtb+1IHkiPTJj4M2osmTbbazvLBnurlU
	voUTtsgJM0DWMpVrkmTPnFc4GzT6dQZFLUorGaQvnMKwfonLyKwBhO9xMDuTdDxX+/z9YiNvZ8V
	m2eMp0Bm28enIcAolnGPgiFIVcUjl/tq1bq8PToVWC2F6cVVUGQKNZ92V3iMPepGpT6/UcmPRcB
	yLClRnznkUaf/jGGDtxhD53ZpMjpmOrwENgK1ipnNQOF9mGQcLHJCy+zrv5amkSpQgRjOn+w6+P
	0895NBkJIq1H/tnUx2ulgIWG3e7cerZV+UouxIgswnsVQPY4IpI/kIr29nFdrBLC5NfsMGqmBkD
	fgMnmAXZN0JcuuleKq06BeZpMYBtcw4h6oYh6asAo41YYA72Ya4wh9DsUC0klzY8PNnZBNo/Kyi
	5uw4ME2KDkF2fgOQ5mlHDrWGEP3diM8NXJ07Nl0mpERm/r0873rqvcVXHGAPVVM1o1aJWxJbSrC
	AlIEc86pSPocmGppxhJFLE5EjGRPHDyM1pMCIaO9XDbLTfSTp2HIEbfTAMVUHXRI0yncoXObF5p
	80/c+yLrV6zQ2QbBTYuGa5Ksfga2Qe5eC8WqCq8p1KHSSG7/qghj7drcp10TdWo1gMOz6ugLTzM
	/tB9uMAErwGmlff/QBMcnaZ5EMIZ/8yEwqdQhx+I5SdREu6MDhtsZHjOTs5z5aRK/0H6+JAzBps
	6dfY4ODT1tGjP5kN4psf2sQCud3XqaAHjIPKhCQHfTo0baLXItG4pm+DudC8AdeT5gXSBvjy/7U
	a4ehfar815vTrZCSEwmCsQJSRIPvuklHhXs=
X-Received: by 2002:a05:6402:5c9:b0:6c5:dff7:4f1c with SMTP id 4fb4d7f45d1cf-6cb34d8fcd1mr2865971a12.15.1797589370157;
        Fri, 18 Dec 2026 02:22:50 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	nhudson@akamai.com,
	mboone@akamai.com,
	ameryhung@gmail.com,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v8 3/3] selftests: net: check TCP IP IDs across tunnels after GRO and GSO
Date: Fri, 18 Dec 2026 11:22:41 +0100
Message-ID: <20261218102241.3268842-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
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

Send TCP segments with fixed or incrementing IPv4 IDs from a packet
socket, let GRO on a veth merge them, forward the merged packets into
IPIP, GRE and VXLAN tunnels over IPv4 and IPv6 and into ESP tunnel and
transport mode SAs offloaded to netdevsim, with segmentation done in
software, and check that the IDs of the IPv4 header in front of TCP come
out as they went in and the IDs of a new outer IPv4 header are unique,
or for ESP tunnel mode increment within each packet. Also forward a
VXLAN stream with one header's IDs fixed after decapsulation into IPIP,
into the ESP SAs and into an ESP BEET mode SA, and after fraglist GRO,
which records no fixed IDs, a VXLAN stream with incrementing IDs into
the ESP SAs, forward IPv6 TCP in IPv4 (6in4) with fixed and incrementing
outer IDs, which must come out as they went in, and send the merged
packets through a tunnel that the far end decapsulates without
segmenting them before it forwards them. The receiver compares the inner
ID of each segment, and the outer ID of 6in4, with the one the sender
wrote for that segment.

The receiver reads a packet ring with room for five times the segments
of a test, so that it loses none while it is not scheduled, and a test
fails if the socket dropped a frame. A test where GRO merged nothing is
skipped.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v8:
- Retry poll() on EINTR and fail on any other error instead of ending
  the capture (Sashiko).
- Set RESULT before the EXIT trap, so that an early exit removes no
  inherited file (Sashiko).
- Add ESP BEET mode cases after VXLAN decapsulation, with fixed inner
  IDs and with fixed VXLAN outer IDs.
v7:
- Build the headers in local structs and copy them into the frame, and
  copy every header the receiver reads out of the ring; behind the
  Ethernet header and behind VXLAN they are not 4-byte aligned (Sashiko).
- Wait for the receiver to exit before writing the timeout message over
  its output (Sashiko).
- Skip the ESP cases when the netdevsim ports cannot be linked, as for
  the other setup steps (Sashiko).
- Handle "none" in capture() with a receiver option that counts any
  inner IPv4 header as wrong, and list it in the comment (Sashiko).
v6:
- Compare each inner ID with the one the sender wrote for that segment,
  not only its range (Sashiko).
- Add ESP tunnel and transport mode cases after VXLAN decapsulation with
  fixed IDs in the VXLAN header and incrementing inner IDs; no case
  caught a decapsulation that keeps the outer flag (Sashiko).
- Name the variant and the reason of every skip (Sashiko).
- Open the packet socket without a protocol and bind with ETH_P_ALL only
  in the receiver, after its ring is set up (Sashiko).
v5:
- Check the 6in4 outer IDs against the values the sender wrote, not only
  their number (Sashiko).
- Add ESP tunnel and transport mode cases after VXLAN decapsulation with
  fraglist GRO, and an ESP transport mode case after VXLAN
  decapsulation.
v4:
- Read the frames from a PACKET_RX_RING with room for every frame of a
  case, and fail a case on a socket drop; the socket buffer overflowed
  on NIPA (Paolo).
- Add 6in4 cases with fixed and incrementing outer IDs, and an ESP
  tunnel mode case after VXLAN decapsulation.
v3:
- Add an ESP transport mode case.
- Skip a run without GRO merging before the outer IDs are checked; check
  that ESP tunnel mode outer IDs increment within each packet (Sashiko).
- Delete only the netdevsim devices the test created, also from the EXIT
  trap, before the namespaces (Sashiko).
- Make the receiver's -c optional (Sashiko).
- Use slowwait and check_gen_prog from lib.sh; create the netdevsim
  devices inside their namespace with the new_device write checked
  (Sashiko).
- Report a receiver that is not bound within 10 s as such.
- Fix shellcheck SC2016, wrap lines at 80 columns (NIPA).
v2: https://lore.kernel.org/netdev/c4f9c977725ee51341ca84dedf2dddb9fcb4e8ea.1794139176.git.julius@bairaktaris.de/
v3: https://lore.kernel.org/netdev/2f75527eb49d7d4ffec32a61fd7dd080673dc57f.1795284858.git.julius@bairaktaris.de/
v4: https://lore.kernel.org/netdev/76a1e3c7dfde1c191c0c2aafb3e8bdee28dd0fa4.1795869698.git.julius@bairaktaris.de/
v6: https://lore.kernel.org/netdev/20261206165742.2696132-4-julius@bairaktaris.de/
v7: https://lore.kernel.org/netdev/20261212162501.3576906-4-julius@bairaktaris.de/
 tools/testing/selftests/net/.gitignore     |   1 +
 tools/testing/selftests/net/Makefile       |   2 +
 tools/testing/selftests/net/tcp_fixedid.c  | 579 +++++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh | 536 +++++++++++++++++++
 4 files changed, 1118 insertions(+)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index dfba4e1332101..7a6993d2044b8 100644
--- a/tools/testing/selftests/net/.gitignore
+++ b/tools/testing/selftests/net/.gitignore
@@ -48,6 +48,7 @@ so_rcv_listener
 stress_reuseport_listen
 tap
 tcp_fastopen_backup_key
+tcp_fixedid
 tcp_inq
 tcp_mmap
 tcp_port_share
diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec88f8cd7..3c32ab1a7987d 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -112,6 +112,7 @@ TEST_PROGS := \
 	stress_reuseport_listen.sh \
 	tcp_ecmp_failover.sh \
 	tcp_fastopen_backup_key.sh \
+	tcp_fixedid.sh \
 	test_bridge_backup_port.sh \
 	test_bridge_neigh_suppress.sh \
 	test_ingress_egress_chaining.sh \
@@ -176,6 +177,7 @@ TEST_GEN_FILES := \
 	socket \
 	stress_reuseport_listen \
 	tcp_fastopen_backup_key \
+	tcp_fixedid \
 	tcp_inq \
 	tcp_mmap \
 	tfo \
diff --git a/tools/testing/selftests/net/tcp_fixedid.c b/tools/testing/selftests/net/tcp_fixedid.c
new file mode 100644
index 0000000000000..8ba0708338f05
--- /dev/null
+++ b/tools/testing/selftests/net/tcp_fixedid.c
@@ -0,0 +1,579 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Send TCP segments with fixed or incrementing IPv4 IDs, optionally in
+ * VXLAN, or IPv6 TCP segments in IPv4 (6in4), and report the IP IDs of TCP
+ * segments received on a device, also inside IPIP, 6in4, GRE, VXLAN or ESP.
+ *
+ * tx: tcp_fixedid -T -i dev -M dmac -s saddr -d daddr [-f] [-n segs]
+ *                 [-b bursts] [-l len] [-V osaddr,odaddr -m inner_dmac [-F]]
+ *     tcp_fixedid -T -i dev -M dmac -P osaddr,odaddr [-F] [-n segs]
+ *                 [-b bursts] [-l len]
+ * rx: tcp_fixedid -R -i dev [-f | -N] [-F | -O] [-c segs] [-w ms] [-l len]
+ *
+ * The receiver prints "ready" once it is bound, then the number of
+ * segments, of segments with an outer IPv4 header, of distinct outer and
+ * inner IDs, of inner IDs the sender did not write (other than the fixed
+ * ID with -f, other than the segment's own incrementing ID with -c and
+ * without -f, the segment found from its TCP sequence number, and every
+ * inner IPv4 header with -N, for segments sent without one), of outer
+ * IDs that are the previous segment's plus one, of frames the socket
+ * dropped, and of outer IDs the sender did not write (other than the fixed
+ * ID with -F, other than the segment's own incrementing ID with -O).
+ * It reads from a PACKET_RX_RING with room for every frame of a run, so
+ * that nothing is dropped while it is not scheduled.
+ * The outer header is the outermost one, the inner header the IPv4 header
+ * in front of TCP; IPv6 TCP segments in 6in4 have only an outer header.
+ */
+
+#include <arpa/inet.h>
+#include <errno.h>
+#include <error.h>
+#include <linux/if_packet.h>
+#include <net/ethernet.h>
+#include <net/if.h>
+#include <netinet/ip.h>
+#include <netinet/ip6.h>
+#include <netinet/tcp.h>
+#include <netinet/udp.h>
+#include <netinet/in.h>
+#include <poll.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/socket.h>
+#include <time.h>
+#include <unistd.h>
+
+#define TEST_PORT	9000
+#define VXLAN_PORT	4789
+#define FIXED_ID	0x1234
+#define INCR_ID		0x1000
+#define OUTER_ID	0x2000
+/* ICV length of rfc4106(gcm(aes)) with a 128 bit tag */
+#define ESP_ICV_LEN	16
+/* receive ring: five times the 400 segments of a test, 1514 byte frames */
+#define RX_FRAMES	2048
+#define RX_FRAME_SIZE	2048
+
+static const char *ifname;
+static bool fixed_id, fixed_outer, incr_outer, no_inner;
+static int segs = 40, bursts = 10, len = 1000, wait_ms = 2000, stop;
+static struct in_addr saddr, daddr, osaddr, odaddr;
+static bool vxlan, sixinfour;
+/* inner addresses of the 6in4 segments */
+static const struct in6_addr saddr6 = { { { 0xfd, 0x09, [15] = 1 } } };
+static const struct in6_addr daddr6 = { { { 0xfd, 0x09, [15] = 2 } } };
+static unsigned char dmac[ETH_ALEN], inner_dmac[ETH_ALEN];
+static unsigned char *ring;
+
+static void parse_mac(const char *s, unsigned char *mac)
+{
+	if (sscanf(s, "%hhx:%hhx:%hhx:%hhx:%hhx:%hhx", &mac[0], &mac[1],
+		   &mac[2], &mac[3], &mac[4], &mac[5]) != 6)
+		error(1, 0, "bad mac %s", s);
+}
+
+static void parse_addr(const char *s, struct in_addr *a)
+{
+	if (inet_pton(AF_INET, s, a) != 1)
+		error(1, 0, "bad address %s", s);
+}
+
+static uint32_t csum_add(uint32_t sum, const void *data, size_t n)
+{
+	const uint8_t *p = data;
+
+	while (n > 1) {
+		sum += (p[0] << 8) | p[1];
+		p += 2;
+		n -= 2;
+	}
+	if (n)
+		sum += p[0] << 8;
+	return sum;
+}
+
+static uint16_t csum_fold(uint32_t sum)
+{
+	while (sum >> 16)
+		sum = (sum & 0xffff) + (sum >> 16);
+	return htons(~sum & 0xffff);
+}
+
+/*
+ * The headers are built in local structs and copied into the frame: behind
+ * the 14 byte Ethernet header, and behind VXLAN, they are not 4-byte
+ * aligned.
+ */
+static void build_ip(unsigned char *p, int proto, int payload, uint16_t id,
+		     struct in_addr s, struct in_addr d)
+{
+	struct iphdr iph = {};
+
+	iph.version = 4;
+	iph.ihl = 5;
+	iph.tot_len = htons(sizeof(iph) + payload);
+	iph.id = htons(id);
+	iph.frag_off = htons(IP_DF);
+	iph.ttl = 64;
+	iph.protocol = proto;
+	iph.saddr = s.s_addr;
+	iph.daddr = d.s_addr;
+	iph.check = csum_fold(csum_add(0, &iph, sizeof(iph)));
+	memcpy(p, &iph, sizeof(iph));
+}
+
+static void build_eth(unsigned char *p, const unsigned char *mac)
+{
+	struct ethhdr *eth = (struct ethhdr *)p;
+
+	memcpy(eth->h_dest, mac, ETH_ALEN);
+	memset(eth->h_source, 0, ETH_ALEN);
+	eth->h_source[0] = 0x02;
+	eth->h_source[5] = 0x01;
+	eth->h_proto = htons(ETH_P_IP);
+}
+
+/*
+ * TCP header and payload of segment @i at @p, with the checksum over them
+ * and the pseudo header sum @sum
+ */
+static void build_th(unsigned char *p, int i, uint32_t sum)
+{
+	struct tcphdr th = {};
+
+	th.source = htons(TEST_PORT + 1);
+	th.dest = htons(TEST_PORT);
+	th.seq = htonl(1 + i * len);
+	th.ack_seq = htonl(1);
+	th.doff = 5;
+	th.ack = 1;
+	th.window = htons(65535);
+	memset(p + sizeof(th), 'a' + i % 26, len);
+	sum = csum_add(sum, &th, sizeof(th));
+	th.check = csum_fold(csum_add(sum, p + sizeof(th), len));
+	memcpy(p, &th, sizeof(th));
+}
+
+/* IPv4 and TCP header plus payload for segment @i at @p */
+static int build_tcp(unsigned char *p, int i, uint16_t id)
+{
+	struct {
+		uint32_t s, d;
+		uint8_t zero, proto;
+		uint16_t len;
+	} ph;	/* 12 bytes, no padding */
+
+	build_ip(p, IPPROTO_TCP, sizeof(struct tcphdr) + len, id, saddr,
+		 daddr);
+
+	ph.s = saddr.s_addr;
+	ph.d = daddr.s_addr;
+	ph.zero = 0;
+	ph.proto = IPPROTO_TCP;
+	ph.len = htons(sizeof(struct tcphdr) + len);
+	build_th(p + sizeof(struct iphdr), i, csum_add(0, &ph, sizeof(ph)));
+
+	return sizeof(struct iphdr) + sizeof(struct tcphdr) + len;
+}
+
+/* IPv6 and TCP header plus payload for segment @i at @p */
+static int build_tcp6(unsigned char *p, int i)
+{
+	struct ip6_hdr ip6h = {};
+	struct {
+		struct in6_addr s, d;
+		uint32_t len;
+		uint8_t zero[3], nxt;
+	} ph;	/* 40 bytes, no padding */
+
+	ip6h.ip6_flow = htonl(6 << 28);
+	ip6h.ip6_plen = htons(sizeof(struct tcphdr) + len);
+	ip6h.ip6_nxt = IPPROTO_TCP;
+	ip6h.ip6_hlim = 64;
+	ip6h.ip6_src = saddr6;
+	ip6h.ip6_dst = daddr6;
+	memcpy(p, &ip6h, sizeof(ip6h));
+
+	memset(&ph, 0, sizeof(ph));
+	ph.s = saddr6;
+	ph.d = daddr6;
+	ph.len = htonl(sizeof(struct tcphdr) + len);
+	ph.nxt = IPPROTO_TCP;
+	build_th(p + sizeof(ip6h), i, csum_add(0, &ph, sizeof(ph)));
+
+	return sizeof(ip6h) + sizeof(struct tcphdr) + len;
+}
+
+static int do_tx(int fd, struct sockaddr_ll *sll)
+{
+	unsigned char buf[ETH_FRAME_LEN + 128];
+	unsigned char *l3 = buf + sizeof(struct ethhdr);
+	int b, s, i = 0, n;
+
+	for (b = 0; b < bursts; b++) {
+		for (s = 0; s < segs; s++, i++) {
+			uint16_t id = fixed_id ? FIXED_ID : INCR_ID + i;
+			uint16_t oid = fixed_outer ? FIXED_ID : OUTER_ID + i;
+
+			build_eth(buf, dmac);
+			if (vxlan) {
+				uint32_t vx[2] = { htonl(0x08000000),
+						   htonl(42 << 8) };
+				unsigned char *l4 = l3 + sizeof(struct iphdr);
+				unsigned char *ieth = l4 +
+						      sizeof(struct udphdr) +
+						      sizeof(vx);
+				struct udphdr uh = {};
+
+				build_eth(ieth, inner_dmac);
+				n = sizeof(struct ethhdr) +
+				    build_tcp(ieth + sizeof(struct ethhdr), i,
+					      id);
+				uh.source = htons(VXLAN_PORT + 1);
+				uh.dest = htons(VXLAN_PORT);
+				uh.len = htons(sizeof(uh) + sizeof(vx) + n);
+				memcpy(l4, &uh, sizeof(uh));
+				memcpy(l4 + sizeof(uh), vx, sizeof(vx));
+				n += sizeof(uh) + sizeof(vx);
+				build_ip(l3, IPPROTO_UDP, n, oid, osaddr,
+					 odaddr);
+				n += sizeof(struct iphdr);
+			} else if (sixinfour) {
+				n = build_tcp6(l3 + sizeof(struct iphdr), i);
+				build_ip(l3, IPPROTO_IPV6, n, oid, osaddr,
+					 odaddr);
+				n += sizeof(struct iphdr);
+			} else {
+				n = build_tcp(l3, i, id);
+			}
+			n += sizeof(struct ethhdr);
+
+			if (sendto(fd, buf, n, 0, (struct sockaddr *)sll,
+				   sizeof(*sll)) != n)
+				error(1, errno, "sendto");
+		}
+		usleep(50000);
+	}
+	return 0;
+}
+
+/*
+ * Find a TCP segment to TEST_PORT and copy its TCP header to @th, the IPv4
+ * header in front of it to @inner4 and the outermost IPv4 header, if that
+ * is another one, to @outer4; a version of 0 marks a header not found. The
+ * headers are copied out of the frame because they are not 4-byte aligned
+ * behind VXLAN.
+ */
+static bool find_tcp(const unsigned char *p, int n, struct tcphdr *th,
+		     struct iphdr *inner4, struct iphdr *outer4)
+{
+	const unsigned char *end = p + n;
+	struct iphdr iph;
+	uint16_t etype;
+	int depth;
+
+	memset(inner4, 0, sizeof(*inner4));
+	memset(outer4, 0, sizeof(*outer4));
+	if (n < ETH_HLEN)
+		return false;
+	memcpy(&etype, p + offsetof(struct ethhdr, h_proto), sizeof(etype));
+	p += ETH_HLEN;
+
+	for (depth = 0; depth < 2; depth++) {
+		const unsigned char *l4;
+		int proto;
+
+		memset(&iph, 0, sizeof(iph));
+		if (etype == htons(ETH_P_IP)) {
+			if (p + sizeof(iph) > end)
+				return false;
+			memcpy(&iph, p, sizeof(iph));
+			proto = iph.protocol;
+			l4 = p + iph.ihl * 4;
+		} else if (etype == htons(ETH_P_IPV6)) {
+			struct ip6_hdr ip6h;
+
+			if (p + sizeof(ip6h) > end)
+				return false;
+			memcpy(&ip6h, p, sizeof(ip6h));
+			proto = ip6h.ip6_nxt;
+			l4 = p + sizeof(ip6h);
+		} else {
+			return false;
+		}
+
+		if (proto == IPPROTO_ESP) {
+			/* SPI, sequence number and the 8 byte IV; netdevsim
+			 * does not encrypt, so the next header field in front
+			 * of the ICV can be read
+			 */
+			if (l4 + 16 > end - ESP_ICV_LEN - 1)
+				return false;
+			proto = end[-ESP_ICV_LEN - 1];
+			l4 += 16;
+		}
+		if (proto == IPPROTO_TCP) {
+			if (l4 + sizeof(*th) > end)
+				return false;
+			memcpy(th, l4, sizeof(*th));
+			if (th->dest != htons(TEST_PORT))
+				return false;
+			*inner4 = iph;
+			return true;
+		}
+		if (!depth)
+			*outer4 = iph;
+
+		/* step over the tunnel header to the next IPv4 header */
+		etype = htons(ETH_P_IP);
+		if (proto == IPPROTO_IPIP) {
+			p = l4;
+		} else if (proto == IPPROTO_IPV6) {
+			etype = htons(ETH_P_IPV6);
+			p = l4;
+		} else if (proto == IPPROTO_GRE) {
+			uint16_t flags;
+
+			if (l4 + 4 > end)
+				return false;
+			flags = (l4[0] << 8) | l4[1];
+			if (((l4[2] << 8) | l4[3]) != ETH_P_IP)
+				return false;
+			p = l4 + 4 + 4 * (!!(flags & 0x8000) +
+					  !!(flags & 0x2000) +
+					  !!(flags & 0x1000));
+		} else if (proto == IPPROTO_UDP) {
+			struct udphdr uh;
+
+			if (l4 + sizeof(uh) + 8 + ETH_HLEN > end)
+				return false;
+			memcpy(&uh, l4, sizeof(uh));
+			if (uh.dest != htons(VXLAN_PORT))
+				return false;
+			p = l4 + sizeof(uh) + 8 + ETH_HLEN;
+		} else {
+			return false;
+		}
+	}
+	return false;
+}
+
+static void count_id(uint8_t *map, unsigned int *distinct, uint16_t id)
+{
+	if (!(map[id / 8] & (1 << (id % 8)))) {
+		map[id / 8] |= 1 << (id % 8);
+		(*distinct)++;
+	}
+}
+
+/* map a TPACKET_V2 receive ring of RX_FRAMES frames, incoming frames only */
+static void rx_setup(int fd)
+{
+	int block = getpagesize(), v = TPACKET_V2, one = 1;
+	struct tpacket_req req = {};
+
+	if (block < RX_FRAME_SIZE)
+		block = RX_FRAME_SIZE;
+	req.tp_block_size = block;
+	req.tp_frame_size = RX_FRAME_SIZE;
+	req.tp_block_nr = RX_FRAMES / (block / RX_FRAME_SIZE);
+	req.tp_frame_nr = RX_FRAMES;
+	if (setsockopt(fd, SOL_PACKET, PACKET_VERSION, &v, sizeof(v)) ||
+	    setsockopt(fd, SOL_PACKET, PACKET_RX_RING, &req, sizeof(req)) ||
+	    setsockopt(fd, SOL_PACKET, PACKET_IGNORE_OUTGOING, &one,
+		       sizeof(one)))
+		error(1, errno, "rx ring");
+	ring = mmap(NULL, (size_t)block * req.tp_block_nr,
+		    PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
+	if (ring == MAP_FAILED)
+		error(1, errno, "mmap");
+}
+
+static int do_rx(int fd)
+{
+	static uint8_t outer_map[8192], inner_map[8192];
+	unsigned int frames = 0, outer4 = 0, outer_ids = 0, inner_ids = 0;
+	unsigned int inner_bad = 0, outer_bad = 0, outer_incr = 0, slot = 0;
+	uint16_t last_outer = 0;
+	struct pollfd pfd = { .fd = fd, .events = POLLIN };
+	struct tpacket_stats st = {};
+	socklen_t sl = sizeof(st);
+
+	if (stop > RX_FRAMES / 2)
+		error(1, 0, "-c %d: more than %d", stop, RX_FRAMES / 2);
+	printf("ready\n");
+	fflush(stdout);
+
+	for (;;) {
+		struct tpacket2_hdr *h = (struct tpacket2_hdr *)
+			(ring + (size_t)slot * RX_FRAME_SIZE);
+		struct iphdr iph, oiph;
+		struct tcphdr th;
+		uint16_t id, seg;
+
+		if (!(__atomic_load_n(&h->tp_status, __ATOMIC_ACQUIRE) &
+		      TP_STATUS_USER)) {
+			/* wait longer for the first segment than later */
+			int n = poll(&pfd, 1, frames ? wait_ms : 10 * wait_ms);
+
+			if (n < 0 && errno == EINTR)
+				continue;
+			if (n < 0)
+				error(1, errno, "poll");
+			if (!n)
+				break;
+			/* the device went away (ENETDOWN) */
+			if (pfd.revents & (POLLERR | POLLHUP | POLLNVAL))
+				error(1, 0, "poll: socket error");
+			continue;
+		}
+		if (h->tp_snaplen != h->tp_len)
+			error(1, 0, "frame of %u bytes truncated", h->tp_len);
+		if (!find_tcp((unsigned char *)h + h->tp_mac, h->tp_snaplen,
+			      &th, &iph, &oiph))
+			goto release;
+		frames++;
+		/* the sender's index of this segment */
+		seg = (ntohl(th.seq) - 1) / len;
+		if (iph.version) {
+			id = ntohs(iph.id);
+			count_id(inner_map, &inner_ids, id);
+			if (no_inner || (fixed_id ? id != FIXED_ID :
+			    stop && id != (uint16_t)(INCR_ID + seg)))
+				inner_bad++;
+		}
+		if (oiph.version) {
+			id = ntohs(oiph.id);
+			if (outer4 && id == (uint16_t)(last_outer + 1))
+				outer_incr++;
+			last_outer = id;
+			outer4++;
+			count_id(outer_map, &outer_ids, id);
+			if (fixed_outer ? id != FIXED_ID :
+			    incr_outer && id != (uint16_t)(OUTER_ID + seg))
+				outer_bad++;
+		}
+release:
+		/* the slot is the kernel's again once it is read */
+		__atomic_store_n(&h->tp_status, TP_STATUS_KERNEL,
+				 __ATOMIC_RELEASE);
+		slot = (slot + 1) % RX_FRAMES;
+		if (stop && frames == (unsigned int)stop)
+			break;
+	}
+
+	if (getsockopt(fd, SOL_PACKET, PACKET_STATISTICS, &st, &sl))
+		error(1, errno, "PACKET_STATISTICS");
+	printf("frames %u outer4 %u outer_ids %u inner_ids %u inner_bad %u ",
+	       frames, outer4, outer_ids, inner_ids, inner_bad);
+	printf("outer_incr %u drops %u outer_bad %u\n", outer_incr, st.tp_drops,
+	       outer_bad);
+	return 0;
+}
+
+int main(int argc, char **argv)
+{
+	struct sockaddr_ll sll = {};
+	bool tx = false, rx = false;
+	char *comma;
+	int c, fd;
+
+	while ((c = getopt(argc, argv,
+			   "TRi:M:s:d:fNn:b:l:V:P:m:FOw:c:")) != -1) {
+		switch (c) {
+		case 'T':
+			tx = true;
+			break;
+		case 'R':
+			rx = true;
+			break;
+		case 'i':
+			ifname = optarg;
+			break;
+		case 'M':
+			parse_mac(optarg, dmac);
+			break;
+		case 's':
+			parse_addr(optarg, &saddr);
+			break;
+		case 'd':
+			parse_addr(optarg, &daddr);
+			break;
+		case 'f':
+			fixed_id = true;
+			break;
+		case 'N':
+			no_inner = true;
+			break;
+		case 'n':
+			segs = atoi(optarg);
+			break;
+		case 'b':
+			bursts = atoi(optarg);
+			break;
+		case 'l':
+			len = atoi(optarg);
+			break;
+		case 'V':
+		case 'P':
+			comma = strchr(optarg, ',');
+			if (!comma)
+				error(1, 0, "-%c needs outer saddr,daddr", c);
+			*comma = '\0';
+			parse_addr(optarg, &osaddr);
+			parse_addr(comma + 1, &odaddr);
+			if (c == 'V')
+				vxlan = true;
+			else
+				sixinfour = true;
+			break;
+		case 'm':
+			parse_mac(optarg, inner_dmac);
+			break;
+		case 'F':
+			fixed_outer = true;
+			break;
+		case 'O':
+			incr_outer = true;
+			break;
+		case 'w':
+			wait_ms = atoi(optarg);
+			break;
+		case 'c':
+			stop = atoi(optarg);
+			break;
+		default:
+			error(1, 0, "bad option");
+		}
+	}
+	if (tx == rx || !ifname || len < 1 || len > 1400 || segs < 1 ||
+	    bursts < 1 || (vxlan && sixinfour) ||
+	    (fixed_outer && incr_outer) || (fixed_id && no_inner))
+		error(1, 0, "usage: see the comment at the top of %s",
+		      __FILE__);
+
+	/* no protocol until the ring is set up, and none to send */
+	fd = socket(AF_PACKET, SOCK_RAW, 0);
+	if (fd < 0)
+		error(1, errno, "socket");
+	sll.sll_family = AF_PACKET;
+	sll.sll_protocol = rx ? htons(ETH_P_ALL) : 0;
+	sll.sll_ifindex = if_nametoindex(ifname);
+	if (!sll.sll_ifindex)
+		error(1, errno, "%s", ifname);
+	if (rx)
+		rx_setup(fd);
+	if (bind(fd, (struct sockaddr *)&sll, sizeof(sll)))
+		error(1, errno, "bind");
+	sll.sll_halen = ETH_ALEN;
+	memcpy(sll.sll_addr, dmac, ETH_ALEN);
+
+	c = tx ? do_tx(fd, &sll) : do_rx(fd);
+	close(fd);
+	return c;
+}
diff --git a/tools/testing/selftests/net/tcp_fixedid.sh b/tools/testing/selftests/net/tcp_fixedid.sh
new file mode 100755
index 0000000000000..efa43c719523a
--- /dev/null
+++ b/tools/testing/selftests/net/tcp_fixedid.sh
@@ -0,0 +1,536 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check the IPv4 IDs of a TCP stream that GRO merged and software
+# segmentation split again across a tunnel. A sender in NSRC writes
+# segments with fixed or incrementing IDs onto a veth with GRO on in
+# NRTR, which forwards the merged packets:
+#
+#  encap:       into an IPIP, GRE or VXLAN tunnel over IPv4 or IPv6,
+#               segmented on the underlay towards NMID
+#  decap:       out of VXLAN, received from NSRC with one header fixed and
+#               the other incrementing, into an IPIP tunnel towards NMID
+#  encap+decap: into a tunnel that NMID ends without segmenting, and on
+#               to NDST, segmented there
+#  6in4:        IPv6 TCP in IPv4 with fixed or incrementing outer IDs,
+#               forwarded without decapsulation towards NMID
+#  esp:         into an ESP SA in tunnel or transport mode offloaded to
+#               netdevsim, which segments the packet in software and does
+#               not encrypt it, also after decapsulation out of VXLAN, with
+#               plain and with fraglist GRO, and with the IDs of the VXLAN
+#               header fixed; in BEET mode after decapsulation out of VXLAN
+#
+# The inner IDs must come out as they went in, the outer IDs of 6in4 as
+# well, and the IDs of a new outer IPv4 header must be unique, or for ESP
+# tunnel mode, whose outer IDs start at 0 for each packet with DF set,
+# increment within each packet. ESP transport mode keeps the sender's IPv4
+# header and its ID, and BEET mode gives its new header the sender's ID.
+# A run in which GRO merged nothing is skipped.
+
+source lib.sh
+
+NSRC=""
+NRTR=""
+NMID=""
+NDST=""
+
+SEGS=40
+BURSTS=10
+TOTAL=$((SEGS * BURSTS))
+INNER_SRC=10.1.0.1
+INNER_DST=10.9.0.2
+VX_MAC=02:00:00:00:00:42
+TUN_MAC=02:00:00:00:00:99
+MID_MAC=02:00:00:00:00:98
+TX=tcp_fixedid
+NSIM_ID=$((RANDOM % 1024 + 1024))
+NSIM_BUS=/sys/bus/netdevsim
+NSIM_IDS=()
+
+NOSEG="tso gso tx-gre-segmentation tx-gre-csum-segmentation
+       tx-ipxip4-segmentation tx-ipxip6-segmentation
+       tx-udp_tnl-segmentation tx-udp_tnl-csum-segmentation"
+
+# nsim_add <id> <ns>: create netdevsim device <id> with one port in <ns>,
+# record <id> for nsim_del and put the port's name in NSIM_DEV
+nsim_add() {
+	NSIM_DEV=""
+	echo "$1 1" | ip netns exec "$2" tee "$NSIM_BUS/new_device" \
+		>/dev/null 2>&1 || return 1
+	NSIM_IDS+=("$1")
+	NSIM_DEV=$(ip netns exec "$2" ls "$NSIM_BUS/devices/netdevsim$1/net")
+	[ -n "$NSIM_DEV" ]
+}
+
+# nsim_del: delete the netdevsim devices that nsim_add created
+nsim_del() {
+	local id
+
+	for id in "${NSIM_IDS[@]}"; do
+		echo "$id" > "$NSIM_BUS/del_device"
+	done
+	NSIM_IDS=()
+}
+
+# nsim_link <ns> <dev> <peer ns> <peer dev>: link two netdevsim ports
+nsim_link() {
+	local ifa ifb fda fdb ret=0
+
+	ifa=$(ip netns exec "$1" cat "/sys/class/net/$2/ifindex") || return 1
+	ifb=$(ip netns exec "$3" cat "/sys/class/net/$4/ifindex") || return 1
+	exec {fda}<"/var/run/netns/$1" || return 1
+	exec {fdb}<"/var/run/netns/$3" || { exec {fda}<&-; return 1; }
+	echo "$fda:$ifa $fdb:$ifb" 2>/dev/null > "$NSIM_BUS/link_device" ||
+		ret=1
+	exec {fda}<&- {fdb}<&-
+	return "$ret"
+}
+
+cleanup() {
+	nsim_del
+	cleanup_all_ns
+	rm -f "$RESULT"
+}
+
+RESULT=""
+trap cleanup EXIT
+
+# NSRC s0 - r0 NRTR r1 - m1 NMID m2 - d2 NDST
+setup() {
+	setup_ns NSRC NRTR NMID NDST || return "$ksft_skip"
+
+	ip link add s0 netns "$NSRC" type veth peer name r0 netns "$NRTR"
+	ip link add r1 netns "$NRTR" type veth peer name m1 netns "$NMID"
+	ip link add m2 netns "$NMID" type veth peer name d2 netns "$NDST"
+
+	ip -n "$NRTR" addr add 10.1.0.2/24 dev r0
+	ip -n "$NRTR" addr add 10.2.0.1/24 dev r1
+	ip -n "$NRTR" addr add fd02::1/64 dev r1 nodad
+	ip -n "$NMID" addr add 10.2.0.2/24 dev m1
+	ip -n "$NMID" addr add fd02::2/64 dev m1 nodad
+	ip -n "$NMID" addr add 10.4.0.1/24 dev m2
+	ip -n "$NDST" addr add 10.4.0.2/24 dev d2
+	ip -n "$NSRC" link set s0 up
+	ip -n "$NRTR" link set r0 up
+	ip -n "$NRTR" link set r1 up
+	ip -n "$NMID" link set m1 up
+	ip -n "$NMID" link set m2 up
+	ip -n "$NDST" link set d2 up
+
+	ip netns exec "$NRTR" sysctl -qw net.ipv4.ip_forward=1
+	ip netns exec "$NMID" sysctl -qw net.ipv4.ip_forward=1
+	for ns in "$NRTR" "$NMID"; do
+		ip netns exec "$ns" sysctl -qw net.ipv4.conf.all.rp_filter=0 \
+			net.ipv4.conf.default.rp_filter=0
+	done
+
+	# veth passes packets to GRO only if the sender does not do TSO
+	ip netns exec "$NRTR" ethtool -K r0 gro on >/dev/null ||
+		return "$ksft_skip"
+	ip netns exec "$NSRC" ethtool -K s0 tso off >/dev/null ||
+		return "$ksft_skip"
+	# release the sender's segments in bursts for GRO to merge
+	tc -n "$NSRC" qdisc add dev s0 root netem slot 20ms 20ms \
+		packets "$SEGS" || return "$ksft_skip"
+}
+
+# tunnel <ns> <name> <type> <family> <local> <remote>
+tunnel() {
+	local ns=$1 name=$2 type=$3 family=$4 local=$5 remote=$6
+
+	case "$type" in
+	ipip)
+		if [ "$family" = 4 ]; then
+			ip -n "$ns" link add "$name" type ipip \
+				local "$local" remote "$remote"
+		else
+			ip -n "$ns" link add "$name" type ip6tnl mode ipip6 \
+				local "$local" remote "$remote" encaplimit none
+		fi ;;
+	gre)
+		if [ "$family" = 4 ]; then
+			ip -n "$ns" link add "$name" type gre \
+				local "$local" remote "$remote"
+		else
+			ip -n "$ns" link add "$name" type ip6gre \
+				local "$local" remote "$remote" encaplimit none
+		fi ;;
+	vxlan)
+		ip -n "$ns" link add "$name" address "$TUN_MAC" type vxlan \
+			id 7 dstport 4789 local "$local" remote "$remote" \
+			nolearning ;;
+	esac || return 1
+	# no IPv6 link-local traffic in the tx_packets of the tunnel
+	ip netns exec "$ns" sysctl -qw "net.ipv6.conf.$name.disable_ipv6=1"
+	ip -n "$ns" link set "$name" up
+}
+
+# route_into <ns> <dev>: send INNER_DST into <dev>
+route_into() {
+	ip -n "$1" route add "$INNER_DST/32" dev "$2"
+	ip -n "$1" neigh add "$INNER_DST" lladdr "$TUN_MAC" dev "$2" \
+		2>/dev/null
+	return 0
+}
+
+# noseg <ns> <dev>: segment everything in software before <dev>
+noseg() {
+	local f
+
+	for f in $NOSEG; do
+		ip netns exec "$1" ethtool -K "$2" "$f" off >/dev/null 2>&1
+	done
+}
+
+tx_packets() {
+	ip netns exec "$1" cat "/sys/class/net/$2/statistics/tx_packets"
+}
+
+# fwd_packets <ns>: packets forwarded, a GSO packet counting once
+fwd_packets() {
+	ip netns exec "$1" cat /proc/net/snmp | awk '/^Ip: [0-9]/ { print $7 }'
+}
+
+# check <name> <result> <want: fixed|incr|none> <outer: 0|unique|incr|fixed>
+# <sent>: <sent> is the number of packets forwarded, a GSO packet counting
+# once; want none for segments without an inner IPv4 header
+check() {
+	local name=$1 res=$2 want=$3 outer=$4 sent=$5
+	local frames outer_ids inner_ids inner_bad outer_incr drops outer_bad
+	local incr
+
+	read -r _ frames _ _ _ outer_ids _ inner_ids _ inner_bad _ outer_incr \
+		_ drops _ outer_bad <<< "$res"
+	RET=0
+	if [ -z "$outer_bad" ]; then
+		check_err 1 "no result from the receiver${res:+: $res}"
+		log_test "$name"
+		return
+	fi
+	check_err "$drops" "receiver dropped $drops frames"
+	check_err $((frames != TOTAL)) "$frames of $TOTAL segments received"
+	check_err "$inner_bad" "$inner_bad inner IDs not sent"
+	check_err "$outer_bad" "$outer_bad outer IDs not sent"
+	if [ "$want" = fixed ]; then
+		check_err $((inner_ids != 1)) "$inner_ids inner IDs, want 1"
+	elif [ "$want" = incr ]; then
+		check_err $((inner_ids != TOTAL)) \
+			"$inner_ids inner IDs, want $TOTAL"
+	fi
+	# the outer IDs of packets that GRO did not merge show nothing
+	if [ "$RET" -eq 0 ] && [ "$sent" -ge "$TOTAL" ]; then
+		ret_set_ksft_status "$ksft_skip" "GRO did not merge"
+		log_test "$name"
+		return
+	fi
+	if [ "$outer" = unique ]; then
+		check_err $((outer_ids != frames)) \
+			"$outer_ids outer IDs for $frames segments"
+	elif [ "$outer" = fixed ]; then
+		check_err $((outer_ids != 1)) "$outer_ids outer IDs, want 1"
+	elif [ "$outer" = incr ]; then
+		# all but the first segment of each packet
+		incr=$((frames - sent))
+		check_err $((outer_incr < incr)) \
+			"$outer_incr outer IDs increment, want $incr"
+	fi
+	log_test "$name"
+}
+
+# capture <ns> <dev> <want: fixed|incr|none> [<outer: fixed|incr>]: start
+# the receiver in the background, pid in CAP_PID, and wait until it is
+# bound; want none for segments without an inner IPv4 header, which the
+# receiver then counts as an ID not sent; with <outer> it checks the outer
+# IDs against those the sender wrote
+capture() {
+	local f="" o=""
+
+	case "$3" in
+	fixed) f=-f ;;
+	none) f=-N ;;
+	esac
+	[ "$4" = fixed ] && o=-F
+	[ "$4" = incr ] && o=-O
+	: > "$RESULT"
+	ip netns exec "$1" "$TX" -R -i "$2" -c "$TOTAL" -w 3000 $f $o \
+		> "$RESULT" &
+	CAP_PID=$!
+	if ! slowwait 10 grep -q ready "$RESULT"; then
+		# it must not write "ready" over the message
+		kill_process "$CAP_PID"
+		echo "not bound within 10 s" > "$RESULT"
+	fi
+}
+
+run_encap() {
+	local type=$1 family=$2 want=$3
+	local r0mac t0 laddr=10.2.0.1 raddr=10.2.0.2
+	local f=""
+
+	if ! setup; then
+		log_test_skip "encap $type IPv$family, $want: setup"
+		return
+	fi
+	if [ "$family" = 6 ]; then
+		laddr=fd02::1
+		raddr=fd02::2
+	fi
+	if ! tunnel "$NRTR" tun0 "$type" "$family" "$laddr" "$raddr"; then
+		log_test_skip "encap $type IPv$family, $want: no device"
+		cleanup_all_ns
+		return
+	fi
+	route_into "$NRTR" tun0
+	noseg "$NRTR" r1
+
+	r0mac=$(ip -n "$NRTR" -br link show r0 | awk '{ print $3 }')
+	capture "$NMID" m1 "$want"
+	t0=$(tx_packets "$NRTR" tun0)
+	[ "$want" = fixed ] && f=-f
+	ip netns exec "$NSRC" "$TX" -T -i s0 -M "$r0mac" -s "$INNER_SRC" \
+		-d "$INNER_DST" -n "$SEGS" -b "$BURSTS" $f
+	wait "$CAP_PID"
+	check "encap $type IPv$family, $want inner IDs" \
+		"$(tail -n 1 "$RESULT")" "$want" \
+		"$([ "$family" = 4 ] && echo unique || echo 0)" \
+		$(($(tx_packets "$NRTR" tun0) - t0))
+	cleanup_all_ns
+}
+
+# run_decap <fixed: inner|outer>: VXLAN from NSRC, decapsulated in NRTR
+run_decap() {
+	local fixed=$1 want=incr flags=-F
+	local r0mac t0
+
+	setup || { log_test_skip "decap, fixed $fixed: setup"; return; }
+	ip -n "$NRTR" link add vx0 address "$VX_MAC" type vxlan id 42 \
+		dstport 4789 local 10.1.0.2 nolearning ||
+		{ log_test_skip "decap, fixed $fixed: no vxlan device"
+		  cleanup_all_ns; return; }
+	ip -n "$NRTR" addr add 10.3.0.2/24 dev vx0
+	ip -n "$NRTR" link set vx0 up
+	if ! tunnel "$NRTR" tun0 ipip 4 10.2.0.1 10.2.0.2; then
+		log_test_skip "decap, fixed $fixed: no ipip device"
+		cleanup_all_ns
+		return
+	fi
+	route_into "$NRTR" tun0
+	noseg "$NRTR" r1
+
+	if [ "$fixed" = inner ]; then
+		want=fixed
+		flags=-f
+	fi
+	r0mac=$(ip -n "$NRTR" -br link show r0 | awk '{ print $3 }')
+	capture "$NMID" m1 "$want"
+	t0=$(tx_packets "$NRTR" tun0)
+	ip netns exec "$NSRC" "$TX" -T -i s0 -M "$r0mac" -s 10.3.0.1 \
+		-d "$INNER_DST" -n "$SEGS" -b "$BURSTS" \
+		-V 10.1.0.1,10.1.0.2 -m "$VX_MAC" $flags
+	wait "$CAP_PID"
+	check "decap VXLAN with fixed $fixed IDs, into IPIP" \
+		"$(tail -n 1 "$RESULT")" "$want" unique \
+		$(($(tx_packets "$NRTR" tun0) - t0))
+	cleanup_all_ns
+}
+
+# run_encap_decap <type>: NRTR encapsulates, NMID decapsulates the GSO
+# packet without segmenting it and forwards it to NDST
+run_encap_decap() {
+	local type=$1
+	local r0mac t0
+
+	setup || { log_test_skip "encap+decap $type: setup"; return; }
+	if ! tunnel "$NRTR" tun0 "$type" 4 10.2.0.1 10.2.0.2 ||
+	   ! tunnel "$NMID" tun0 "$type" 4 10.2.0.2 10.2.0.1; then
+		log_test_skip "encap+decap $type: no $type device"
+		cleanup_all_ns
+		return
+	fi
+	route_into "$NRTR" tun0
+	# VXLAN drops frames from its own address as loops
+	if [ "$type" = vxlan ]; then
+		ip -n "$NMID" link set tun0 address "$MID_MAC"
+		ip -n "$NRTR" neigh replace "$INNER_DST" lladdr "$MID_MAC" \
+			dev tun0
+	fi
+	ip -n "$NMID" route add "$INNER_DST/32" via 10.4.0.2
+	ip -n "$NDST" addr add "$INNER_DST/32" dev d2
+	noseg "$NMID" m2
+
+	r0mac=$(ip -n "$NRTR" -br link show r0 | awk '{ print $3 }')
+	capture "$NDST" d2 fixed
+	t0=$(tx_packets "$NRTR" tun0)
+	ip netns exec "$NSRC" "$TX" -T -i s0 -M "$r0mac" -s "$INNER_SRC" \
+		-d "$INNER_DST" -n "$SEGS" -b "$BURSTS" -f
+	wait "$CAP_PID"
+	check "encap+decap $type, fixed inner IDs" "$(tail -n 1 "$RESULT")" \
+		fixed 0 $(($(tx_packets "$NRTR" tun0) - t0))
+	cleanup_all_ns
+}
+
+# run_6in4 <outer: fixed|incr>: NRTR forwards IPv6 TCP in IPv4 from NSRC
+# to NMID without decapsulating it
+run_6in4() {
+	local outer=$1 want=unique flags=""
+	local r0mac t0
+
+	setup || { log_test_skip "6in4, $outer outer IDs: setup"; return; }
+	noseg "$NRTR" r1
+	if [ "$outer" = fixed ]; then
+		want=fixed
+		flags=-F
+	fi
+
+	r0mac=$(ip -n "$NRTR" -br link show r0 | awk '{ print $3 }')
+	capture "$NMID" m1 none "$outer"
+	t0=$(fwd_packets "$NRTR")
+	ip netns exec "$NSRC" "$TX" -T -i s0 -M "$r0mac" -P 10.1.0.1,10.2.0.2 \
+		-n "$SEGS" -b "$BURSTS" $flags
+	wait "$CAP_PID"
+	check "6in4, $outer outer IDs" "$(tail -n 1 "$RESULT")" none "$want" \
+		$(($(fwd_packets "$NRTR") - t0))
+	cleanup_all_ns
+}
+
+# run_esp <mode> [vxlan [list|outer]]: NRTR forwards into an ESP SA in
+# tunnel, transport or BEET mode, offloaded to a netdevsim port with TSO off
+# and linked to a netdevsim port in NMID; with vxlan the stream comes out of a
+# VXLAN tunnel that NRTR ends, with list after fraglist GRO, with outer
+# with fixed IDs in the VXLAN header only
+run_esp() {
+	local mode=$1 via=$2 opt=$3 want=fixed f=-f
+	local key=0x3132333435363738393031323334353664636261
+	local src=10.5.0.1 dst=10.5.0.2 outer=incr isrc=$INNER_SRC
+	local r0mac rdev mdev t0 name
+	local vxargs=() sel=()
+
+	[ "$via" = vxlan ] && isrc=10.3.0.1
+	if [ "$mode" = transport ]; then
+		src=$isrc
+		dst=$INNER_DST
+	fi
+	[ "$mode" = tunnel ] || outer=0
+	# BEET takes the inner addresses from the selector of the state
+	[ "$mode" = beet ] && sel=(sel src "$isrc/32" dst "$INNER_DST/32")
+
+	name="esp $mode offload${via:+ after $via decap}"
+	[ "$opt" = list ] && name="$name, fraglist GRO"
+	[ "$opt" = outer ] && name="$name, fixed outer IDs"
+	setup || { log_test_skip "$name: setup"; return; }
+	if [ "$via" = vxlan ]; then
+		vxargs=(-V "10.1.0.1,10.1.0.2" -m "$VX_MAC")
+		ip -n "$NRTR" link add vx0 address "$VX_MAC" type vxlan id 42 \
+			dstport 4789 local 10.1.0.2 nolearning ||
+			{ log_test_skip "$name: no vxlan device"
+			  cleanup_all_ns; return; }
+		ip -n "$NRTR" addr add 10.3.0.2/24 dev vx0
+		ip -n "$NRTR" link set vx0 up
+	fi
+	# the flag of the removed header must not reach the ESP packet
+	if [ "$opt" = outer ]; then
+		want=incr
+		f=-F
+	fi
+	# fraglist GRO records no fixed IDs: send incrementing ones
+	if [ "$opt" = list ]; then
+		want=incr
+		f=""
+		if ! ip netns exec "$NRTR" ethtool -K r0 rx-gro-list on \
+			>/dev/null; then
+			log_test_skip "$name: no fraglist GRO"
+			cleanup_all_ns
+			return
+		fi
+	fi
+	if ! modprobe -q netdevsim 2>/dev/null &&
+	   [ ! -w "$NSIM_BUS/new_device" ]; then
+		log_test_skip "$name: no netdevsim"
+		cleanup_all_ns
+		return
+	fi
+	if ! nsim_add "$NSIM_ID" "$NRTR"; then
+		log_test_skip "$name: netdevsim"
+		nsim_del
+		cleanup_all_ns
+		return
+	fi
+	rdev=$NSIM_DEV
+	if ! nsim_add $((NSIM_ID + 1)) "$NMID"; then
+		log_test_skip "$name: netdevsim"
+		nsim_del
+		cleanup_all_ns
+		return
+	fi
+	mdev=$NSIM_DEV
+	if ! nsim_link "$NRTR" "$rdev" "$NMID" "$mdev"; then
+		log_test_skip "$name: no netdevsim link"
+		nsim_del
+		cleanup_all_ns
+		return
+	fi
+
+	ip -n "$NRTR" addr add 10.5.0.1/24 dev "$rdev"
+	ip -n "$NMID" addr add 10.5.0.2/24 dev "$mdev"
+	ip -n "$NRTR" link set "$rdev" up
+	ip -n "$NMID" link set "$mdev" up
+	ip -n "$NRTR" neigh add 10.5.0.2 dev "$rdev" lladdr \
+		"$(ip -n "$NMID" -br link show "$mdev" | awk '{ print $3 }')"
+	ip -n "$NRTR" route add "$INNER_DST/32" via 10.5.0.2 dev "$rdev"
+	ip netns exec "$NRTR" ethtool -K "$rdev" tso off >/dev/null
+	if ! ip -n "$NRTR" xfrm state add src "$src" dst "$dst" \
+		proto esp spi 0x100 reqid 1 mode "$mode" "${sel[@]}" \
+		aead 'rfc4106(gcm(aes))' "$key" 128 \
+		offload dev "$rdev" dir out ||
+	   ! ip -n "$NRTR" xfrm policy add dir out \
+		src "$isrc/32" dst "$INNER_DST/32" \
+		tmpl src "$src" dst "$dst" proto esp reqid 1 mode "$mode"; then
+		log_test_skip "$name: no ESP offload"
+		nsim_del
+		cleanup_all_ns
+		return
+	fi
+
+	r0mac=$(ip -n "$NRTR" -br link show r0 | awk '{ print $3 }')
+	capture "$NMID" "$mdev" "$want"
+	t0=$(fwd_packets "$NRTR")
+	ip netns exec "$NSRC" "$TX" -T -i s0 -M "$r0mac" -s "$isrc" \
+		-d "$INNER_DST" -n "$SEGS" -b "$BURSTS" "${vxargs[@]}" $f
+	wait "$CAP_PID"
+	check "$name, $want inner IDs" "$(tail -n 1 "$RESULT")" \
+		"$want" "$outer" $(($(fwd_packets "$NRTR") - t0))
+	nsim_del
+	cleanup_all_ns
+}
+
+require_command ethtool
+require_command tc
+check_gen_prog "$TX"
+
+RESULT=$(mktemp)
+
+for type in ipip gre vxlan; do
+	for family in 4 6; do
+		run_encap "$type" "$family" fixed
+		run_encap "$type" "$family" incr
+	done
+done
+run_decap inner
+run_decap outer
+for type in ipip gre vxlan; do
+	run_encap_decap "$type"
+done
+run_6in4 fixed
+run_6in4 incr
+for mode in tunnel transport; do
+	run_esp "$mode"
+done
+for mode in tunnel transport; do
+	run_esp "$mode" vxlan
+	run_esp "$mode" vxlan list
+	run_esp "$mode" vxlan outer
+done
+run_esp beet vxlan
+run_esp beet vxlan outer
+
+exit "$EXIT_STATUS"

base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
prerequisite-patch-id: 6b447ff592f8637791a9cd47bb46e6478ced2458
prerequisite-patch-id: 3e23088c1f342c547feccbd45469f2e0d0f1b186
-- 
2.53.0

