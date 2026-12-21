Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856760;
	b=Emh/LaZ5k4aidmMGP3jl7lVMXvvKxfOzuYHzfXyr8aO0PGp/iRghXFf0eofULTf2ezJS
	 Jt2EBDoUE8HWEs7EBe6+ffZwPo12hUBzC0Owm6+cI7hqRzfxV8ne8ZDpfc77R+VagP8XO
	 naQ5w/wCXFEUffs5F//RL83lXol+3M84FzTVPiXzgU56+j29RIbwT35QVF/lpQb3ohptp
	 al58cGxDXRr1WCF/enSzO71eErfL4SkxHOyj2ezHgaTIEauxq8j3Ckyq3q0WsHAQnHe28
	 aj+k08fTx0zsKFe1mwOFQ26u35Y2y+gNMvMZ6uY9sijgwNtA+HImsVed84R2ShH1aYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856760;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GHp5yTMdRFc8JnFK6iCmN+uyK5bwBvflJ+m+DmpwYbo=;
	b=MTea+e8kn78N7pygRqKhO/3qazMayCFCBefKrrOFy/DLmw+7ZYqIkoFVDlyS6F8IqlWF
	 S0WXrmJs7+Sp3o5Wfhig1YcdonnRkt2OPp5EG0YHrrjgBgHOPiP1J8ojL5m3mm4Rh+pr+
	 sv/n92Ds5vpR2XKLVmjm9ZEf/0EsYJN1M3LzUkXmxewF+Q27e+33aXWlRo9/cMOfpe8FY
	 rJRjYgVXQCtKLIPCyB1YhPh2raG086Xm4yMzIK08HI5ewBYpZYFf3qDfiFq8WWRN/rzmF
	 YqvNixuIZ2nhpgqGMbVMp3OhNnHmHdTheDH8jlaL5yxPpXJzsF8dyUZCbv1gUNSeEMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2KOdB1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF824606A337;
	Mon, 21 Dec 2026 12:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2KOdB1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FFC71F000D9;
	Mon, 21 Dec 2026 12:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856760;
	bh=GHp5yTMdRFc8JnFK6iCmN+uyK5bwBvflJ+m+DmpwYbo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A2KOdB1+v7MsW/4qsT5pYrEh4oO+FMONnKMMAvAFLWzBklohsjfmrzdKzVr36LAw7
	 1JNGbPA+I1a4tOHgse+EntR0LmxNozWm34sgA4LaiKx6G+Zg6LlppILhjwT6MWSIzd
	 ErAvxEni46epXSB8/aP4j4GIEZqAC+xpvB1R5EXszv9PLaKCnb2a8OFJiT/FNI1j+P
	 hiDLJ52ZBPFtRHo6DavJbDeaF0DJR7dXHlcEvQhuqIq6Iz3/ZIkYz2Q2i8jDbZXlgc
	 MqrfsWkI+O6Q2cn7vR72yBlIvwpQxK3fXRbmZ7/PR03YNO/yycyyc+lB0Vj2Rz3GOM
	 UdjyVY3ZQjX4A==
Subject: Re: [PATCH net-next v6 3/7] net: flow_dissector: add a GTP-U TEID key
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
Date: Mon, 21 Dec 2026 12:39:18 +0000
Message-ID: <179785675870.3147.2038892607663294870@kernel.org>
In-Reply-To: <20261217100953.1155893-4-acassen@corp.free.fr>
References: <20261217100953.1155893-4-acassen@corp.free.fr>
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

- [Medium] __skb_flow_dissect_gtpu() in net/core/flow_dissector.c fills
  the GTP-U key (TEID and version) for any UDP packet sent to…

--

net: flow_dissector: add a GTP-U TEID key

This patch adds a FLOW_DISSECTOR_KEY_GTPU key that holds the GTP-U TEID
and the GTP version. The key is filled from the header that follows a UDP
header with destination port 2152. It also adds flow_rule_match_gtpu()
for drivers.

> diff --git a/net/core/flow_dissector.c b/net/core/flow_dissector.c
> index 1be6c739e3c71..d9bd9b071b108 100644
> --- a/net/core/flow_dissector.c
> +++ b/net/core/flow_dissector.c

[ ... ]

> @@ -273,6 +274,32 @@ static void __skb_flow_dissect_l2tpv3(const struct sk_buff *skb,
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
> +	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT))
> +		return;
> +
> +	key_gtpu = skb_flow_dissector_target(flow_dissector,
> +					     FLOW_DISSECTOR_KEY_GTPU,
> +					     target_container);
> +
> +	key_gtpu->teid = hdr->gtp.tid;
> +	key_gtpu->version = hdr->gtp.flags >> 5;

[Severity: Medium]

Can this fill key_gtpu->teid and key_gtpu->version from bytes outside the
UDP datagram?

Only skb->len limits the 16 byte read in __skb_flow_dissect_gtpu(). The
code never compares it with ntohs(hdr->udp.len). The IPv4 branch of
__skb_flow_dissect() does not look at iph->tot_len either.

Some paths run before ip_rcv() trims the skb, such as tc ingress. Take a
well-formed UDP datagram to port 2152 with 0 to 7 bytes of payload. On
those paths, its GTP-U fields would come from Ethernet padding or from
trailing bytes the sender chose:

fl_classify()
  skb_flow_dissect()
    __skb_flow_dissect()
      case IPPROTO_UDP:
        __skb_flow_dissect_gtpu()

For example, take a frame whose tot_len covers only the UDP header, with
0x30 xx xx xx <TEID> after it. That frame would give version 1 and any
TEID the sender wants. The version bits, the PT bit and the GTP length
field are not checked either.

Doesn't this contradict the kernel-doc added in include/net/flow_dissector.h:

 * @version: GTP version, zero without a GTP-U header

It also seems to contradict the commit message:

    It also holds the GTP version, zero when the packet has no GTP-U
    header. A classifier can then tell such a packet from a TEID of zero.

Later in the series, fl_set_key_gtpu() in cls_flower sets
key->gtpu.version = GTP_V1 with a full mask. That does not close the gap.
A short or non-GTP datagram whose trailing bytes look like a v1 header
would still match a gtpu_teid filter. The tc_flower selftest only covers
padding filled with zeros.

The note below the --- line says the TEID "can come from the padding, as
its ports already can". Is that comparison accurate?

A valid UDP datagram always holds its port bytes, because they are part
of the mandatory 8 byte UDP header. Ports come from padding only when the
IP header is malformed. The GTP-U bytes are UDP payload, and a valid
datagram does not have to contain them.

That note is also dropped when the patch is applied. The committed
kernel-doc would then keep a guarantee that the code does not provide.

Would it help to check ntohs(hdr->udp.len) >= sizeof(_hdr), or the IP
payload length, before filling the key?

> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217100953.1155893-1-acassen%40corp.free.fr
