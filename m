Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778037;
	b=44fOYDAYrCTXh13wB3jU6JAPVgm7jMcv5dMeVrK9ZUljINz7v5n01lnRu1Y9TqNY8AYD
	 mpuM1w2PGL+aaT4N9jdXO123HrgeINiVMDTaccqc95MAZAVEg4RZPlNcWMLyYyObsmKwZ
	 mUGj3/h+2LKlhkT5A/+naWsVnx3H3SidwM348D0F5GdRoTjZZC2ocG1wwYmfyAoC0RBD+
	 8dH9StTm9lJVGBYEBr+5gexNvtJVdzYLqDWZo39eVBAOu1EfcFUgrUNbmVV+WfvYZAC+z
	 k98c7PCNS57aiLnqexTMA4Sd1ByaIcceZULpAOfVsvDor3vFvp2TPy5mXwUnBqvCA6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778037;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Mifj/xlygWBMBpS1mi5NoDP3fv4JSXKgiHU9uZkJBOs=;
	b=gecRw0g0wgTsZcQwl+c+9jhWuv1cMgmzzuTQAKL8k8F2AIfn6T/pbK92m4jNQhxe1SGl
	 2pkWcV3E1FJ2ZP+ezqlxS4GLmaSWwYCked4kf3PEYt40vSySA/dclUkgUOiFiqAzbLbhS
	 /OGGWHgPbajKlRMSMCKoKGrj46ozt/vcZonULkM4u1Lx7BvpDvTDSlv6JJaw+sX4nvy4F
	 G6qlcX9dJdQISY/MS4Sq/D9HwS7EH4VEGRL0nHyQFhpyta45j9jAzOBYuoV1gXR6YEqKe
	 NF4upoZPIQR84fhRZF63QhYLMfYQAAPk+AOLJdD8JiNTs6DfApxi5J+Qkusic2UBtLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4xKysJV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3208C606A6BA;
	Wed,  9 Dec 2026 01:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4xKysJV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B90D1F00936;
	Wed,  9 Dec 2026 01:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778037;
	bh=Mifj/xlygWBMBpS1mi5NoDP3fv4JSXKgiHU9uZkJBOs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=E4xKysJVb0ZZi0oEON5bh2M5hLk2sTRw13EMxhFE7/vsqE1EN8vMy7uHb+mtgOfYc
	 16G0yGJ+hg/ByeLQM5XHpyDcBO69w+tlyBYH8iTcawulnNnSFfKE6uG2V19s8bezyq
	 xOH2rTqKklIabjvPiKfLqpfQXfZSo4L7b1Wwp7/A4VU1KRLoKe9NOhJ4V2O+reo0Zb
	 dJePHhaZ4CHIO142Itee9Qki22bGuPezJx2LhXERyclB48wZocMLrzjSTMxtbxyrR9
	 kthYQWA1/2xmR4W3FZC9Pg4ij7+bYiK4BqtirUAvYkzV2rfFH4DoYocGtstHFt8GKY
	 tf6mvPt4u1/8Q==
Subject: Re: [PATCH net-next v6 1/3] xfrm: unclone the header before the
 offload path sets SKB_GSO_ESP
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, dsahern@kernel.org, idosch@nvidia.com,
 ncardwell@google.com, kuniyu@google.com, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, andy.moreton@amd.com,
 alex.austin@amd.com, linux-net-drivers@amd.com, saeedm@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, alexei.starovoitov@gmail.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, izaiahsun@gmail.com,
 zirajs7@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, shuah@kernel.org, bpf@vger.kernel.org,
 ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 01:00:33 +0000
Message-ID: <179677803392.3148.17164928468226174562@kernel.org>
In-Reply-To: <20261206165742.2696132-2-julius@bairaktaris.de>
References: <20261206165742.2696132-2-julius@bairaktaris.de>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The commit message names the origin of the bug in prose ("The
  write goes back to commit d77e38e612a0 (\"xfrm: Add an IPsec hardware…
- [Low] xfrm: premature skb_header_unclone() before xfrm_output_gso()
  fallback

--

xfrm: unclone the header before the offload path sets SKB_GSO_ESP

This patch makes xfrm_output() call skb_header_unclone() on GSO packets
in the ESP crypto offload branch before SKB_GSO_ESP is ORed into the
shared info. The goal is to keep a header-cloned skb from leaking the ESP
flag into the clone. One example is a skb that dev_queue_xmit_nit() clones
for a packet socket on an xfrm interface.

> Unclone the header of a GSO packet first, as iptunnel_handle_offloads()
> does before it changes gso_type. The write goes back to commit
> d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API").

[Severity: Low]
This isn't a bug, but the origin is already named here. Should there also
be a tag like this?

Fixes: d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API")

That commit added the SKB_GSO_ESP write to xfrm_output() without an
unclone. Without the tag, stable and backport tooling won't connect this
fix to it.

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 60ffe9549c094..f4419ff8dda03 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c
> @@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  	if (xfrm_dev_offload_ok(skb, x)) {
>  		struct sec_path *sp;
>  
> +		/* SKB_GSO_ESP goes into the shared info */
> +		if (skb_is_gso(skb)) {
> +			err = skb_header_unclone(skb, GFP_ATOMIC);
> +			if (err)
> +				goto error;
> +		}
> +

[Severity: Low]
This isn't a correctness problem, but does the unclone happen earlier
than it needs to?

The only shared info write it protects is the SKB_GSO_ESP OR further
down. An encapsulated GSO packet (skb->inner_protocol set) on a tunnel
mode SA never reaches that write. It returns through xfrm_output_gso()
instead, which calls skb_gso_segment() and then kfree_skb() on the
original skb right away. skb_gso_segment() handles a cloned skb on its
own, which is why the non-offload branch passes GSO packets to
xfrm_output_gso() without any unclone.

For a header-cloned packet on that path, skb_header_unclone() still
does a GFP_ATOMIC pskb_expand_head(). That copies the linear header
and skb_shared_info and takes frag references, and the new head is
freed a few lines later. It also adds an -ENOMEM drop for a packet
that would otherwise have been segmented in software.

Could the unclone move into the existing skb_is_gso() block, right
after the xfrm_output_gso() return and before the SKB_GSO_ESP write?
That would also remove the second skb_is_gso() test. The error label
already frees the skb, which releases the sec_path and the xfrm_state
reference taken just above.

A later patch in this series adds a SKB_GSO_TCP_FIXEDID_OUTER write.
It only fires for non-encapsulated transport or BEET packets, and
those never take the xfrm_output_gso() return. So that write could
move next to the SKB_GSO_ESP write as well, under the same unclone.

[Severity: High]
Is this fix complete? The commit message says xfrmi_xmit2() hands
xfrm_output() a skb that dev_queue_xmit_nit() has header-cloned. The
unclone here only covers GSO packets in the offload branch.

For non-GSO packets in transport or BEET mode, the same header-cloned skb
still seems to get its head rewritten in place:

xfrm_output()
  xfrm_output2()
    xfrm_output_one()
      xfrm_skb_check_space()
      xfrm_outer_mode_output()
        xfrm4_transport_output() / xfrm6_transport_output()

xfrm_skb_check_space() calls pskb_expand_head() only when headroom or
tailroom is short. It never checks skb_header_cloned(). After that:

net/xfrm/xfrm_output.c:xfrm4_transport_output() {
    ...
	skb_set_network_header(skb, -x->props.header_len);
    ...
	__skb_pull(skb, ihl);
	memmove(skb_network_header(skb), iph, ihl);
}

With AES-GCM or ChaCha20-Poly1305, the ESP transport header_len is 16,
which is less than ihl. So the memmove overlaps the IP header that the nit
clone points at. For IPv6, the 40 byte header always overlaps.

On the offload branch, a non-GSO packet on a device with
NETIF_F_HW_ESP_TX_CSUM takes the goto out and skips skb_checksum_help().
esp4_gso_encap() then writes into the shared head as well:

	esph->spi = x->id.spi;
	esph->seq_no = htonl(XFRM_SKB_CB(skb)->seq.output.low);

netdevsim sets NETIF_F_HW_ESP_TX_CSUM in NSIM_ESP_FEATURES.

On the non-offload path, esp_output_head() does copy the head through
skb_cow_data(), but only after the memmove has already happened.
skb_checksum_help() only unclones CHECKSUM_PARTIAL packets.

Two example triggers:

  - An offloaded transport mode SA used through an xfrm interface,
    carrying non-GSO TCP segments (SYN, pure ACKs, small writes). With
    MAX_TCP_HEADER headroom, xfrm_skb_check_space() doesn't expand the
    head.

  - A non-offload transport mode SA with packets that are not
    CHECKSUM_PARTIAL and have enough headroom. Examples are TCP after
    "ethtool -K xfrm0 tx off", or forwarded packets.

ICMP or UDP packets built by ip_append_data() with only LL_RESERVED_SPACE
headroom seem to get uncloned only by chance, when xfrm_skb_check_space()
expands the head.

packet_rcv() queues the nit clone without copying the head. A recvmsg()
on a non-ring ETH_P_ALL AF_PACKET socket bound to the xfrm interface would
then read an IP header overwritten by the moved header and the ESP header.

The other IP tunnel xmit paths call skb_cow_head() before writing, for
example ip_tunnel_xmit(), ip6_tnl_xmit() and the ipgre xmit functions.
xfrmi_xmit2() goes straight to dst_output():

net/xfrm/xfrm_interface_core.c:xfrmi_xmit2() {
    ...
	skb_dst_set(skb, dst);
	skb->dev = tdev;

	err = dst_output(xi->net, skb_to_full_sk(skb), skb);
    ...
}

Would an unclone or skb_cow_head() in xfrmi_xmit2() fit better here? A
single unconditional unclone at the top of xfrm_output() would also work.
Either one would replace this GSO-only unclone rather than add to it.

There is one more effect for GSO packets in transport or BEET mode on the
offload path. This unclone also keeps the memmove and the ESP header write
from corrupting the clone's IP header.

Could the commit message mention that too? Right now it only describes the
SKB_GSO_ESP flag.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206165742.2696132-1-julius%40bairaktaris.de
