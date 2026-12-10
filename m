Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935040;
	b=A807ryRODtFDGb9MjoJS1UqyxDjspGEPjYhKsKeGj4PYA60mXWf8v5TnV/inp8ALo45H
	 5aERlTs9OqQbsaPpi8Y+nINfqMD9Ok7k/h0y77K7b7Up7BZrq2S9WNOhMmdIJ9BmmGPMT
	 XLs+T0PWiP8s8bIyaag+ekl6K531Pgv7Zk6SrYGfodoWewygUZOqbD6CPXd8qD5G2lf9N
	 yIQxsYN+jndQsTb7f3kE6JAiBmOjWIIKJpsYWtWmmsC0wA8Bin6vNde1RvY99yBqobF6i
	 fgdQyKBclIHEmmkw6eewiOHhC6F5pM986GVbkRy9/gMuBmjwXuIkkceOJZalvdcZNqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935040;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vMMoJTQjB1QTdOrJd8QrutLByCa9j2N/8pMdxi4cVgU=;
	b=GPB9cX2q9ecvLArbEe7KHPRexuGtChRw+ta/Ss5pA86hxRpiYtiAf6mM6gCcCisIHAG7
	 z6GeF09MgTFVBoww+JBt+kNrf0E9wrczZUAYJZ7nAbno5wP1wD+9iHaTiz9yChZaAwwCZ
	 cXCDBSFA1xPZM3BoAu1YZJSpzO8Bo8rz+idVwwW8jq9Ky8iF8+bltgI/e3XuhHzbwn2Db
	 7EAdktk1PEL34HC60dGwqzCbJPkN8kRsZ0U3/iPcFWQVk4bvh5GCjFxMWUpllIS8v+rZ4
	 QXcAIa8F4IdNfIpIK3UR72LKMvlCuSR+KDyO1dfz5glg9WN+4J4XAAMXyUYr3xNpNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAVOd5HY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21E9606A331;
	Thu, 10 Dec 2026 20:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAVOd5HY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C4C1F00A06;
	Thu, 10 Dec 2026 20:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935040;
	bh=vMMoJTQjB1QTdOrJd8QrutLByCa9j2N/8pMdxi4cVgU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LAVOd5HYo+F4gnrj3hfKRaHXibTbdnDtzUP6XH52qmSIFpl0KCilMUQ/uiW0tO1IX
	 yOg2RAxZFQU47nttSyNicNKjkKJzshfntP5759jbENf+RcuXnRssTBu5D+5L3WWdBu
	 8SAnZDuhr9Pwwhj2inrKKS4R/bw19J41nd9Asu6RYWwhc/HT9jmfRfZAh3GFP0DWCk
	 NtviaMhXUgsVVcqIMncTP8MmhlW4CF3/chQk/iOE5ULs1xNrVGHu4zCz+WD4xW7IQy
	 18rOH3pN7+HN+IHK9FuIXVvDg0X7JnOOI+tGAvlpgNCY61KLbYcC8ay6UJOx3012FL
	 V+ckztWdry+ew==
Subject: Re: [PATCH net-next V5 6/7] selftests: net: gro: Add PSP
 encapsulation and encryption
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, alazar@nvidia.com,
 bjorn@kernel.org, borisp@nvidia.com, cjubran@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rdma@vger.kernel.org, maciej.fijalkowski@intel.com, mbloch@nvidia.com,
 narcisav.kernel@gmail.com, petrm@nvidia.com, saeedm@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, horms@kernel.org,
 sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com, witu@nvidia.com
Date: Thu, 10 Dec 2026 20:37:18 +0000
Message-ID: <179693503809.3148.15635168590361440261@kernel.org>
In-Reply-To: <20261207203614.1309090-7-tariqt@nvidia.com>
References: <20261207203614.1309090-7-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] For ip_csum in PSP mode, psp_encapsulate() puts a deliberately
  corrupted checksum back into the outer IPv4 header (`bool bad_csum =…
- [Low] psp_encapsulate() in tools/testing/selftests/net/lib/gro.c
  derives the outer PSP UDP source port as `sport ^ dport`.
- [Low] In PSP mode, the IP fragment test cases produce frames whose
  layout no real PSP sender (including the kernel's own…
- [Low] The new psp_* block in the gro.c header comment says that with
  --psp-assoc 'the receiver sees plain frames and all cases above apply…

--

selftests: net: gro: Add PSP encapsulation and encryption

This adds a PSP mode to the gro selftest. Each transmitted frame is wrapped
in PSP transport mode and encrypted in software with OpenSSL, and the
receiving NIC is expected to decrypt and decapsulate it. It also adds the
PSP-only cases psp_spi_diff, psp_ver_diff and psp_mixed, and makes gro link
against libcrypto.

> diff --git a/tools/testing/selftests/net/lib/gro.c b/tools/testing/selftests/net/lib/gro.c
> index 5aaf7a897b0bf..1bf4015d60306 100644
> --- a/tools/testing/selftests/net/lib/gro.c
> +++ b/tools/testing/selftests/net/lib/gro.c
> @@ -56,6 +56,18 @@
>   *  Boring cases used to test coalescing machinery itself and stats
>   *  more than protocol behavior.
>   *
> + * psp_*:
> + *  PSP transport mode encap, enabled with one or more --psp-assoc
> + *  version,spi,key. The sender wraps and encrypts every frame in software;
> + *  the receiving NIC decrypts and decapsulates, so the receiver sees plain
> + *  frames and all cases above apply unchanged. Both sides must be given the

[Severity: Low]
Is "all cases above apply unchanged" accurate? main() rejects --psp-assoc
together with ipip, ip6ip6 and PPPoE:

	if (psp_enabled && (ipip || ip6ip6 || pppoe))
		error(1, 0, "--psp-assoc doesn't support ipip/ip6ip6/PPPoE");

That means the ipip/ip6ip6 variants and pppoe_sid can't run in PSP mode.

The ip_v6ext_* cases from the ip_* list are also excluded later, in
"selftests: drv-net: Add PSP HW GRO conformance tests" ("PSP doesn't
support IPv6 extension headers").

Also, psp_encapsulate() copies the original IP protocol/nexthdr into
psph->nexthdr. psp_write_headers() in net/psp/psp_main.c always writes
psph->nexthdr = IPPROTO_TCP.

The comment is still unchanged at the end of the series. Could it list the
cases that don't apply under PSP?

> + *  same --psp-assoc arguments: the receiver derives the expected MSS from the
> + *  PSP encapsulation overhead (see calc_mss()).

[ ... ]

> @@ -421,6 +476,228 @@ static void fill_transportlayer(void *buf, int seq_offset, int ack_offset,

[ ... ]

> +static char *psp_encapsulate(const char *pkt, int *lenp)
> +{

[ ... ]

> +	l4_off = ETH_HLEN + ip_hlen;
> +	l4_len = len - l4_off;
> +	if (l4_len < 4)
> +		error(1, 0, "psp: no room for an L4 header");
> +
> +	/* Take the ports from the TCP header, after any fragment header. */
> +	port_off = l4_off;
> +	if (nexthdr == IPPROTO_FRAGMENT)
> +		port_off += sizeof(struct ip6_frag);
> +	if (len - port_off < 4)
> +		error(1, 0, "psp: no room for L4 ports");
> +
> +	sport = *(__be16 *)(psp_scratch + port_off);
> +	dport = *(__be16 *)(psp_scratch + port_off + sizeof(sport));
> +
> +	memmove(psp_scratch + l4_off + PSP_UDP_LEN + PSP_HDR_LEN,
> +		psp_scratch + l4_off, l4_len);
> +
> +	udph = (struct udphdr *)(psp_scratch + l4_off);
> +	udph->source = sport ^ dport;

[Severity: Low]
Does this read the wrong bytes for ip_v6ext_same and ip_v6ext_diff? Only
IPPROTO_FRAGMENT is skipped, but add_ipv6_exthdr() puts an IPPROTO_DSTOPTS
header at tcp_offset:

	exthdr->hdrlen = 0;
	exthdr->nexthdr = IPPROTO_TCP;
	memcpy(exthdr_payload_start, ext_payload, MIN_EXTHDR_SIZE - sizeof(*exthdr));

With ip6h->nexthdr == IPPROTO_DSTOPTS, port_off points at the DSTOPTS
header. sport becomes {0x06, 0x00}. dport becomes the first two
ext_payload bytes: {0x00, 0x00} for EXT_PAYLOAD_1 and {0x11, 0x11} for
EXT_PAYLOAD_2.

In ip_v6ext_diff, the two data frames of one TCP flow therefore get
different outer UDP source ports. In both ext tests the data frames also
differ from the FIN frame, which has no ext header and gets SPORT ^ DPORT.

The NIC hashes on the outer UDP 4-tuple. Can these frames land on
different RX queues and make the coalescing results meaningless?

The later patch "selftests: drv-net: Add PSP HW GRO conformance tests"
drops ip_v6ext_same/ip_v6ext_diff from the PSP variants and blames header
ordering (IPv6|PSP|IPv6ext|...). ip_frag6 has the same ordering and is
kept. The visible difference is that ip_frag6 gets the correct ports.

Could the exclusion be hiding this? gro.c also still accepts these test
names together with --psp-assoc.

> +	udph->dest = htons(PSP_UDP_PORT);
> +	udph->len = htons(PSP_UDP_LEN + PSP_HDR_LEN + l4_len + PSP_ICV_LEN);
> +	udph->check = 0;
> +
> +	psph = (struct psphdr *)(udph + 1);
> +	psph->nexthdr = nexthdr;

[Severity: Low]
What wire layout do the fragment cases produce in PSP mode?

For ip_frag6, nexthdr is IPPROTO_FRAGMENT. The Fragment header ends up
inside the encrypted PSP payload, and the outer packet is an unfragmented
UDP datagram.

For ip_frag4, send_fragment4() sets:

	iph->frag_off = htons(0x6000); // DF = 1, MF = 1

psp_encapsulate() only updates tot_len, protocol and check. The outer IPv4
header keeps MF=1, with UDP dport 1000, the PSP header and the ICV behind
it. The NIC would have to match and decrypt a non-final IP fragment. The
mlx5 RX rule in setup_fte_udp_psp() matches only ip_protocol and the UDP
dport.

Neither layout matches what psp_write_headers() produces. If a device
doesn't decrypt/decap these frames, the receiver gets UDP ciphertext, and
the test fails for reasons unrelated to GRO. psp_gro.py, added later in
the series, runs both ip_frag4 and ip_frag6 under PSP.

Should main() reject these combinations the way it rejects
ipip/ip6ip6/PPPoE? Or should the expected device behaviour be documented?

> +	psph->hdrlen = PSP_HDRLEN_NOOPT;

[ ... ]

> +	if (proto == PF_INET) {
> +		struct iphdr *iph = (struct iphdr *)(psp_scratch + ETH_HLEN);
> +		bool bad_csum = checksum_fold(iph, ip_hlen, 0) != 0;
> +
> +		iph->tot_len = htons(ntohs(iph->tot_len) + PSP_ENCAP_LEN);
> +		iph->protocol = IPPROTO_UDP;
> +		iph->check = 0;
> +		iph->check = checksum_fold(iph, ip_hlen, 0);
> +		/* Reapply csum corruption if needed. */
> +		if (bad_csum)
> +			iph->check--;

[Severity: Medium]
Does the checksum corruption still reach the GRO engine for ip_csum? It is
reapplied to the outer IPv4 header, and that is the header the receiver's
decap rewrites.

mlx5e_psp_offload_handle_rx_skb() calls the SW decap fallback,
psp_dev_rcv(), when HW did not decap. psp_dev_rcv() always regenerates the
checksum:

net/psp/psp_main.c:psp_dev_rcv() {
    ...
		iph->tot_len = htons(ntohs(iph->tot_len) - encap);
		iph->check = 0;
		iph->check = ip_fast_csum((u8 *)iph, iph->ihl);
    ...
}

The commit "net/mlx5e: psp: Decapsulate RX PSP packets in HW" also says
the HW decap rule "recomputes IP checksum".

This seems to contradict the commit message:

  "the frames seen on the receiver on its AF_PACKET socket are identical
  to the non-PSP ones and every geometry assertion in this file applies
  unchanged"

For ip_csum, the receiver expects 3 separate PAYLOAD_LEN frames.
psp_gro.py runs v{0..3}_ipv4_ip_csum in hw mode, because only ip_v6ext_*
are filtered.

If the device's HW GRO doesn't keep the pre-decap checksum status, the
frames coalesce. The receiver then exits with EXIT_OVER_COALESCE, which is
reported as "GRO over-coalesced".

If the device instead refuses to decap the bad-checksum frame and falls
back to SW decap, the test passes because of the decap mismatch, not the
checksum check.

Is ip_csum meaningful in PSP mode, or should it be excluded there?

> +	} else {
> +		struct ipv6hdr *ip6h =
> +			(struct ipv6hdr *)(psp_scratch + ETH_HLEN);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203614.1309090-1-tariqt%40nvidia.com
