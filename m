Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251799;
	b=Y3J+nSJWRzO6S1bLhe9JAqo4LEgulKtdazGbvwqAhs2vcndT5bP8EX0VAubBAVG4Cw8+
	 3u4eVsG+eUy/WeRPUZnQsTHBDgjYhuPrRt5MZhJXHXpVzyHQxTEin2bnLjeQrAwAyoTFJ
	 hdETdYS3hGCa/RfVp3jkbuu07QruOfxvLbPqUUm7gSNoDIUFN8ZkfFkuqrNc1qdvHgC61
	 aNsA7LZkeo78tti4TXrcxbymdoM++8Nawk/uthj82LxA8DCbSlSMQJaUjwDQJrByGEgBz
	 CNG9/KYOBYe6sZNkSlCjyYVCnVlWst6+FEVu1HeNg56+DxjeMO+6ZuTB1owkt5hOcOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251799;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=lPUPGyBk/bdtuybrLb075gKcPFUS8qccgWtmjyaSwEk=;
	b=PGLtTiJ1CFqNJZ9tsooqtzcfpqrmepv2fW0b6LOh8mc/sv7hbb7Ck8L2F9QW07Cubv9z
	 VtvlYm7jsXTbGguwTZ87+wPTUyEcbKIA6e0P7OKgkXGcQbTnuBY3EToL38vROIDsVtkIL
	 RVjzR4j5B4uPYYQnIap8SjEggUGWbu687V36z6oIk+OvKEggs42z7bO19fOfEEEnqy77K
	 BjcJHidhTSP4woDWzIorDsaQPkGx0d3qhcGLJ9lQIrOqLaweeaEnwJhsC9jdMy0mhAL/2
	 WLwyQnGG/r7ajQv0Y6WuxLsafSdUhB8P8N1JYqye5e5+AFbAzmzGcg1dZ3df4koSYqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6vJxNFi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38E7606A32E;
	Mon, 14 Dec 2026 12:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6vJxNFi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3BE1F01563;
	Mon, 14 Dec 2026 12:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251799;
	bh=lPUPGyBk/bdtuybrLb075gKcPFUS8qccgWtmjyaSwEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D6vJxNFih4Q+d31Pq3rh0d3elLOmUjZHP6crKVT41HTYEYuZ9ripiWY0H6WxkqcQ4
	 5W3ZQMvdGpenmaSjL1U1O5TxPxHtrBCevwJr9mejm1faEYZ3cwaOyhrnHypuH5KPZd
	 mqP8T16j/Z2QufTUQz0nq8hxEmh2UPu8v6W7o6j3A3PD6277g1eO6mt16JOVsU98pq
	 l/UhZroy9pdgGFdwu5HlbNTzgPsfalOCtRGQg43HbjnmuoAlydA/P/wxa0Yn8kVV8s
	 eIbqsNv0bz+DppP2qdLplWrCiG0F87j3Qw++upECyrKxTyXvzNEV5//P+P0IQawquw
	 vnC4DTUTW8DAQ==
Date: Mon, 14 Dec 2026 07:36:32 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, haiyangz@microsoft.com, wei.liu@kernel.org,
	decui@microsoft.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	weh@microsoft.com, kotaranov@microsoft.com, willemb@google.com,
	horms@kernel.org, stephen@networkplumber.org,
	linux-hyperv@vger.kernel.org, linux-rdma@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: mana: use software GSO for skbs that the
 hardware can't segment
Message-ID: <a2c2ad54-c895-49ce-9947-cd1c630b7ea9-hamza@kernel.org>
References: <20261212010807.1539551-1-hamza@kernel.org>
 <179712426177.3136.15594188673367406776@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179712426177.3136.15594188673367406776@kernel.org>

On Sun, Dec 13, 2026 at 01:11:01AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new MSS guard in mana_features_check()
>   (`skb_shinfo(skb)->gso_size > READ_ONCE(ndev->mtu)`) only stops the…
> 
> --
> 
> net: mana: use software GSO for skbs that the hardware can't segment
> 
> This patch clears the GSO features in mana_features_check() when an skb's
> gso_size is above the MTU. For skbs that aren't IPv4/IPv6, or that carry a
> VLAN tag the device can't insert, it clears both the GSO and checksum
> offload features. It also builds mana_features_check() unconditionally and
> advertises a new GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION capability to the
> PF.
> 
> Closes: https://lore.kernel.org/r/179633972649.3146.6197822221634880833@kernel.org/
> 
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > index 95bf153c3e1a8..4c61b89b258ad 100644
> > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> 
> [ ... ]
> 
> > @@ -612,10 +612,29 @@ static netdev_features_t mana_features_check(struct sk_buff *skb,
> >  		 */
> >  		features &= ~NETIF_F_GSO_MASK;
> >  	}
> > -	return features;
> > -}
> >  #endif
> >  
> > +	/* The HW stops the SQ if the MSS is larger than its maximum payload
> > +	 * size. The MTU never exceeds that.
> > +	 */
> > +	if (skb_is_gso(skb) &&
> > +	    skb_shinfo(skb)->gso_size > READ_ONCE(ndev->mtu))
> > +		features &= ~NETIF_F_GSO_MASK;
> 
> [Severity: Medium]
> Does this check fully cover the 14-bit MSS truncation described in the
> commit message?
> 
> The commit message says:
> 
>     The MSS field is also only 14 bits wide, so a gso_size of 16384 is
>     sent as an MSS of 0.
> 
> and:
> 
>     The MTU never exceeds the hardware limit, so it works as the gso_size
>     limit
> 
> The MTU ceiling, however, comes from a PF-reported value that is only
> checked against a lower bound. mana_query_device_cfg() accepts any
> resp.adapter_mtu that is at least ETH_MIN_MTU + ETH_HLEN:
> 
> drivers/net/ethernet/microsoft/mana/mana_en.c:mana_query_device_cfg() {
>     ...
> 		} else if (resp.adapter_mtu < ETH_MIN_MTU + ETH_HLEN) {
> 			dev_err(dev, "Adapter MTU too small: %u\n",
> 				resp.adapter_mtu);
> 			return -EPROTO;
> 		} else {
> 			gc->adapter_mtu = resp.adapter_mtu;
> 		}
>     ...
> }
> 
> mana_probe_port() then sets the ceiling directly from that value, and so
> does mana_bpf.c:
> 
> 	ndev->max_mtu = gc->adapter_mtu - ETH_HLEN;
> 
> On the xmit side, __mana_start_xmit() passes gso_size through without a
> mask:
> 
> 	pkg.wqe_req.client_data_unit = skb_shinfo(skb)->gso_size;
> 
> mana_gd_post_work_request() then stores it in the 14-bit field of
> struct gdma_wqe:
> 
> 	header->client_data_unit = wqe_req->client_data_unit;
> 
> 	u32 client_data_unit	:14;
> 
> Suppose the PF reports adapter_mtu >= 16398. The MTU can then be set to
> 16384 or more. A GSO skb with a gso_size of 16384, 32768 or 49152 would
> pass this check and reach the hardware with an MSS of 0. Any other
> gso_size of 16384 or more would wrap to a small, wrong MSS.
> 
> This needs the PF to report an L2 MTU above the 9K jumbo limit the commit
> message mentions, so it may not be reachable with current firmware.
> 

Ya, this isn't reachable, the PF never reports an adapter_mtu above 9216
(the hardware's jumbo frame limit), so ndev->mtu can't exceed 9202.

> The comment on the new capability flag in include/net/mana/gdma.h also
> tells the PF:
> 
>     Driver never posts an LSO WQE with an MSS of 0 or above the MTU
> 
> Could gso_size also be bounded by the field width, for example by checking
> it against min(mtu, GENMASK(13, 0))? Clamping max_mtu at probe time would
> also work. Either way, the guarantee would no longer depend on the adapter_mtu
> value the firmware supplies.
> 

I'm not too sure what value that would add since it still depends on the
PF reporting an MTU that the hardware can handle.

Hamza

> > +
> > +	/* __mana_start_xmit() can only offload checksums and segmentation
> > +	 * for IPv4 and IPv6 skbs. That rules out an skb with a tag that the
> > +	 * device can't insert, which validate_xmit_vlan() pushes into the
> > +	 * packet after this.
> > +	 */
> 
> [ ... ]
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212010807.1539551-1-hamza%40kernel.org
