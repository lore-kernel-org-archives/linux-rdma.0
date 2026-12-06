Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576273;
	b=ag6Ye0a+o+7uTE/qIJOk58ppK+x4VRQvhkVIR1x7+hSOpaIxoEgmQxpc81AuhDKFy/7Y
	 M6W0RT0xY7iuQNyyumY8VThicLlyusYyuu7uuNFLsCXOr81BUuJ/a7ksp5ZJI3M/DeJzH
	 MYKPJC4GP5VQoP75vdfcabFvxGFkeYT/nU+HNHc0Do3iC3r9R0bj4KL7XNG7bCdlCDCEE
	 WDS7dFGlrp5D+P9GfFlLKXhVAywW7OeVHIMslLrEcJs0neI1qXyR63ABSdMyXO4Dx8r0U
	 sg32I8DAJoAE/+aTaQ00AUzDeKCtw5xS18g1RvViRs9uOywv92slWn6V19ZQr+j1MEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ibtzQanm4+ctkNVODubbOOQSZofRK/XrE/pjKq1pIUE=;
	b=2t923YfZ3UPycwvVTHSDc1SbO059MYGPL2qHNvEPssniwV841Tm+1wk0gRhwFVPpR1Dn
	 7hFmhrLolx61/YHnQ9M9Jh88x2fCs2PQ6QFGPJB/r71VqRvpH7QQyUzrY+65mlBYkO9sO
	 YUmrLHW5xMCnQ9F2F6GcXYw0fjWAi3cVQa/WdsT6b4CDCV25qXnPwQemDMheiV2JpbZ9o
	 8mP65AAIHGvSf2c6dLqs07uDrNjiLeafIBBMw8Pt5rg1k26iva6FPiXXB5BOAgxycW9IH
	 zpOEIJkqPn61PN3sOP4L8pmzZCBFBawicEJ37drhCH0qGsmyZxWCwlRgwXIZEtXLMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QLnzJ9vS;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08799606A69D
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 16:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08799606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QLnzJ9vS
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3569195a12.2
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 08:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576270; x=1797181070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ibtzQanm4+ctkNVODubbOOQSZofRK/XrE/pjKq1pIUE=;
        b=QLnzJ9vSsHWg8RuFyAAbTGUdtnWemnlYzcUf2DVZRRLGrBYbKcwSMiEXvOn8P34uvQ
         pj0Qicav5aXpqgENx9KKNZndFwBKW0TLQ2Se8dRBuqDEwBq24cdyX4c7AV2mi1N5NkjO
         DB9IazUjEkp0Hux4N9Eb1J7jooisj9aPqgzs1Z5MuASx1KhBknAvbpFMle6bGbhlx1gb
         NHsZcT6VISiNSA+Do2LLCGhU+NcW4tIa3zxzOPgzBlYmomRbi3V71JFgDFrKE8lD0aHJ
         VDRoxLir2Xvz09oJA2xxBz55ytFMVPx6sOMUc2M/CeJn0F/1z9HaQddJF+os6iAJkxZU
         gEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576270; x=1797181070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ibtzQanm4+ctkNVODubbOOQSZofRK/XrE/pjKq1pIUE=;
        b=njAe1cKakglI907D0IIapKg6A4IgbPz5jN9SxjHP61iYGrFj4Co9iCo9CY0wfjA6BX
         5i3P7V3S2wIoJx/Ts5CW6Yuq7n7OwtDH7NKQuSXNov7RrLAxTcywWaOy2vJORBvrcHXd
         8q2ufv4HB667xf4N6T6g20REHWAVlqSDoqlfQ22XPLq24jUqovfM66Z6+SfV9wwlbarh
         Ut9lWfskA8VSMSjmWS1PURlQrWIsof2TOpxF1s6hqRVzw2tDk0Gm0qZ1IcUS6bravF7y
         OMP3Hvni/ZvTa8Qt/NIgC8a55hDjVG3B1zdlTGU4ivKPB/YaOBUdEWNOwjvZOUVNOL8u
         WnKg==
X-Forwarded-Encrypted: i=1; AL+hErG+6D/ILZKuh2DztfBZp6CooCl+CHEYuvHut9XoBJXG8Q+RZXFyNtLP8/pIGzE74LcoCJVjJwDXGVlG@vger.kernel.org
X-Gm-Message-State: AB4q+uHPzZMV8IbFUp9Q6ZWfSoh/p1+54ml9gdCknZNKQOhlRxX/oz+i
	5IR3VCrxZjha4ScUlJcb4CaK0x7MY1j9tuNSd6LyHK04ngHXjs/Urfmeu2FbT47ENQ==
X-Gm-Gg: AZFdTZdLJEdLdBFcvNxQiwn9Ifhmj7siwcjIiadj6ZklchuWsmnPWaFW69PkUmkRjCi
	rB5Nt63E6FbSuHPKZym4zrETWlCCm419/hiSzvDTbZLLpLEi1lIu4Ph/WNiFQa1ovcvwZUFizwN
	C53MjQJbhMwMl/HWt/dKA9rGjgOKv0PovR9b/sUANuhzxS/uY1I/8PX6QV4gvAi91aou9nYY3V+
	0CpiMeqDBcP1hHj5KGw+Y54U2ZUw/5mf1MkDZRX7sZShVmEfH1d9rzb7WY7fGOyH8DH2dvDBroc
	hzln+QDC4kuFlVfxaLHpKiWEq45gamyl8rWDeil+4/Sn8lIcDSrnhK6xDOBpuC4YrEQO5HmJyaD
	7fYRJFB15ltb1Tmz1K9Rn7VQh2GEqQ137blFAWTcVYB0nvCGBDAK7FCCR4VrqE570I1npHSBm57
	f2ldUYdHlMk5pLPDZVv7QTZrgg8/ocoptVxy+KVrxM3wQGb0nqRrVPhndH4RmwPn0OMKqrxBBAR
	Fr7tHBcE+hNDLvgmY37sM4Apu1Cga+45Z1rZs1YAkNhGb71/aKmeIC7HokOcCnj17/d3SJWbkot
	0GkJ71/+P5Bg1WnHvbotITLG0OhnIeWYS7Ik5//Cc0OPYGO58gzbJVPGALQVci3jQpvVhGP/ZFW
	ny4RdrnikmC34Fr7vRh8uUA5i7ROjiOltJvfQZEwPhZEJxKS+gsvjD+1s/s5VDUK41czb+Lii3Y
	TK7en/NDDJILiI0pQKV6XAEQsWUXzY4ENcmBZ/XPWECofe/vsX4VrDRompjPEniMx4b/mSmvNPl
	E/qYeOM2UZZiWa7Iwg94d16xxmkNOCmOLpaDLsMpo7UNsEAMieuz08LWH6tiBqM4Fh70kr4r2up
	lnZuaBf3eT6ExjAsyRFBUcZOjCpnDsX+g1zKOIqGVF/qUOmPHTaNuRmbCcqCujmv
X-Received: by 2002:a05:6402:1ec9:b0:6ba:7e42:d88b with SMTP id 4fb4d7f45d1cf-6bcc16419f0mr4117007a12.12.1796576270235;
        Sun, 06 Dec 2026 08:57:50 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:48 -0800 (PST)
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
Subject: [PATCH net-next v6 3/3] selftests: net: check TCP IP IDs across tunnels after GRO and GSO
Date: Sun,  6 Dec 2026 17:57:42 +0100
Message-ID: <20261206165742.2696132-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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
VXLAN stream with one header's IDs fixed after decapsulation into IPIP
and into the ESP SAs, and after fraglist GRO, which records no fixed
IDs, a VXLAN stream with incrementing IDs into the ESP SAs, forward IPv6
TCP in IPv4 (6in4) with fixed and incrementing outer IDs, which must
come out as they went in, and send the merged packets through a tunnel
that the far end decapsulates without segmenting them before it
forwards them. The receiver compares the inner ID of each segment, and
the outer ID of 6in4, with the one the sender wrote for that segment.

The receiver reads a packet ring with room for five times the segments
of a test, so that it loses none while it is not scheduled, and a test
fails if the socket dropped a frame. A test where GRO merged nothing is
skipped.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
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
 tools/testing/selftests/net/.gitignore     |   1 +
 tools/testing/selftests/net/Makefile       |   2 +
 tools/testing/selftests/net/tcp_fixedid.c  | 555 +++++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh | 509 +++++++++++++++++++
 4 files changed, 1067 insertions(+)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh

diff --git a/tools/testing/selftests/net/.gitignore b/tools/testing/selftests/net/.gitignore
index 83d68e2dd4ac2..79a9eb065fbd4 100644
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
index 4409ecaf0b5fc..2ab9f6964d076 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -111,6 +111,7 @@ TEST_PROGS := \
 	stress_reuseport_listen.sh \
 	tcp_ecmp_failover.sh \
 	tcp_fastopen_backup_key.sh \
+	tcp_fixedid.sh \
 	test_bridge_backup_port.sh \
 	test_bridge_neigh_suppress.sh \
 	test_ingress_egress_chaining.sh \
@@ -175,6 +176,7 @@ TEST_GEN_FILES := \
 	socket \
 	stress_reuseport_listen \
 	tcp_fastopen_backup_key \
+	tcp_fixedid \
 	tcp_inq \
 	tcp_mmap \
 	tfo \
diff --git a/tools/testing/selftests/net/tcp_fixedid.c b/tools/testing/selftests/net/tcp_fixedid.c
new file mode 100644
index 0000000000000..65ad0e1dbe9cc
--- /dev/null
+++ b/tools/testing/selftests/net/tcp_fixedid.c
@@ -0,0 +1,555 @@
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
+ * rx: tcp_fixedid -R -i dev [-f] [-F | -O] [-c segs] [-w ms] [-l len]
+ *
+ * The receiver prints "ready" once it is bound, then the number of
+ * segments, of segments with an outer IPv4 header, of distinct outer and
+ * inner IDs, of inner IDs the sender did not write (other than the fixed
+ * ID with -f, other than the segment's own incrementing ID with -c and
+ * without -f, the segment found from its TCP sequence number), of outer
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
+static bool fixed_id, fixed_outer, incr_outer;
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
+static void build_ip(struct iphdr *iph, int proto, int payload, uint16_t id,
+		     struct in_addr s, struct in_addr d)
+{
+	memset(iph, 0, sizeof(*iph));
+	iph->version = 4;
+	iph->ihl = 5;
+	iph->tot_len = htons(sizeof(*iph) + payload);
+	iph->id = htons(id);
+	iph->frag_off = htons(IP_DF);
+	iph->ttl = 64;
+	iph->protocol = proto;
+	iph->saddr = s.s_addr;
+	iph->daddr = d.s_addr;
+	iph->check = csum_fold(csum_add(0, iph, sizeof(*iph)));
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
+/* TCP header and payload of segment @i at @th, checksum not set */
+static void build_th(struct tcphdr *th, int i)
+{
+	memset(th, 0, sizeof(*th));
+	th->source = htons(TEST_PORT + 1);
+	th->dest = htons(TEST_PORT);
+	th->seq = htonl(1 + i * len);
+	th->ack_seq = htonl(1);
+	th->doff = 5;
+	th->ack = 1;
+	th->window = htons(65535);
+	memset(th + 1, 'a' + i % 26, len);
+}
+
+/* IPv4 and TCP header plus payload for segment @i at @p */
+static int build_tcp(unsigned char *p, int i, uint16_t id)
+{
+	struct iphdr *iph = (struct iphdr *)p;
+	struct tcphdr *th = (struct tcphdr *)(iph + 1);
+	struct {
+		uint32_t s, d;
+		uint8_t zero, proto;
+		uint16_t len;
+	} ph;	/* 12 bytes, no padding */
+	uint32_t sum;
+
+	build_ip(iph, IPPROTO_TCP, sizeof(*th) + len, id, saddr, daddr);
+	build_th(th, i);
+
+	ph.s = iph->saddr;
+	ph.d = iph->daddr;
+	ph.zero = 0;
+	ph.proto = IPPROTO_TCP;
+	ph.len = htons(sizeof(*th) + len);
+	sum = csum_add(0, &ph, sizeof(ph));
+	th->check = csum_fold(csum_add(sum, th, sizeof(*th) + len));
+
+	return sizeof(*iph) + sizeof(*th) + len;
+}
+
+/* IPv6 and TCP header plus payload for segment @i at @p */
+static int build_tcp6(unsigned char *p, int i)
+{
+	struct ip6_hdr *ip6h = (struct ip6_hdr *)p;
+	struct tcphdr *th = (struct tcphdr *)(ip6h + 1);
+	struct {
+		struct in6_addr s, d;
+		uint32_t len;
+		uint8_t zero[3], nxt;
+	} ph;	/* 40 bytes, no padding */
+	uint32_t sum;
+
+	memset(ip6h, 0, sizeof(*ip6h));
+	ip6h->ip6_flow = htonl(6 << 28);
+	ip6h->ip6_plen = htons(sizeof(*th) + len);
+	ip6h->ip6_nxt = IPPROTO_TCP;
+	ip6h->ip6_hlim = 64;
+	ip6h->ip6_src = saddr6;
+	ip6h->ip6_dst = daddr6;
+	build_th(th, i);
+
+	memset(&ph, 0, sizeof(ph));
+	ph.s = saddr6;
+	ph.d = daddr6;
+	ph.len = htonl(sizeof(*th) + len);
+	ph.nxt = IPPROTO_TCP;
+	sum = csum_add(0, &ph, sizeof(ph));
+	th->check = csum_fold(csum_add(sum, th, sizeof(*th) + len));
+
+	return sizeof(*ip6h) + sizeof(*th) + len;
+}
+
+static int do_tx(int fd, struct sockaddr_ll *sll)
+{
+	unsigned char buf[ETH_FRAME_LEN + 128];
+	struct iphdr *oiph = (struct iphdr *)(buf + sizeof(struct ethhdr));
+	int b, s, i = 0, n;
+
+	for (b = 0; b < bursts; b++) {
+		for (s = 0; s < segs; s++, i++) {
+			uint16_t id = fixed_id ? FIXED_ID : INCR_ID + i;
+			uint16_t oid = fixed_outer ? FIXED_ID : OUTER_ID + i;
+
+			build_eth(buf, dmac);
+			if (vxlan) {
+				struct udphdr *uh = (struct udphdr *)(oiph + 1);
+				uint32_t *vx = (uint32_t *)(uh + 1);
+				unsigned char *ieth = (unsigned char *)(vx + 2);
+
+				build_eth(ieth, inner_dmac);
+				n = sizeof(struct ethhdr) +
+				    build_tcp(ieth + sizeof(struct ethhdr), i,
+					      id);
+				memset(uh, 0, sizeof(*uh));
+				uh->source = htons(VXLAN_PORT + 1);
+				uh->dest = htons(VXLAN_PORT);
+				uh->len = htons(sizeof(*uh) + 8 + n);
+				vx[0] = htonl(0x08000000);
+				vx[1] = htonl(42 << 8);
+				n += sizeof(*uh) + 8;
+				build_ip(oiph, IPPROTO_UDP, n, oid, osaddr,
+					 odaddr);
+				n += sizeof(*oiph);
+			} else if (sixinfour) {
+				n = build_tcp6((unsigned char *)(oiph + 1), i);
+				build_ip(oiph, IPPROTO_IPV6, n, oid, osaddr,
+					 odaddr);
+				n += sizeof(*oiph);
+			} else {
+				n = build_tcp((unsigned char *)oiph, i, id);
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
+ * Find a TCP segment to TEST_PORT, returned in @tcp; return in @inner4 the
+ * IPv4 header in front of it, NULL for IPv6, and in @outer4 the outermost
+ * IPv4 header if that is another one.
+ */
+static bool find_tcp(const unsigned char *p, int n, const struct tcphdr **tcp,
+		     const struct iphdr **inner4, const struct iphdr **outer4)
+{
+	const struct ethhdr *eth = (const struct ethhdr *)p;
+	const unsigned char *end = p + n;
+	uint16_t etype;
+	int depth;
+
+	*inner4 = NULL;
+	*outer4 = NULL;
+	if (n < (int)sizeof(*eth))
+		return false;
+	etype = eth->h_proto;
+	p += sizeof(*eth);
+
+	for (depth = 0; depth < 2; depth++) {
+		const struct iphdr *iph = NULL;
+		const unsigned char *l4;
+		int proto;
+
+		if (etype == htons(ETH_P_IP)) {
+			iph = (const struct iphdr *)p;
+			if (p + sizeof(*iph) > end)
+				return false;
+			proto = iph->protocol;
+			l4 = p + iph->ihl * 4;
+		} else if (etype == htons(ETH_P_IPV6)) {
+			const struct ip6_hdr *ip6h = (const struct ip6_hdr *)p;
+
+			if (p + sizeof(*ip6h) > end)
+				return false;
+			proto = ip6h->ip6_nxt;
+			l4 = p + sizeof(*ip6h);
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
+			const struct tcphdr *th = (const struct tcphdr *)l4;
+
+			if (l4 + sizeof(*th) > end ||
+			    th->dest != htons(TEST_PORT))
+				return false;
+			*tcp = th;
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
+			const struct udphdr *uh = (const struct udphdr *)l4;
+
+			if (l4 + sizeof(*uh) + 8 + sizeof(*eth) > end ||
+			    uh->dest != htons(VXLAN_PORT))
+				return false;
+			p = l4 + sizeof(*uh) + 8 + sizeof(*eth);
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
+		const struct iphdr *iph, *oiph;
+		const struct tcphdr *th;
+		uint16_t id, seg;
+
+		if (!(__atomic_load_n(&h->tp_status, __ATOMIC_ACQUIRE) &
+		      TP_STATUS_USER)) {
+			/* wait longer for the first segment than later */
+			if (poll(&pfd, 1, frames ? wait_ms : 10 * wait_ms) <= 0)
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
+		seg = (ntohl(th->seq) - 1) / len;
+		if (iph) {
+			id = ntohs(iph->id);
+			count_id(inner_map, &inner_ids, id);
+			if (fixed_id ? id != FIXED_ID :
+			    stop && id != (uint16_t)(INCR_ID + seg))
+				inner_bad++;
+		}
+		if (oiph) {
+			id = ntohs(oiph->id);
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
+			   "TRi:M:s:d:fn:b:l:V:P:m:FOw:c:")) != -1) {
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
+	    (fixed_outer && incr_outer))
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
index 0000000000000..f161ec9aa2119
--- /dev/null
+++ b/tools/testing/selftests/net/tcp_fixedid.sh
@@ -0,0 +1,509 @@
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
+#               header fixed
+#
+# The inner IDs must come out as they went in, the outer IDs of 6in4 as
+# well, and the IDs of a new outer IPv4 header must be unique, or for ESP
+# tunnel mode, whose outer IDs start at 0 for each packet with DF set,
+# increment within each packet. ESP transport mode keeps the sender's IPv4
+# header and its ID. A run in which GRO merged nothing is skipped.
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
+cleanup() {
+	nsim_del
+	cleanup_all_ns
+	rm -f "$RESULT"
+}
+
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
+# capture <ns> <dev> <want: fixed|incr> [<outer: fixed|incr>]: start the
+# receiver in the background, pid in CAP_PID, and wait until it is bound;
+# with <outer> it checks the outer IDs against those the sender wrote
+capture() {
+	local f="" o=""
+
+	[ "$3" = fixed ] && f=-f
+	[ "$4" = fixed ] && o=-F
+	[ "$4" = incr ] && o=-O
+	: > "$RESULT"
+	ip netns exec "$1" "$TX" -R -i "$2" -c "$TOTAL" -w 3000 $f $o \
+		> "$RESULT" &
+	CAP_PID=$!
+	if ! slowwait 10 grep -q ready "$RESULT"; then
+		kill "$CAP_PID" 2>/dev/null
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
+# tunnel or transport mode, offloaded to a netdevsim port with TSO off and
+# linked to a netdevsim port in NMID; with vxlan the stream comes out of a
+# VXLAN tunnel that NRTR ends, with list after fraglist GRO, with outer
+# with fixed IDs in the VXLAN header only
+run_esp() {
+	local mode=$1 via=$2 opt=$3 want=fixed f=-f
+	local key=0x3132333435363738393031323334353664636261
+	local src=10.5.0.1 dst=10.5.0.2 outer=incr isrc=$INNER_SRC
+	local r0mac rdev mdev rif mif rfd mfd t0 name
+	local vxargs=()
+
+	[ "$via" = vxlan ] && isrc=10.3.0.1
+	if [ "$mode" = transport ]; then
+		src=$isrc
+		dst=$INNER_DST
+		outer=0
+	fi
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
+	rif=$(ip netns exec "$NRTR" cat "/sys/class/net/$rdev/ifindex")
+	mif=$(ip netns exec "$NMID" cat "/sys/class/net/$mdev/ifindex")
+	exec {rfd}<"/run/netns/$NRTR" {mfd}<"/run/netns/$NMID"
+	echo "$rfd:$rif $mfd:$mif" > "$NSIM_BUS/link_device"
+	exec {rfd}<&- {mfd}<&-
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
+		proto esp spi 0x100 reqid 1 mode "$mode" \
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
+
+exit "$EXIT_STATUS"
-- 
2.53.0

