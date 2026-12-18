Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589365;
	b=0dwpx1Y0poZb4QYdN89zBeXCqBr4rfqRo9sso+mY8/W9/KjiALpabivR99kTvc/B9o23
	 jA0+amlElxluB2O6x1WStZ31YLm7cbvO5JR5hq60xa00JoVq+Ig3ljNhPPmJnWrdS+jM+
	 u6lI+felKq45B9v1V0IQmPbU4Tf9BK/bMepedbeVmJbVepiMFdfCPxicgwj8UxEZFdlzB
	 96ow2ZYS39zzAYZWK/tf8NsJKqMgQqj6LYV96BUxoWWUN0j1YszmveIsmOCD/4/dIcmmN
	 HvOMLBfS5D2SRIYdoElRYrl+IWQPViEunoxgqCFUCjKbdJy92pP7SU25qOKu2FbfwFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
	b=pz1t7xj+6qjzGz+scWpvJzCVvYzbjI+WsnLV1iW8yUwBiSMLI5iN7ep4zCpZH3QE/2wv
	 R/I8IM46KydP4z5Y125VKHzclXlcvWmFDVNzrSuTVkKUvm4YrP6GiTYw/FBUIRGbn6vfq
	 Cvd9f2Sh+2yfAiv+bf8/8jrRekl1hMqlUymXCFZC6DGrZDSaifXY5B+R5osyDXqUloe8K
	 9QyS0wwx7lRL5+kROET9hk9y1P/Uawyc0opZ059LaW7K4KnIQkBZKNfqJdhBy7P0crSCC
	 1Kn5wGXmqi8O5/Z5UmcPg1lF0P6dJBd1uFyLy1v2hmrxBLLnBsbOffvTos5NE/5pDWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZSj4JKGK;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6B3606A33B
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 10:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6B3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZSj4JKGK
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso729572a12.0
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589363; x=1798194163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
        b=ZSj4JKGKVUneKqwn524l7HqgByovxvT8XukOkhm+ZSatiKOPHEGkAgCCjf8VTzDqZF
         +YNqypZhxwVRjNG6KMpgBdu6SDGwVvHghaFgm8jpZ8nGYsANjtvitPP/sQWED8TxFHl9
         MF7XqYc471bu1JpnrTSfFXMnf+6L8mCvaK6qyxnmaJZl7WvR2Du/dX/dsSLklVskuixl
         Dyuh7f7LI1Vn9yhM5O/VMGXx1ESJqNJtEjUVYND2+GM95FqlHhOMgeLfFEnxRJO3hdWh
         RpTP/95+IaWgN4UOC82lIMpISzMiGPKZ3Fv3rEVAef7DKBXw/QdPCX9c9xEjoQyrp9mN
         pJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589363; x=1798194163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khKdZ0mzUtKxUDtUQ/xwRiuaM1CXE+K9+5RRn4LEoR8=;
        b=bEDSof7aT3q2rzc4F1QqarDuRA/9M8LVecgr9nSR0w4YHMTnhWCXPRr16Vd+R7rP98
         ml7fGN0V2P0ACuc/pErshfZn1bPO5yOcxV0OF2r4uK28nPs4PxEVL0cfC63qq8nOsg0g
         LNEbSyMOVXVApgcirDaZ95Dtd19qqHpd+snoqQrqr7s5c7FKy6RSkQNX+z7Oprlnj1wL
         rZxBGz01AAgGgIb1avTbX+rQ0gacWtIDv0NSgR+t74ED8B3T5OvtJjPo21ZjBtbYlcl3
         TObc+Z7UyuGUuXJLyR23oyUIRU8mFqR0EBgVSLoxG6QvS93jccOABi0Y7Qp5iC5i/09Q
         6psQ==
X-Forwarded-Encrypted: i=1; AL+hErE4b92vDM8deo9wJOBS33cAzE65h3piAABz1b1KHkcZ/G238x0aQ/4YM/Ap1A5I/XRBc9K4UbNw8RRz@vger.kernel.org
X-Gm-Message-State: AB4q+uEgNYBLiArVqJ3QKFP2NGCw7fDxaOGMjKeyufhb4p+48vqpMwI8
	rgOjJ3JX5sMA9kfw1YOiMMWHwseveWcQB+sT9YdZvQvXzVH2qSpl8knwQUfkx1uzsA==
X-Gm-Gg: AZFdTZdVGksQGodpFuAsyZZoDAphsJSDiSyjtrjRrPt6OfjJKoz6+6/SQv39+MTArD5
	2JHRx9dR8oa64Fcpgc3Hb7QRu4CxnYp5751dtAaayYhhDc19XN9Ja3kPofK825Vh+VSZd9xWpke
	fwTY6XlEOUb6cWiM52VXeixPyvYNcqFxTr/CKgeXxZ1LIk39XO9ArpV4VDX2eT5jkBAgsYFuoXT
	MDMen8A93JOoShrUF/4bzt/6S//EZMHrx82AyliFhAXhCOxUPumjzeEOIbWwTcf+pnAxeH9aJ7T
	dbmyn9X+ICsXchTnyxJ8krP3tsrGmwAsRvvN5kNoM2ORph+h5Vxeh2+q9m3dejdNxlzoKXPHPH4
	UFd0w928uph31HvhxHnHkXG6UpImpECS6id8q1DmHG4XFtzHgCCQZs7rTHyu+c6DE6pQt39txsF
	V3iYmdGKs0Sk577G9NHAgkWSRqXzGy9vu+/a3jx8aUTMEG/iA92xbpzke8IFcuTRKtx9Xly98VC
	n65ClGThVsDXuxr2EMEwpla44H4Zzvn+3K48PjlR6tT3gH03bqrDdzad3L0TpRwc9GM+0wPyqrK
	GS0LZhdYUmEM8ot2UIHw2z3SxVUgAp7RW/h2HzfZiDXuGIRcJH+jPUGV82MdkVW1e5wfqSB3BJx
	R0I+h8YyQTkNW/wU/QxpMkEfWV5M0dxYbCsEyb0brp1kikZGgMzmKv66BHQ2zAfCj48RaAhUs8l
	KEgYuECMybPUJhHNKJ3giDRmE+JSrF+bssBCz16tosirnPfSOTRYy7UoltguW2bZ5MJX3Ht1gwQ
	7WufC5vT4vD3NaCnCQaWDauKEm/x3q6ITugy0Y1zR6WdBFcpPQzHPK9VMQupIFSLgqHgNXn5D7A
	YN9QgUIrUZuq79qyujZokpI9Fav5+3C1AnU=
X-Received: by 2002:a05:6402:4288:b0:6bd:37e2:d068 with SMTP id 4fb4d7f45d1cf-6cb35293cbcmr2868746a12.8.1797589363010;
        Fri, 18 Dec 2026 02:22:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:41 -0800 (PST)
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
Subject: [PATCH net-next v8 0/3] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri, 18 Dec 2026 11:22:38 +0100
Message-ID: <20261218102241.3268842-1-julius@bairaktaris.de>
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
iptunnel_pull_offloads() and bpf_skb_adjust_room() at the MAC layer when
they remove one; at the network layer bpf_skb_adjust_room() keeps the
outer header and hands its flag to SKB_GSO_TCP_FIXEDID once the packet
is no longer encapsulated. ESP transport mode with crypto offload, which
keeps the IPv4 header, and BEET mode over IPv4, which keeps its ID, copy
the inner flag to the outer one. GRO of an IPv6 stream in an IPv4 tunnel
sets the outer flag as it does for an IPv4 stream, and xfrm_output() no
longer treats a decapsulated packet as an encapsulated one. Two flags
cannot describe the middle header of a packet with three IPv4 headers:
software segmentation uses SKB_GSO_TCP_FIXEDID for it, as it used
SKB_GSO_TCP_FIXEDID_INNER before, and geneve sets the outer flag for the
nested header its GRO hint decapsulation leaves outermost in a TCP
packet, whose ID GRO and segmentation keep fixed. Patch 3 adds a
selftest.

Patch 1 makes the xfrm output path expand a header-cloned head before it
writes to it: the mode and ESP outputs rewrote such a packet under its
clone, which a packet socket on an xfrm interface then read, and the
crypto offload path changes gso_type in the shared info, which it
already did for SKB_GSO_ESP and which patch 2 does for the outer flag as
well.

A host with GRO on its ingress device that forwards a TCP stream into or
out of an IPIP, GRE, VXLAN or crypto-offloaded ESP tunnel sends IPv4 IDs
that repeat across the segments of a tunnel's outer header, or that
change on a header whose IDs the sender kept fixed.

The hosted Sashiko AI review of v2 2/3 of my "ipmr: forward GSO multicast
packets" series reported the issue [1], its reviews of the later
versions the IPv6, xfrm_output() and selftest points, and the selftest
in patch 3 reproduces each.

Tested in QEMU (KVM, netdevsim for ESP offload, no hardware), the
selftest with 29 cases of 400 segments each, on net-next d3b2e59b37b1d:
- v7, the ESP cases, 1 run: the new BEET mode case after VXLAN
  decapsulation with fixed inner IDs fails, 389 of 400 inner IDs
  renumbered; the other ESP cases pass.
- this series, the whole selftest, 3 runs: every case passes.
Two harnesses beside the selftest, on v7 and on this series, 1 run
each:
- A plain TCP stream with fixed IDs whose room behind the IPv4 header a
  tc BPF program grows and shrinks again with bpf_skb_adjust_room() at
  the network layer, the shrink with BPF_F_ADJ_ROOM_DECAP_IPXIP4,
  forwarded with software segmentation: with v7 the 400 segments carry
  40 distinct IDs; with this series 1.
- An IPv6 TCP stream in VXLAN in geneve with GRO hints, merged by GRO
  and forwarded after the geneve decapsulation with software
  segmentation: with v7 393 VXLAN packets carry 393 distinct outer IDs;
  with this series 662 packets carry 103, one per merged packet, as
  they did on the wire.

Changes in v8:
- Patch 1: expand the head of the crypto offload GSO packet with
  xfrm_skb_check_space(), once, instead of uncloning it first (Sashiko).
- Patch 2: xfrm_output() copies the inner flag to the outer one for
  BEET mode over IPv4 as well, which gives its new header the ID of the
  old one; geneve sets the outer flag for the nested header of a
  TCP packet without looking at SKB_GSO_TCP_FIXEDID, which describes
  the innermost header; bpf_skb_adjust_room() at the network layer
  moves the outer flag only for a packet that is still encapsulated
  (Sashiko).
- Patch 3: retry poll() on EINTR and fail on other errors; set RESULT
  before the EXIT trap; add ESP BEET mode cases after VXLAN
  decapsulation (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
- v7: https://lore.kernel.org/netdev/20261212162501.3576906-1-julius@bairaktaris.de/

Changes in v7:
- Patch 1: expand a header-cloned head in xfrm_skb_check_space(), before
  the mode and ESP outputs write to it, and unclone the GSO packet of the
  crypto offload path after the xfrm_output_gso() return (Sashiko).
- Patch 2: geneve copies SKB_GSO_TCP_FIXEDID to the outer flag instead of
  setting it for every TCP GSO packet; bpf_skb_adjust_room() at the
  network layer moves the outer flag to SKB_GSO_TCP_FIXEDID instead of
  clearing it; the outer flag copy in xfrm_output() is for transport mode
  only; the flowtable's tunnel pop is named in the message (Sashiko).
- Patch 3: build and parse the headers without unaligned accesses; wait
  for the receiver before writing a timeout message; skip the ESP cases
  when the netdevsim ports cannot be linked; handle "none" in capture()
  (Sashiko).
- Rebased onto net-next 82560a7ce5dd7.
- v6: https://lore.kernel.org/netdev/20261206165742.2696132-1-julius@bairaktaris.de/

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
  xfrm: make the head private before the output path writes to it
  net: keep the TCP fixed-ID flags on the header they describe
  selftests: net: check TCP IP IDs across tunnels after GRO and GSO

 .../networking/segmentation-offloads.rst      |   8 +-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   8 +-
 drivers/net/ethernet/sfc/ef100_tx.c           |  12 +-
 drivers/net/geneve.c                          |   9 +
 include/linux/netdevice.h                     |   2 +-
 include/linux/skbuff.h                        |  17 +-
 include/net/ip_tunnels.h                      |   1 +
 include/uapi/linux/bpf.h                      |  10 +
 net/core/filter.c                             |  27 +-
 net/core/lwt_bpf.c                            |   2 +
 net/ipv4/af_inet.c                            |   9 +-
 net/ipv4/ip_tunnel_core.c                     |   2 +
 net/ipv4/tcp_offload.c                        |   7 +-
 net/ipv6/tcpv6_offload.c                      |   5 +-
 net/xfrm/xfrm_output.c                        |  40 +-
 tools/include/uapi/linux/bpf.h                |  10 +
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   2 +
 tools/testing/selftests/net/tcp_fixedid.c     | 579 ++++++++++++++++++
 tools/testing/selftests/net/tcp_fixedid.sh    | 536 ++++++++++++++++
 20 files changed, 1254 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/net/tcp_fixedid.c
 create mode 100755 tools/testing/selftests/net/tcp_fixedid.sh


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.0

