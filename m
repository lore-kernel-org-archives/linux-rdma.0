Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576266;
	b=l9d/TQZo1i1dxAMJOMV1obKQp6PtomWZRVTFB84uNm9xE2rSax8fLq/5buqX2IpB7hZV
	 HQ7s2ltjaHmwJnmD9kKpOM7caSiWVpGHrf4qXbTIMlW86ormNfbToQ/SvJrIJthtYQUla
	 6WOYi3owfqZxJVPk91Dn1NPZo/c6yNQU62JNvNFw9WLtlsV4/tOlDKt+muGOHT6dytCLK
	 IbMOe/NmAhx+Td+WuQfGbeiSs4eOpk3inDLGLCuE46xKaC1N/McamEp26cFXz2G30VSaa
	 yIHT4JysrWZDcEHppkQXlNRJypoK723g+hTvkRqRcy8Kk4k/X/7DZuBRz3Yn3rMgAJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P48dlFZo+FbkLXeDWzebrk+U3D2uDtWJmE0EsN38o4Q=;
	b=f1jingDG8eauEdVKuKeDegpK9Z+zg83W+EM2MCBG5Ss/wyUM29SQCVlFjJAYl/LX507i
	 JNX24VEq2KQhLjXEJEZrIIAhbYg6pY87QF6mvg5+l0YrEAPUgmhBAvR1/mKfV4fEW6XEF
	 NBttFPikhLUedwB/cT/Go/1hd13JwZqDQywso1F3YZEuWEZJ3FHGpBX2W/vzlJglTXbjy
	 ktpBEew7uAa9N2QESs1aMQzteuxVw7BJqG3kqvyH4D/qXbwFu5yP1jYyi3cmG+uFJy+wS
	 JTznCgjyz2E+0BXQMZQG2gmU+8eluyBgnL6riVI24nDIg2hWrVRnuo6F20ryAznSd4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZABE2Cmn;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685E2606A339
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 16:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685E2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZABE2Cmn
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3117796a12.3
        for <linux-rdma@vger.kernel.org>; Sun, 06 Dec 2026 08:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576265; x=1797181065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P48dlFZo+FbkLXeDWzebrk+U3D2uDtWJmE0EsN38o4Q=;
        b=ZABE2CmnTk7fD1uYuYS1O9Lkw8h+nYqdlDT08AqKoIJLn7dgiNuf8aZdm/kGJuOKhP
         xkxm2Tgh9JNrTHSlEU4MRtTPv+xeKHxQ0DDFn+nDEqn/CfzcfKrAsFUwA6EgA0aKksUP
         b+SZqiVnhgGhxQXOMtBFVEVXHze/cqsG/KVSEXUBOTMxuIJHnMAETs/engZHHEFtCg0c
         BWp4s44+rgIwAFY6U00m6d4U0fAMQ0X23deyxqmnhH18AZqIPwIMYtCldO5mwHr11pwZ
         clsgMTJ/SVOB9C6Vjy5GBAM7IhQaEtc1Fwa6IHKUvGBpdyr6qGuBItoybUrvzM+kNdx5
         sRew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576265; x=1797181065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P48dlFZo+FbkLXeDWzebrk+U3D2uDtWJmE0EsN38o4Q=;
        b=PBWtC/W2W/TP3tPWHw4flxw1bNLRlVpR13sja6BK7GtsDDyUu3d+8rGg+u9cDcT1sg
         F6BMZEOqmyhbWTxMpK1i72KuAIlKSdlfXafsQ1j86K5Qxv2QCKzLnxP/NlI3JEGdafmz
         3fYDE0E+rvY3j5Jm6ZIp8t0C4BquS1aiw4Kj+bVX4f3OnYNY2JeEd4Xi1yo+7wkMrJQT
         bGAYh/bmqla5DU4obOZ55kq313N2XEvOsuC84ui5LAld8oozxwQgWLvqowcOrdXJIogF
         puV8RkWPwM91gYwLGmZxXx99uM2h06PYJGrhl3PstaDqtBIUy/4GLDp8DjPyc602JroX
         UEcQ==
X-Forwarded-Encrypted: i=1; AL+hErHrGdWHpSZJslfjT6RYLcpAyUtgjA2J5D+Cg6hYFf5cJ9LILQ9V6T1gtimGGNe2D+eHjsLRcG0217KC@vger.kernel.org
X-Gm-Message-State: AB4q+uF7c6rcEcLN5/bs1S3GjCBRPDkJbz+3qA1jqI5G7X+lZbEmhrmu
	NgIO6BkFyuddmnpazzTwp5SD0hfIL08JccH3bCXamXSwoBPe6DUoPPJbSBXXkC0ifg==
X-Gm-Gg: AZFdTZfLR0hvGyzulh/WTbEacBE4nuPeiDhUVAf1rq9dVrSOl3n2eRq/Pb4/ZwRLtMO
	HkG+1QpfH+0rY7Ex/yp4n1oGI2jLIQ4iM2OFe4IS4w4qdigJrGXKoVRK3EHXHZBkW1+NFcnFJls
	b+t4rWBrm7xXyCDGJZRlDuKWIyKj5L4IeAWUGv2zJt7jsWZz70y86rsGscGcGR7Ev1bMPz4cu6F
	f2VMvuPBKLZGplTezSDvXTObwkdV/92hmtL47phceWHL5X0EymEjVwyx5PJDgwZzSVF3O4Qimsg
	5l2fDgk8khWBerow/FZAksnIP9wTLhOQ5T0a1FCv4dSJkkF9u5N89OY3es2HANa9BlEsj/sEyXP
	X6vVDHoPbRg52O7iDsyTCRzogLT+ghIFzlecL7GpiCe68GzgVJlN0/IY3RD9WdqvxjH36ssG7i6
	yGgdSLEwuhcb0PCUf5AYzVANTl0HZAngsgDh6mLh/J3OGx2JXEeJ9w9Qhff0nRXDRUHP3mU3mzv
	mhi2o1eSiQL/zk7EB6zlhbsj5/2jWpbZYGOTKaprnqRzONpNON+G7oE+E7OBJ36o9H6gNeWr1nA
	TIcnkgdZJgxp79D9kG5uWsrJaXrYZPDiIWRmg4Jx/QtSeesBuLxVMtLqDUGulyNOWJPH+R8XNxb
	mzy/t0BGTLfbFGal8Zpw1gG3cyyTEcG5phBWKqul1r3OG72A83wGOpDncHTKDvsn+yEAhTFOJxL
	HbnAEb0+uL0y7oNH6mZu3Md7rxY78/DX/CwvNnc7Q9xfOtSlatJVpoY3a4VojBjxHTlRPtO8VRL
	K7Jvrzd2aKMf5EGfnK1jEuK2/NGWONE5OjP3lQn6fIHVjkvWuhJfuMRuPkKdbuLt99rd99Vp7ea
	SgxmLgdTtOYycOAGGQWpPcjSwe7TvzaxwAXG6TGra7Q=
X-Received: by 2002:a05:6402:4508:b0:6b4:5d8c:95e2 with SMTP id 4fb4d7f45d1cf-6bcc0bf9535mr4018650a12.4.1796576264665;
        Sun, 06 Dec 2026 08:57:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:44 -0800 (PST)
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
Subject: [PATCH net-next v6 0/3] net: keep the TCP fixed-ID flags on the header they describe
Date: Sun,  6 Dec 2026 17:57:39 +0100
Message-ID: <20261206165742.2696132-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

GRO sets SKB_GSO_TCP_FIXEDID for a TCP packet whose IPv4 IDs do not
change. Since commit 3271f19bf7b9 ("net: gso: restore ids of outer ip
headers correctly") the flag describes the outermost header and
SKB_GSO_TCP_FIXEDID_INNER the inner one, so every path that adds or
removes a header would have to move the flags. None does, and a TCP
stream that GRO merged and that crosses a tunnel boundary is segmented
with the fixed-ID state of the wrong header.

Patch 2 lets SKB_GSO_TCP_FIXEDID describe the innermost header again and
replaces the inner flag with SKB_GSO_TCP_FIXEDID_OUTER, as Alexei
suggested in review of v1. iptunnel_handle_offloads() and the BPF LWT
encapsulation clear the outer flag when they add a header,
iptunnel_pull_offloads() and bpf_skb_net_shrink() when they remove one,
and ESP transport and BEET mode with crypto offload, which keep the IPv4
header, copy the inner flag to the outer one, and geneve sets it for the
nested IPv4 header that its GRO hint decapsulation leaves outermost. GRO
of an IPv6 stream in an IPv4 tunnel sets the outer flag as it does for
an IPv4 stream, and xfrm_output() no longer treats a decapsulated packet
as an encapsulated one. Two flags cannot describe the middle header of a
packet with three IPv4 headers: software segmentation uses
SKB_GSO_TCP_FIXEDID for it, as it used SKB_GSO_TCP_FIXEDID_INNER before.
Patch 3 adds a selftest.

Patch 1 makes xfrm_output() unclone the header of a GSO packet before
its crypto offload path changes gso_type, which it already did for
SKB_GSO_ESP and which patch 2 does for the outer flag as well.

A host with GRO on its ingress device that forwards a TCP stream into or
out of an IPIP, GRE, VXLAN or crypto-offloaded ESP tunnel sends IPv4 IDs
that repeat across the segments of a tunnel's outer header, or that
change on a header whose IDs the sender kept fixed.

The hosted Sashiko AI review of v2 2/3 of my "ipmr: forward GSO multicast
packets" series reported the issue [1], its reviews of the later
versions the IPv6, xfrm_output() and selftest points, and the selftest
in patch 3 reproduces each.

Tested in QEMU (KVM) with the selftest, 27 cases, 400 segments each:
- net-next (d5cf954cebe4), the ESP cases, 1 run: 7 of 8 fail; the ESP
  tunnel mode cases and the transport mode cases after VXLAN
  decapsulation, with fixed inner IDs or fixed VXLAN outer IDs,
  renumber 390 of 400 inner IDs, ESP tunnel mode after
  fraglist GRO increments no outer ID, and ESP transport mode after
  fraglist GRO loses 399 of 400 segments.
- this series with iptunnel_pull_offloads() left without the clear of
  the outer flag, the ESP cases, 1 run: both new cases with fixed VXLAN
  outer IDs fail (no outer ID increments in tunnel mode, 390 inner IDs
  renumbered in transport mode), the rest pass.
- this series, the whole selftest, 3 runs: every case passes.

Changes in v6:
- New patch 1: unclone the header of a GSO packet in the crypto offload
  path of xfrm_output() before gso_type is changed (Sashiko).
- Patch 2: its write of the outer flag in that path now comes after the
  unclone; geneve sets the outer flag for the nested IPv4 header that
  its GRO hint decapsulation leaves outermost.
- Patch 3: compare each inner ID with the one the sender wrote for that
  segment; add ESP cases with fixed IDs in the VXLAN header, which catch
  a decapsulation that keeps the outer flag; give every skip its reason;
  open the packet socket without a protocol and bind the receiver only
  (Sashiko).
- Rebased onto net-next 76c4fde24582.
- v5: https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Changes in v5:
- Patch 1: in xfrm_output(), clear skb->inner_protocol in the crypto
  offload path for a packet that is not encapsulated, so that the tunnel
  and transport mode outputs record its inner headers; after fraglist
  GRO and a decapsulation v4 dropped the ESP packet as SKB_BAD_GSO
  (Sashiko, Willem).
- Patch 2: check the 6in4 outer IDs against the values the sender wrote
  (Sashiko); add ESP cases after VXLAN decapsulation with fraglist GRO
  and in transport mode.
- Rebased onto net-next d5cf954cebe4.
- The flowtable's IPIP and IP6IP6 decapsulation keeps the encapsulation
  state of the removed header, with and without this series (Sashiko);
  that is a separate netfilter fix.
- v4: https://lore.kernel.org/netdev/cover.1795869698.git.julius@bairaktaris.de/
- v3: https://lore.kernel.org/netdev/cover.1795284858.git.julius@bairaktaris.de/
- v2: https://lore.kernel.org/netdev/cover.1794139176.git.julius@bairaktaris.de/
- v1: https://lore.kernel.org/netdev/cover.1792857378.git.julius@bairaktaris.de/

[1] https://lore.kernel.org/netdev/179182559332.434549.18294510093742639467@kernel.org/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  xfrm: unclone the header before the offload path sets SKB_GSO_ESP
  net: keep the TCP fixed-ID flags on the header they describe
  selftests: net: check TCP IP IDs across tunnels after GRO and GSO

 .../networking/segmentation-offloads.rst      |   8 +-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   8 +-
 drivers/net/ethernet/sfc/ef100_tx.c           |  12 +-
 drivers/net/geneve.c                          |   7 +
 include/linux/netdevice.h                     |   2 +-
 include/linux/skbuff.h                        |  13 +-
 include/net/ip_tunnels.h                      |   1 +
 include/uapi/linux/bpf.h                      |  16 +-
 net/core/filter.c                             |   1 +
 net/core/lwt_bpf.c                            |   2 +
 net/ipv4/af_inet.c                            |   9 +-
 net/ipv4/ip_tunnel_core.c                     |   2 +
 net/ipv4/tcp_offload.c                        |   7 +-
 net/ipv6/tcpv6_offload.c                      |   5 +-
 net/xfrm/xfrm_output.c                        |  27 +
 tools/include/uapi/linux/bpf.h                |  16 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/tcp_fixedid.c     | 555 ++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh    | 509 ++++++++++++++++
 20 files changed, 1163 insertions(+), 40 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh


base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.53.0

