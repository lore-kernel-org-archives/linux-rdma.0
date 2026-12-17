Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465721;
	b=kok1RuTavfiVCisPoUewyXckkGnkYOosSTNYLYeOFaAQpUdq6RR77e2Am7u5QtRxP4Pb
	 s1lMxQANxPpIRAfTDuJUFemjLjBSJO5l2mHeQIvNwERjH+2ksA+FIow7xVdeZNI75jZI2
	 iZV4oZH2WbRG2giV35T3V/X/zmU2/nPgObw7e+cLvx6xjRUHC3WfcT17C37GEBNjRaujw
	 lHvPcusaczTkqOmmDD7bLMu32/1Z939Pxxl842qfKrWLQ5H4lRA+mcOUtD6foO/8YVGEe
	 LnfZ4KtDfBwVLWT0mAFqxU7M3LxIvvnFUhRwC2nidloWpQyMRaQxZd9ffWku+XeLYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465721;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=z3PchKrMIoySQ8lg0492w/EMKqe+3W6OH52gXg9Ui9k=;
	b=L44vsvRosKo7N+1C4Tg7igZ3hhY+1Hfn84QnkzFfPg2PH9O2M7TWXY52s+xsjapdB6H4
	 Ypc/FtNVkoRDNEOcjIF6ug9mZ43l1jdVMZsDlSOyvVUrTVsCc2ZTafc47jJ/hOgjyMCDM
	 mJxYO/6tQlW5FbrBQhRYuzZxqSSHlQFKm7kS9QZGmCdwliA7gl4vbPlbu6wu47n7IQvAa
	 3dQpTXruA9qt1wVxkDcHkLqtmdW1SB7JxL43qW1+xidvruLf5EpQI4msv5E7Jor/w4EtS
	 7dRbsch4+tJX730Wd0/7/1Mx3Ki8xYt9GJNj7Yzk7kILptAhTd6jgTkT/a7hkjJq1pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRV3b6+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819CE606A32E;
	Thu, 17 Dec 2026 00:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRV3b6+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF8C1F01564;
	Thu, 17 Dec 2026 00:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465721;
	bh=z3PchKrMIoySQ8lg0492w/EMKqe+3W6OH52gXg9Ui9k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JRV3b6+M/JHpHYidTPC8DB/LCPKih51vVbjwrVIWk9CuM/QFIqnZL2fqE4v8k6/bH
	 GCpD5M739asGlN9kgLCyNqP5qXTiR66ifDGd1bcACpMPSMRy4SvEp4PupKW9tfGOvl
	 h9l1aK0zXlr4I5TuvoopLI5+BH1plENElw98wSNtMNnZpaKgTA2e1cHDAbXIRxJcQD
	 o7cr4X3vtYRLljVOnAhZquTww2gbUqgF7kXlUFoworI/adynsuqPdDJ1wkV5sk2b49
	 vso05qXCBncxvaUro2TkA0X/xXg3/oIXfkcQJcJECNBjXE3ZhvhwhfuTZ3puUWZhCZ
	 m7DL3UYBoZQig==
Subject: Re: [PATCH net-next v5 2/6] net: flow_dissector: add a GTP-U TEID key
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 00:01:59 +0000
Message-ID: <179746571930.3147.11158875256040973287@kernel.org>
In-Reply-To: <20261214180145.1290933-3-acassen@corp.free.fr>
References: <20261214180145.1290933-3-acassen@corp.free.fr>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: flow_dissector: missing UDP length check in
  __skb_flow_dissect_gtpu()

--

> diff --git a/net/core/flow_dissector.c b/net/core/flow_dissector.c
> --- a/net/core/flow_dissector.c
> +++ b/net/core/flow_dissector.c
> @@ -273,6 +275,32 @@ static void __skb_flow_dissect_l2tpv3(const struct sk_buff *skb,
>  	key_l2tpv3->session_id = hdr->session_id;
>  }
>  
> +static void __skb_flow_dissect_gtpu(const struct sk_buff *skb,
> +				    struct flow_dissector *flow_dissector,
> +				    void *target_container, const void *data,
> +				    int nhoff, int hlen)
> +{
> +	struct flow_dissector_key_gtpu *key_gtpu;
> +	struct {
> +		struct udphdr udp;
> +		struct gtp1_header gtp;
> +	} *hdr, _hdr;
> +
> +	if (!dissector_uses_key(flow_dissector, FLOW_DISSECTOR_KEY_GTPU))
> +		return;
> +
> +	hdr = __skb_header_pointer(skb, nhoff, sizeof(_hdr), data, hlen, &_hdr);
> +	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT) ||
> +	    (hdr->gtp.flags >> 5) != GTP_V1)
> +		return;
> +
> +	key_gtpu = skb_flow_dissector_target(flow_dissector,
> +					     FLOW_DISSECTOR_KEY_GTPU,
> +					     target_container);
> +
> +	key_gtpu->teid = hdr->gtp.tid;
> +}
> +
>  void skb_flow_dissect_meta(const struct sk_buff *skb,
>  			   struct flow_dissector *flow_dissector,
>  			   void *target_container)

[Severity: Medium]
__skb_flow_dissect_gtpu() pulls 16 bytes, the UDP header plus the
mandatory part of the GTPv1 header, but never looks at hdr->udp.len.
Can a truncated datagram be classified here using bytes that are not
part of it?

On TC ingress, flower runs the dissector from sch_handle_ingress().
That happens before ip_rcv_core() trims the skb to iph->tot_len, and
before __udp4_lib_rcv() or __udp6_lib_rcv() trim it to the UDP
length. __skb_flow_dissect() does not clamp hlen to the IP length
either.

Take a UDP datagram to port 2152 with a length between 8 and 15, sent
in a minimum size 60 byte Ethernet frame. It still has enough bytes
after nhoff for __skb_header_pointer() to succeed. The GTP flags and
TEID are then read from the Ethernet padding, or from trailing bytes
past the datagram, and key_gtpu->teid is filled from them.

__skb_header_pointer() keeps the read inside the skb, so this is not a
memory safety problem. It does mean flower can match a TEID that the
GTP driver would never see, since gtp1u_udp_encap_recv() only gets the
trimmed datagram. __skb_flow_dissect_tcp() already refuses a header
whose doff is smaller than struct tcphdr.

Would checking ntohs(hdr->udp.len) >= sizeof(_hdr) be enough here?
A UDP length of 0 is valid for IPv6 jumbograms, which
__udp6_lib_rcv() handles through inet6_is_jumbogram(). That case
probably wants to fall back to the remaining packet length rather than
be ignored. How would you like to handle it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214180145.1290933-1-acassen%40corp.free.fr
