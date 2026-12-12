Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092713;
	b=lDJQ5D+k0b+8Xt6fa2WCVDCIu7onMjwuEyy6EmBLxQfmUnf7IxgYpybE4ieMSVcwAvkj
	 aongTYW1MUJ5ZxeeHK7gcjnETs1+dlUNrCIIHZwI9PR1DP3y+Fb2pTXrM+mB47pypq1zO
	 vzqEEH6W824nAhNWQUP8UdMlfiyUCpAsNzdxtHjXKYt/QHg0b3uyB/zcqTlkbmmm0dbdn
	 kUQB6E7Yigl2OA3jOnhwge4R2p3laMPzlPy3yE52IetWISCccIX/gxxR5ZljkVdeYd5nS
	 qN/DoaMupQZuBO5AUWl4Jh9/t4WB7fSQGQa1WcgmEkja1QxkLHYM4ufSi/cJ7w6jPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/bmYiPLOWDJ/klzgnV2GYtnB1ibn+SS5IrKTSrxFM9c=;
	b=P6EZwhE8P4Zh4J4MYEVqN/dNMOrIIaruruJuyqRE2BJC1SZpI3NBpA1dYv0YwEwxKZ+d
	 zsHd6SEWyd6fNEYQQXZtnkLomZEr4vCLLkOiGuJ/QHHGUumGyEoYCUb0tV/5zjuXxDPG7
	 i51+I+blVUYE3eiTDMX5o+W5f3CmTF9/S3XF++DXvuyTTfDKpy5PTuymIwFMcN0h03iDu
	 uVWaj6t/eB9r0sXfE6g0NgkLAvzTmBxuLFdQrIeGj8VVkUoB+8mdBOWMDfp7OnfCNdMGL
	 VQmR/3N2tMbSW2jK0ICmKugv9Dv6iLTeHXReCNzt0pP+pgwNmpgMIa/Wzg0/pQpT+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wcvz6gNH;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E545606A695
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 16:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E545606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wcvz6gNH
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2781087a12.2
        for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 08:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092711; x=1797697511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bmYiPLOWDJ/klzgnV2GYtnB1ibn+SS5IrKTSrxFM9c=;
        b=wcvz6gNHxEtUtAO3MU5ZiC5Ng1R6L9+tBFW6fhDi35H/SdaxdrCu/F5ag6DpUr4EHY
         nV7CGW3zVnWYiSxi/EVTM5xc+/oL+wDiR3INuxEu3k/z7bV4Tkyr/YiEPOTP+k1M2Opz
         uQU/oIfrLzejTbJh1mY3+kCkKGKXOMTa4v45bq24RKq5dJkD3lioqUb9rbmq3+g36maD
         6ApSPmaSksO1AbIbpjeBNPZP50m/NcASTtO7awK410AUpNV4TSNqQo2bBP3iwJzJOw0c
         mO70uuytkS8fjR9X/TqQ1Xh3iffRq3whYNbcC8C25xDRxsevl+RAYLG6Nx4yseCDv4Qu
         pl6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092711; x=1797697511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bmYiPLOWDJ/klzgnV2GYtnB1ibn+SS5IrKTSrxFM9c=;
        b=0ao9ENTsywRzuc6CXqRJog90rzXoTOe/XHiixYoYEIxUTOa8bmOa6kCHCLSZmGGj+/
         U8KF6OeTGgBvudCC1iqH8RPu8fn89hNniviI5fHFtxqdVLAvB994cI8AybJ6gzbNxDlR
         EK39ElnYXeBrCrKE6jm8xCpswSU7NMEm0e/Zu1Ehlo7DkGsj3LsKxuCmiUy0ZIC/xU2W
         oTzZSp098Lwpnh4xCPzioL5W7veAtTx77G1t5hlhFYvcg3oE/eGfZJ/+ZRR/SP3VXSFj
         ImJCEG+ysBW6EWuR2t/JjMAXIbSsefGnQTyIEeX9U31zowliTvZ2ejUUUz+VMIugBeYo
         J+eA==
X-Forwarded-Encrypted: i=1; AL+hErEXRBh1o2oA8Z+Hk7jnzug+fgDprFZMjRCTZNuiYsmqWv7BKwqbFVOO35zYmJrprzVAJm1/mp4nvB8F@vger.kernel.org
X-Gm-Message-State: AB4q+uFzRbASHDDOvMSf8hdGnJrS+J9So45UbUQZ/E529GOP3DcfZDIg
	YXhEgpoQOMN4G+ojSU6FpV/x0NoTxKoXXMyUfScgpRw88xnOR0yX0msL1OgZepGGKQ==
X-Gm-Gg: AZFdTZfdyiXpzAnsBCdSwmn9wuh7bYVM+q4L8OCU7Qjk3TeLbMH1M0ZC3K+gTdcAzTX
	qRW9tZmDs+Oy4gIk8Ac9mhDWfCbyhItDXkg7AjCCGu9ACst9HPB+Z/JaFLAeHTTHIAi+jKw5918
	cGO8kTrYhMmBJdr4VLcd0IO+9Cdqp16jNSY7ap5/3eSGaVtlaMGf6E2/XqAPdxUBNwpIBxZsgbQ
	ZlDlFXw8r1FIjgax78g7tofs2XZVynarIxd9MgdEICaAU+8Ioa0OTW91pCQwhO1x1G91hHu+cZQ
	AHGeF+5BejxQkDAbU/vb7V96LO/SIR3Bxa4HqR2FDFHbgwbsEY5c3Wfu+qiUms32ox1zYKj9gaU
	RbRvdPC71ovAJX+ROLtgswj7xPqhw9pH7xyLDtV/T7oE5OAr/DK9yb3tFMpug/PJVfAF50urWA4
	d1jBz2vmG84cNsWgnf/HgpfBZluqAL2b+SQXoTVQg5iLdFfHWH89Zp6HrzRyJlawikAHNDD1wU0
	U5pIhX3HkC+vDsojVVB/YgKFEV5NFA9jz/jhsyzFRZjtFsG+eLd6ZaMN8e6F4VjgXOmEuCXuR7a
	4QP71ylVEBQk2h8NIeEurRz6PNhW7bW8A3Z50Xon5hY6pZZBf8ECdhjlsqxj6Kj2sWOXaFSwC5x
	GDC6rRWYfJKd9X3gYZQIn/kHEK95p7osZLM4Aw+Yj/vgEE7Pbz/ldQbF917ydkSo5Z8LONZcBQp
	/Up8VomD7Y+V/aAMt/d+ZJ3WF0rKu/zg2i0//z3LW8Q7IIAi4Ho10WIN6N0S2ZZEmJf1Qy5phPJ
	Z2Oerte0+sN5seOIPlJqmAOghTMpXf+v0OkYWEe1tepq+CfDo04N74/rNRJjLMdIbtGCBtJrvOD
	eysbyT7V5Uc=
X-Received: by 2002:a05:6402:2342:b0:6bc:48c8:e065 with SMTP id 4fb4d7f45d1cf-6c3c5ddd0f9mr667225a12.17.1797092710527;
        Sat, 12 Dec 2026 08:25:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e5d883esm233190a12.37.2026.12.12.08.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:25:09 -0800 (PST)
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
Subject: [PATCH net-next v7 2/3] net: keep the TCP fixed-ID flags on the header they describe
Date: Sat, 12 Dec 2026 17:25:00 +0100
Message-ID: <20261212162501.3576906-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212162501.3576906-1-julius@bairaktaris.de>
References: <20261212162501.3576906-1-julius@bairaktaris.de>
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

Commit 3271f19bf7b9 ("net: gso: restore ids of outer ip headers
correctly") made SKB_GSO_TCP_FIXEDID describe the outermost IPv4 header
and added SKB_GSO_TCP_FIXEDID_INNER for the inner header of an
encapsulated packet. Every path that adds or removes a header then has to
move the flags, and none does. A TCP stream that GRO merged with fixed
IDs and that is forwarded into an IPIP tunnel, or into an ESP tunnel mode
SA with crypto offload, is segmented with one outer ID for all segments
and with incrementing inner IDs. A tunnel that decapsulates such a packet
in iptunnel_pull_offloads() leaves the state of the removed outer header
on the new outer one, and the inner header of a GRE or UDP tunnel, which
segmentation reads at encap_level 0, gets the state of the outer header.

Let SKB_GSO_TCP_FIXEDID describe the innermost IPv4 header again, as it
did before that commit, and replace SKB_GSO_TCP_FIXEDID_INNER with
SKB_GSO_TCP_FIXEDID_OUTER for the outermost header of an encapsulated
packet. Where a header is added in front of a GSO packet, in
iptunnel_handle_offloads() and in the BPF LWT encapsulation, clear the
outer flag, so that the new header gets incrementing IDs as it does on a
packet that was not encapsulated before. Clear it as well where
iptunnel_pull_offloads() and bpf_skb_adjust_room() at the MAC layer
remove the outer header. bpf_skb_adjust_room() at the network layer
keeps the outer header and removes one behind it; once the packet is no
longer encapsulated, the outer flag becomes SKB_GSO_TCP_FIXEDID. ESP
transport mode with crypto offload sets skb->encapsulation but keeps the
IPv4 header and its ID, so xfrm_output() copies the inner flag to the
outer one. Convert mlx5 and sfc, the two drivers that use the inner
flag.

GRO of an IPv6 TCP stream in an IPv4 tunnel (SIT, or VXLAN over IPv4)
records fixed outer IDs as it does for an IPv4 stream, but
tcp6_gro_complete() never turned that into a flag: set
SKB_GSO_TCP_FIXEDID_OUTER there as tcp4_gro_complete() does. As for an
IPv4 stream, a device without NETIF_F_TSO_MANGLEID then leaves such a
packet to software segmentation.

A tunnel that decapsulates a packet clears skb->encapsulation but leaves
skb->inner_protocol set, and xfrm_output() takes that for an
encapsulated packet. With crypto offload it segments a GSO packet for a
tunnel mode SA before ESP, and segmentation then reads the outer flag
for the only IPv4 header left. The tunnel and transport mode outputs
also keep the inner header offsets they find instead of recording the
packet's own; after fraglist GRO those were never set, and
qdisc_pkt_len_segs_init() drops the ESP packet as SKB_BAD_GSO. Clear
inner_protocol in the crypto offload path for a packet that is not
encapsulated. iptunnel_handle_offloads() leaves the same state on a
packet without offloads, whose inner headers are then also the ones the
mode output records.

Two flags cannot describe a header between the outermost and the
innermost one of a packet with three IPv4 headers: software segmentation
uses SKB_GSO_TCP_FIXEDID for it, as it used SKB_GSO_TCP_FIXEDID_INNER
before. A geneve socket with GRO hints leaves such a nested header
outermost after decapsulation, and geneve copies SKB_GSO_TCP_FIXEDID to
the outer flag for it, so that it keeps the IDs segmentation gave it.

The flowtable's IPIP and IP6IP6 fast path, nf_flow_ip_tunnel_pop(),
removes the outer header without iptunnel_pull_offloads() and keeps the
state of the removed header, with and without this change; that needs a
netfilter fix of its own.

Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7:
- geneve copies SKB_GSO_TCP_FIXEDID to the outer flag instead of setting
  it for every TCP GSO packet, which also reached GSO packets that geneve
  GRO never merged (Sashiko).
- bpf_skb_adjust_room() at the network layer keeps the outer header: move
  the outer flag to SKB_GSO_TCP_FIXEDID once the packet is no longer
  encapsulated, instead of clearing it; the uAPI text says so (Sashiko).
- Copy the inner flag to the outer one in xfrm_output() for transport
  mode only, next to the SKB_GSO_ESP write behind the unclone; BEET mode
  records no inner headers (Sashiko).
- Name the flowtable's tunnel pop in the message (Sashiko).
v6:
- geneve sets the outer flag for the nested IPv4 header that its GRO
  hint decapsulation leaves outermost.
- The comment above the unclone that patch 1 adds names the outer flag
  as well.
v5:
- Clear skb->inner_protocol in the crypto offload path of xfrm_output()
  for a packet that is not encapsulated, so that the tunnel and
  transport mode outputs record its inner headers; v4 only kept such a
  packet out of xfrm_output_gso(), and after fraglist GRO and a
  decapsulation the ESP packet was dropped as SKB_BAD_GSO (Sashiko,
  Willem).
- Rebased onto net-next d5cf954cebe4.
- The flowtable's IPIP and IP6IP6 decapsulation, nf_flow_ip_tunnel_pop(),
  removes the header without iptunnel_pull_offloads() and keeps the
  encapsulation state of the removed header, with and without this
  patch (Sashiko); that is a separate netfilter fix.
v4:
- Set the outer flag in tcp6_gro_complete() for an IPv4 outer header
  with fixed IDs in front of an IPv6 TCP stream (Sashiko).
- Take xfrm_output_gso() for a tunnel mode SA only for a packet that is
  still encapsulated; a decapsulated one kept inner_protocol (Sashiko).
- Target net-next (Paolo), Fixes: tag dropped.
v3:
- Clear SKB_GSO_TCP_FIXEDID_OUTER in iptunnel_handle_offloads() and in
  the BPF LWT encapsulation, where a header goes in front of an
  encapsulated packet (Sashiko).
- Copy the inner flag to the outer one in xfrm_output() for ESP transport
  and BEET mode with crypto offload (Sashiko).
- Name the paths that change the outer flag and the middle-header limit
  in skbuff.h, segmentation-offloads.rst and the message; list the outer
  flag in the bpf_skb_adjust_room() decap flags of the uAPI header
  (Sashiko).
- Wrap lines at 80 columns (NIPA).
v2: https://lore.kernel.org/netdev/f7d096c63c6a0b7a23a4dcea9a3de0915a48ac56.1794139176.git.julius@bairaktaris.de/
v3: https://lore.kernel.org/netdev/7c74b2076dc7dee1d481d39a135e0946d5e04145.1795284858.git.julius@bairaktaris.de/
v4: https://lore.kernel.org/netdev/c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de/
v6: https://lore.kernel.org/netdev/20261206165742.2696132-3-julius@bairaktaris.de/
 .../networking/segmentation-offloads.rst      |  8 +++---
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |  8 ++----
 drivers/net/ethernet/sfc/ef100_tx.c           | 12 +++------
 drivers/net/geneve.c                          |  8 ++++++
 include/linux/netdevice.h                     |  2 +-
 include/linux/skbuff.h                        | 15 ++++++++++-
 include/net/ip_tunnels.h                      |  1 +
 include/uapi/linux/bpf.h                      | 10 +++++++
 net/core/filter.c                             | 26 ++++++++++++++++---
 net/core/lwt_bpf.c                            |  2 ++
 net/ipv4/af_inet.c                            |  9 ++++---
 net/ipv4/ip_tunnel_core.c                     |  2 ++
 net/ipv4/tcp_offload.c                        |  7 +++--
 net/ipv6/tcpv6_offload.c                      |  5 +++-
 net/xfrm/xfrm_output.c                        | 19 ++++++++++++++
 tools/include/uapi/linux/bpf.h                | 10 +++++++
 16 files changed, 115 insertions(+), 29 deletions(-)

diff --git a/Documentation/networking/segmentation-offloads.rst b/Documentation/networking/segmentation-offloads.rst
index 25a8b7eca847a..45c1703d68b8b 100644
--- a/Documentation/networking/segmentation-offloads.rst
+++ b/Documentation/networking/segmentation-offloads.rst
@@ -49,9 +49,11 @@ The default behavior is to increment the IP ID with every segment.  If the
 GSO type SKB_GSO_TCP_FIXEDID is specified then we will not increment the IP
 ID and all segments will use the same IP ID.
 
-For encapsulated packets, SKB_GSO_TCP_FIXEDID refers only to the outer header.
-SKB_GSO_TCP_FIXEDID_INNER can be used to specify the same for the inner header.
-Any combination of these two GSO types is allowed.
+For encapsulated packets, SKB_GSO_TCP_FIXEDID describes the innermost header
+and SKB_GSO_TCP_FIXEDID_OUTER the outermost header. Any combination of these
+two GSO types is allowed. A header added in front of a packet gets incrementing
+IDs. A header between the outermost and the innermost one has no flag of its
+own; software segmentation uses SKB_GSO_TCP_FIXEDID for it.
 
 If a device has NETIF_F_TSO_MANGLEID set then the IP ID can be ignored when
 performing TSO and we will either increment the IP ID for all frames, or leave
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 1b5118d152185..4c4ef0a25c368 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -1180,12 +1180,8 @@ static void mlx5e_shampo_update_ipv4_tcp_hdr(struct mlx5e_rq *rq, struct iphdr *
 	tcp->check = ~tcp_v4_check(skb->len - tcp_off, ipv4->saddr,
 				   ipv4->daddr, 0);
 	skb_shinfo(skb)->gso_type |= SKB_GSO_TCPV4;
-	if (ntohs(ipv4->id) == rq->hw_gro_data->second_ip_id) {
-		bool encap = rq->hw_gro_data->fk.control.flags & FLOW_DIS_ENCAPSULATION;
-
-		skb_shinfo(skb)->gso_type |= encap ? SKB_GSO_TCP_FIXEDID_INNER :
-						     SKB_GSO_TCP_FIXEDID;
-	}
+	if (ntohs(ipv4->id) == rq->hw_gro_data->second_ip_id)
+		skb_shinfo(skb)->gso_type |= SKB_GSO_TCP_FIXEDID;
 
 	skb->csum_start = (unsigned char *)tcp - skb->head;
 	skb->csum_offset = offsetof(struct tcphdr, check);
diff --git a/drivers/net/ethernet/sfc/ef100_tx.c b/drivers/net/ethernet/sfc/ef100_tx.c
index 03005757c060d..162cfa54f2d04 100644
--- a/drivers/net/ethernet/sfc/ef100_tx.c
+++ b/drivers/net/ethernet/sfc/ef100_tx.c
@@ -201,16 +201,10 @@ static void ef100_make_tso_desc(struct efx_nic *efx,
 	bool outer_csum;
 	u32 paylen;
 
-	if (encap) {
-		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID_INNER)
-			mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
-		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
-			mangleid_outer = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
-	} else {
-		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
-			mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
+	if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
+		mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
+	if (!encap || (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID_OUTER))
 		mangleid_outer = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
-	}
 
 	if (efx->net_dev->features & NETIF_F_HW_VLAN_CTAG_TX)
 		vlan_enable = skb_vlan_tag_present(skb);
diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 59e22c528b0ed..4000f1ad0821d 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -644,6 +644,14 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
 		/* For IPv4 additionally adjust the nested csum. */
 		csum_replace2(&iph->check, old_len, iph->tot_len);
 		ip_send_check(iph);
+
+		/*
+		 * Segmentation gives a header between the outermost and the
+		 * innermost one the IDs of SKB_GSO_TCP_FIXEDID: keep that for
+		 * the nested header now that it is outermost.
+		 */
+		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
+			skb_shinfo(skb)->gso_type |= SKB_GSO_TCP_FIXEDID_OUTER;
 	}
 
 	/* Adjust the nested UDP header len and checksum. */
diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index d2d1371abe31d..9a5d73c84c257 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5578,7 +5578,7 @@ static inline bool net_gso_ok(netdev_features_t features, int gso_type)
 {
 	netdev_features_t feature;
 
-	if (gso_type & (SKB_GSO_TCP_FIXEDID | SKB_GSO_TCP_FIXEDID_INNER))
+	if (gso_type & (SKB_GSO_TCP_FIXEDID | SKB_GSO_TCP_FIXEDID_OUTER))
 		gso_type |= __SKB_GSO_TCP_FIXEDID;
 
 	feature = ((netdev_features_t)gso_type << NETIF_F_GSO_SHIFT) & NETIF_F_GSO_MASK;
diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14e..b43a96c532b3a 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -724,9 +724,22 @@ enum {
 
 	/* These indirectly map onto the same netdev feature.
 	 * If NETIF_F_TSO_MANGLEID is set it may mangle both inner and outer IDs.
+	 * SKB_GSO_TCP_FIXEDID describes the innermost IPv4 header and
+	 * SKB_GSO_TCP_FIXEDID_OUTER the outermost one. Adding a header in
+	 * iptunnel_handle_offloads() or with BPF LWT clears the outer flag, and
+	 * so does removing one in iptunnel_pull_offloads() or in
+	 * bpf_skb_adjust_room() with BPF_ADJ_ROOM_MAC and a
+	 * BPF_F_ADJ_ROOM_DECAP_L4_* or BPF_F_ADJ_ROOM_DECAP_IPXIP* flag;
+	 * with BPF_ADJ_ROOM_NET, which keeps the outer header, that moves it
+	 * to SKB_GSO_TCP_FIXEDID once the packet is no longer encapsulated.
+	 * xfrm_output() sets it from the inner flag for ESP transport mode
+	 * offload, which keeps the header.
+	 * Software segmentation uses SKB_GSO_TCP_FIXEDID for any header in
+	 * between, and geneve keeps that for the nested header that its GRO
+	 * hint decapsulation leaves outermost.
 	 */
 	SKB_GSO_TCP_FIXEDID = 1 << 30,
-	SKB_GSO_TCP_FIXEDID_INNER = 1 << 31,
+	SKB_GSO_TCP_FIXEDID_OUTER = 1 << 31,
 };
 
 #if BITS_PER_LONG > 32
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 87046ba50d45b..9881fcf57b6c1 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -667,6 +667,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
 			return err;
 		skb_shinfo(skb)->gso_type &= ~(NETIF_F_GSO_ENCAP_ALL >>
 					       NETIF_F_GSO_SHIFT);
+		skb_shinfo(skb)->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
 	}
 
 	skb->encapsulation = 0;
diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 6840ca5b923bf..701cc4d006479 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -3120,6 +3120,16 @@ union bpf_attr {
  *		removed from the packet. This handles cases where all tunnel
  *		layers have been decapsulated.
  *
+ *		SKB_GSO_TCP_FIXEDID_OUTER describes the outer IPv4 header.
+ *		**BPF_F_ADJ_ROOM_DECAP_L4_GRE**,
+ *		**BPF_F_ADJ_ROOM_DECAP_L4_UDP**,
+ *		**BPF_F_ADJ_ROOM_DECAP_IPXIP4** and
+ *		**BPF_F_ADJ_ROOM_DECAP_IPXIP6** clear it with
+ *		**BPF_ADJ_ROOM_MAC**, which removes that header.
+ *		**BPF_ADJ_ROOM_NET** keeps it, and once skb->encapsulation is
+ *		cleared it moves to SKB_GSO_TCP_FIXEDID, which then describes
+ *		the outer header.
+ *
  * 		A call to this helper is susceptible to change the underlying
  * 		packet buffer. Therefore, at load time, all checks on pointers
  * 		previously done by the verifier are invalidated and must be
diff --git a/net/core/filter.c b/net/core/filter.c
index 0b53d44f6f26d..1d9b271cc3a01 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3793,7 +3793,7 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
 }
 
 static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
-			      u64 flags)
+			      u32 mode, u64 flags)
 {
 	bool decap = flags & BPF_F_ADJ_ROOM_DECAP_L3_MASK;
 	int ret;
@@ -3866,14 +3866,34 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
 		/* Clear encapsulation flag only when no tunnel GSO flags remain */
 		if (flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
 			     BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) {
+			bool outer_fixedid = shinfo->gso_type &
+					     SKB_GSO_TCP_FIXEDID_OUTER;
+
+			/*
+			 * The outer flag describes the outer header, which
+			 * only BPF_ADJ_ROOM_MAC removes. BPF_ADJ_ROOM_NET keeps
+			 * it, and it is the header SKB_GSO_TCP_FIXEDID
+			 * describes once the packet is no longer encapsulated.
+			 */
+			if (mode == BPF_ADJ_ROOM_MAC)
+				shinfo->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
 			if (!(shinfo->gso_type & (SKB_GSO_UDP_TUNNEL |
 						  SKB_GSO_UDP_TUNNEL_CSUM |
 						  SKB_GSO_GRE |
 						  SKB_GSO_GRE_CSUM |
 						  SKB_GSO_IPXIP4 |
 						  SKB_GSO_IPXIP6 |
-						  SKB_GSO_ESP)))
+						  SKB_GSO_ESP))) {
 				bpf_skb_clear_encap(skb, off);
+				if (mode == BPF_ADJ_ROOM_NET) {
+					shinfo->gso_type &=
+						~(SKB_GSO_TCP_FIXEDID |
+						  SKB_GSO_TCP_FIXEDID_OUTER);
+					if (outer_fixedid)
+						shinfo->gso_type |=
+							SKB_GSO_TCP_FIXEDID;
+				}
+			}
 		}
 
 		/* Header must be checked, and gso_segs recomputed. */
@@ -4024,7 +4044,7 @@ BPF_CALL_4(bpf_skb_adjust_room, struct sk_buff *, skb, s32, len_diff,
 			 !skb_is_gso(skb))))
 		return -ENOTSUPP;
 
-	ret = shrink ? bpf_skb_net_shrink(skb, off, len_diff_abs, flags) :
+	ret = shrink ? bpf_skb_net_shrink(skb, off, len_diff_abs, mode, flags) :
 		       bpf_skb_net_grow(skb, off, len_diff_abs, flags);
 	if (!ret && !(flags & BPF_F_ADJ_ROOM_NO_CSUM_RESET))
 		__skb_reset_checksum_unnecessary(skb);
diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index 484cd3b53dead..a7d6fda69f60a 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -585,6 +585,8 @@ static int handle_gso_type(struct sk_buff *skb, unsigned int gso_type,
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
 
 	gso_type |= SKB_GSO_DODGY;
+	/* The outer flag described the header below the new one. */
+	shinfo->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
 	shinfo->gso_type |= gso_type;
 	skb_decrease_gso_size(shinfo, encap_len);
 	shinfo->gso_segs = 0;
diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40f..c4541c924aafe 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -1404,10 +1404,13 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 
 	segs = ERR_PTR(-EPROTONOSUPPORT);
 
-	fixedid = !!(skb_shinfo(skb)->gso_type & (SKB_GSO_TCP_FIXEDID << encap));
-
-	if (!skb->encapsulation || encap)
+	if (!skb->encapsulation || encap) {
 		udpfrag = !!(skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
+		fixedid = !!(skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID);
+	} else {
+		fixedid = !!(skb_shinfo(skb)->gso_type &
+			     SKB_GSO_TCP_FIXEDID_OUTER);
+	}
 
 	ops = rcu_dereference(inet_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment)) {
diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index 6c2855adff289..dbf6bbf251143 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -193,6 +193,8 @@ int iptunnel_handle_offloads(struct sk_buff *skb,
 		err = skb_header_unclone(skb, GFP_ATOMIC);
 		if (unlikely(err))
 			return err;
+		/* The outer flag described the header below the new one. */
+		skb_shinfo(skb)->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
 		skb_shinfo(skb)->gso_type |= gso_type_mask;
 		return 0;
 	}
diff --git a/net/ipv4/tcp_offload.c b/net/ipv4/tcp_offload.c
index 7691be01da4d2..93ea20b90550e 100644
--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -463,6 +463,8 @@ INDIRECT_CALLABLE_SCOPE int tcp4_gro_complete(struct sk_buff *skb, int thoff)
 {
 	const u16 offset = NAPI_GRO_CB(skb)->network_offsets[skb->encapsulation];
 	const struct iphdr *iph = (struct iphdr *)(skb->data + offset);
+	const u8 fixedid = NAPI_GRO_CB(skb)->ip_fixedid;
+	const u8 encap = skb->encapsulation;
 	struct tcphdr *th = tcp_hdr(skb);
 
 	if (unlikely(NAPI_GRO_CB(skb)->is_flist)) {
@@ -477,9 +479,10 @@ INDIRECT_CALLABLE_SCOPE int tcp4_gro_complete(struct sk_buff *skb, int thoff)
 	th->check = ~tcp_v4_check(skb->len - thoff, iph->saddr,
 				  iph->daddr, 0);
 
-	BUILD_BUG_ON(SKB_GSO_TCP_FIXEDID << 1 != SKB_GSO_TCP_FIXEDID_INNER);
+	/* Bit 0 of ip_fixedid is the outermost header, bit 1 the inner one. */
 	skb_shinfo(skb)->gso_type |= SKB_GSO_TCPV4 |
-			(NAPI_GRO_CB(skb)->ip_fixedid * SKB_GSO_TCP_FIXEDID);
+		(((fixedid >> encap) & 1) * SKB_GSO_TCP_FIXEDID) |
+		((fixedid & encap) * SKB_GSO_TCP_FIXEDID_OUTER);
 
 	tcp_gro_complete(skb);
 	return 0;
diff --git a/net/ipv6/tcpv6_offload.c b/net/ipv6/tcpv6_offload.c
index 71feb92aeac28..f232d5b38bbf2 100644
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -96,7 +96,10 @@ static __always_inline int tcp6_gro_complete(struct sk_buff *skb, int thoff)
 
 	th->check = ~tcp_v6_check(skb->len - thoff, &iph->saddr,
 				  &iph->daddr, 0);
-	skb_shinfo(skb)->gso_type |= SKB_GSO_TCPV6;
+	/* Only an IPv4 outer header sets bit 0 of ip_fixedid. */
+	skb_shinfo(skb)->gso_type |= SKB_GSO_TCPV6 |
+		((NAPI_GRO_CB(skb)->ip_fixedid & skb->encapsulation) *
+		 SKB_GSO_TCP_FIXEDID_OUTER);
 
 	tcp_gro_complete(skb);
 	return 0;
diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 318a4873bbe65..2f5618112624b 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -795,6 +795,7 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	secpath_reset(skb);
 
 	if (xfrm_dev_offload_ok(skb, x)) {
+		bool encap = skb->encapsulation;
 		struct sec_path *sp;
 
 		sp = secpath_set(skb);
@@ -808,6 +809,15 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		sp->xvec[sp->len++] = x;
 		xfrm_state_hold(x);
 
+		/*
+		 * inner_protocol is only valid on an encapsulated skb: a tunnel
+		 * that decapsulated the packet leaves it set, and so does
+		 * iptunnel_handle_offloads() on a packet without offloads.
+		 * Clear it, so that the tunnel and transport mode outputs
+		 * record this packet's inner headers.
+		 */
+		if (!encap)
+			skb->inner_protocol = 0;
 		xfrm_get_inner_ipproto(skb, x);
 		skb->encapsulation = 1;
 
@@ -819,6 +829,15 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			err = skb_header_unclone(skb, GFP_ATOMIC);
 			if (err)
 				goto error;
+			/*
+			 * Transport mode keeps the IPv4 header and its ID, so
+			 * the header that SKB_GSO_TCP_FIXEDID describes is the
+			 * outer one as well.
+			 */
+			if (!encap && x->props.mode == XFRM_MODE_TRANSPORT &&
+			    (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID))
+				skb_shinfo(skb)->gso_type |=
+					SKB_GSO_TCP_FIXEDID_OUTER;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 6840ca5b923bf..701cc4d006479 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -3120,6 +3120,16 @@ union bpf_attr {
  *		removed from the packet. This handles cases where all tunnel
  *		layers have been decapsulated.
  *
+ *		SKB_GSO_TCP_FIXEDID_OUTER describes the outer IPv4 header.
+ *		**BPF_F_ADJ_ROOM_DECAP_L4_GRE**,
+ *		**BPF_F_ADJ_ROOM_DECAP_L4_UDP**,
+ *		**BPF_F_ADJ_ROOM_DECAP_IPXIP4** and
+ *		**BPF_F_ADJ_ROOM_DECAP_IPXIP6** clear it with
+ *		**BPF_ADJ_ROOM_MAC**, which removes that header.
+ *		**BPF_ADJ_ROOM_NET** keeps it, and once skb->encapsulation is
+ *		cleared it moves to SKB_GSO_TCP_FIXEDID, which then describes
+ *		the outer header.
+ *
  * 		A call to this helper is susceptible to change the underlying
  * 		packet buffer. Therefore, at load time, all checks on pointers
  * 		previously done by the verifier are invalidated and must be
-- 
2.53.0

