Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634190;
	b=wc9jfuNGOFwTgcp/W21rR1eNYvjI9Fe+k/NzgNjvitJZBpSOZZS6SqyvKXCCUNZhj+u4
	 GJup+q8cva7UU8k9Izu2AvF1BDzKns1WlEsSRVNWX2ppbLWWjMYgXmnyyA5cldRrydfnD
	 Wi32UuoqqE1QeggyJPGvwb+wixfHj2hot9INdb4gGTw5mTviL0hrQnOcA8ANEEfpMgxmD
	 0SbzEFFuDD+uAAdWGlwCKjSyKKjw3t8pqKjfcS3pXcPdjRRSrOOqUSjjYlmhyJ8+Ll047
	 BXf6YYNJ53detjUbgjYyLClOmNH7XDBQPDJ/KiDyvUtMhni4F7CcOypc3/hiTQeBKWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634190;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=i51bhdEt+AS8WYM59mFxxn3C7WPMcKMyigxjTHNJhho=;
	b=LHOHjufN+cUOmKWbuZv1N2KLLd9KHsOO3cV16ZmQt62rsl2u4kkbHNELWaQTPbKo3RLV
	 urHS4Br422h6J/5P+2CyhiYwsHl8oVMZiKIrU9Nz2hngR70MoZujd3E/UOOzAzDXyaxHT
	 dHIUQwGdBY4Tdo25IKP0+RsE52RgR5Qen2XBnSXsMKqB/WFzjdJXkEIkY5mFhkqoJX08q
	 1yXXSkQFr5q3OK/Or2vBsuse7b/AJ8Y1dfYJiZPgZQjhC4Kd4JYDNbXJNuyThgjlyS96r
	 kK66eA3Te7q6aKU53vgFhcVFzjMTmCA1KM+2m2VhBdMBaSzuani4M+wPiT1oKInkxHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iWPDs/aF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E9F606A32D;
	Fri, 18 Dec 2026 22:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWPDs/aF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868A71F000D9;
	Fri, 18 Dec 2026 22:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797634189;
	bh=i51bhdEt+AS8WYM59mFxxn3C7WPMcKMyigxjTHNJhho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iWPDs/aFYIwXUFHK1/CDFSFOpNBZ9L7V1fqjnxUntnIfQCY/hvus6ILoZM7RY2weU
	 syMAb2hq/WxyGNdEIofbCxwptozeSxL/oYJ3M5wG9BEJThZBwfDreiBklSwl1i53nY
	 4mnAM7V1pWWGu9krggmpM/EnDX3/COcA0++jeCTPpa02YDRddaQRuyKo2uG7DzEJXB
	 X9Y5Fd5GbrGsXsbZTtY6BjuZ/X0BnGQ4lNEDtIXWqME/L82A5zxKpmVMpgTZYKe4x1
	 NHfUhHg6q+h97Ag95i9rxy7v27pszafdmgf1njUedOPtZZ0+Hrpc8FLOaeSVN48Y7Y
	 TumxTivwqfOsg==
Date: Fri, 18 Dec 2026 17:49:47 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, hamzamahfooz@linux.microsoft.com,
	netdev@vger.kernel.org, haiyangz@microsoft.com, wei.liu@kernel.org,
	decui@microsoft.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	weh@microsoft.com, kotaranov@microsoft.com, horms@kernel.org,
	linux-hyperv@vger.kernel.org, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next] net: mana: add UDP segmentation offload support
Message-ID: <5a5c8ab8-a2d2-46dc-90d4-7609b2526e25-hamza@kernel.org>
References: <20261130231409.2567518-1-hamzamahfooz@linux.microsoft.com>
 <179633972649.3146.6197822221634880833@kernel.org>
 <axLEffyjtC1WK3H3@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <willemb.26f7b5c35a3c1@google.com>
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
In-Reply-To: <willemb.26f7b5c35a3c1@google.com>

On Wed, Dec 09, 2026 at 08:46:32PM -0500, Willem de Bruijn wrote:
> Hamza Mahfooz wrote:
> > On Thu, Dec 03, 2026 at 11:15:26PM +0000, netdev-bot+sashiko@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 4 potential
> > > issue(s) to consider.
> > > 
> > > Critical: 0 · High: 0 · Medium: 3 · Low: 1
> > > 
> > > If you believe none of the issues are legitimate, please reply to each
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patchwork
> > > know by including "pw-bot: cr" as a separate line at the end of your reply
> > > (one such reply per series is enough).
> > > 
> > > - [Medium] USO is advertised to the stack without checking whether the PF
> > >   supports it.
> > > - [Medium] The GSO branch of __mana_start_xmit() decides IPv4 vs IPv6
> > >   from skb->protocol alone (mana_en.c:438-441).
> > > - [Medium] gso_size is not range-checked for USO skbs.
> > > - [Low] UDP GSO skbs are now counted in the per-queue
> > >   tso_packets/tso_bytes (or tso_inner_*) counters in __mana_start_xmit()…
> > > 
> > > --
> > > 
> > > I found four possible regressions in this patch: three questions about the transmit path and feature advertising, plus one naming note about the TSO statistics. They are inline below.
> > > 
> > > net: mana: add UDP segmentation offload support
> > > 
> > > This patch advertises NETIF_F_GSO_UDP_L4 on MANA ports. For SKB_GSO_UDP_L4
> > > skbs, __mana_start_xmit() now sets comp_udp_csum and seeds the UDP
> > > pseudo-header checksum instead of the TCP one. It also adds the
> > > driver capability bit GDMA_DRV_CAP_FLAG_1_UDP_SEGMENTATION_OFFLOAD to
> > > GDMA_DRV_CAP_FLAGS1, which is sent to the PF.
> > > 
> > > > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > > > index 95bf153c3e1a8..b8c21e26a2aeb 100644
> > > > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > > > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > > > @@ -441,6 +441,9 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *skb, struct net_device *ndev,
> > > >  		ipv6 = true;
> > > >  
> > > >  	if (skb_is_gso(skb)) {
> > > > +		bool is_uso = skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4;
> > > > +		u8 l4_proto = is_uso ? IPPROTO_UDP : IPPROTO_TCP;
> > > > +		__sum16 *l4_check;
> > > >  		int num_sge;
> > > >  
> > > >  		gso_hs = mana_get_gso_hs(skb);
> > > 
> > > [Severity: Low]
> > > This isn't a bug, but UDP GSO skbs now go through the existing stats
> > > block just below this in __mana_start_xmit():
> > > 
> > > 	} else {
> > > 		tx_stats->tso_packets++;
> > > 		tx_stats->tso_bytes += skb->len - gso_hs;
> > > 	}
> > > 
> > > These counters appear in ethtool -S as tx_N_tso_packets and
> > > tx_N_tso_bytes (and the tso_inner_* variants). USO traffic is now counted
> > > under TSO-named counters and can't be told apart from TSO.
> > > 
> > > mlx5 counts SKB_GSO_UDP_L4 under tso_packets too, so this is mostly a
> > > naming question. Is this the intended accounting?
> > > 
> > 
> > Yup, this is as intended.
> > 
> > > > @@ -465,7 +468,13 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *skb, struct net_device *ndev,
> > > >  		pkg.tx_oob.s_oob.is_outer_ipv6 = ipv6;
> > > >  
> > > >  		pkg.tx_oob.s_oob.comp_iphdr_csum = 1;
> > > > -		pkg.tx_oob.s_oob.comp_tcp_csum = 1;
> > > > +		if (is_uso) {
> > > > +			pkg.tx_oob.s_oob.comp_udp_csum = 1;
> > > > +			l4_check = &udp_hdr(skb)->check;
> > > > +		} else {
> > > > +			pkg.tx_oob.s_oob.comp_tcp_csum = 1;
> > > > +			l4_check = &tcp_hdr(skb)->check;
> > > > +		}
> > > >  		pkg.tx_oob.s_oob.trans_off = skb_transport_offset(skb);
> > > >  
> > > >  		pkg.wqe_req.client_data_unit = skb_shinfo(skb)->gso_size;
> > > 
> > > [Severity: Medium]
> > > Is gso_size range-checked anywhere for USO skbs before it goes into the
> > > WQE?
> > > 
> > > mana_gd_write_client_oob() copies client_data_unit into a 14-bit field:
> > > 
> > > include/net/mana/gdma.h:struct gdma_wqe {
> > > 	...
> > > 			u32 client_data_unit	:14;
> > > 	...
> > > }
> > > 
> > > A gso_size above 16383 is silently truncated, and 16384 is encoded as
> > > an MSS of 0.
> > > 
> > > Locally generated UDP GSO is limited by the path MTU in udp_send_skb().
> > > Forwarded or redirected GSO skbs can carry a gso_size up to 65535. This
> > > covers bridge, macvlan, tc redirect, and tap or AF_PACKET with
> > > virtio_net_hdr. Before this patch those skbs were segmented in software,
> > > which kept the datagram boundaries.
> > > 
> > 
> > This is actually an existing issue, since TSO has the same problem.
> > The hardware treats an MSS of 0 (or > 9k jumbo frame limit), as a
> > malformed WQE and stops the SQ. So, I think this should be fixed in it's
> > own patch directed at the net tree.
> 
> Please post and land the prerequisite net fix for skb->protocol and
> gso_size first before merging USO into net-next, since enabling
> NETIF_F_GSO_UDP_L4 ahead of it introduces new regressions for UDP GSO
> traffic that currently works via software GSO 
> 
> pw-bot: cr
> 

The prerequisite fix is in the net tree now (i.e. commit 288e79bb9b33
("net: mana: use software GSO for skbs that the hardware can't segment")).

Hamza

pw-bot: new

> > > At the low end, UDP_SEGMENT accepts any value up to USHRT_MAX. An
> > > unprivileged user can call setsockopt(UDP_SEGMENT, 1) and send a few
> > > bytes, which gives client_data_unit = 1. Until now an unprivileged user
> > > could reach the LSO engine only through TCP, where TCP_MIN_SND_MSS applies.
> > > 
> > > mana_features_check() only looks at nr_frags. It is also only built when
> > > MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES:
> > > 
> > > 	if (skb_shinfo(skb)->nr_frags + 2 > MAX_TX_WQE_SGL_ENTRIES) {
> > > 		...
> > > 		features &= ~NETIF_F_GSO_MASK;
> > > 	}
> > > 
> > > The driver can't show what the hardware does with a truncated or very
> > > small MSS. i40e, ice and idpf clear GSO in ndo_features_check for MSS
> > > values their hardware can't handle.
> > > 
> > 
> > The low end is fine actually. Since, MANA has no minimum MSS. I tested
> > with gso_size set to 1 and 8 with 128 segments, over IPv4 and IPv6
> > and on two hardware generations, and every datagram arrived with the
> > right length and a valid checksum. UDP_MAX_SEGMENTS also limits a USO
> > skb to 128 segments. TCP with a small MSS already puts far more
> > segments than that into one WQE, and an unprivileged user can already
> > send 128 small datagrams one at a time.
> > 
> > > Should mana also fall back to software GSO when gso_size is outside the
> > > range the hardware accepts?
> > > 
> > > > @@ -473,16 +482,14 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *skb, struct net_device *ndev,
> > > >  		if (ipv4) {
> > > >  			ip_hdr(skb)->tot_len = 0;
> > > >  			ip_hdr(skb)->check = 0;
> > > > -			tcp_hdr(skb)->check =
> > > > -				~csum_tcpudp_magic(ip_hdr(skb)->saddr,
> > > > -						   ip_hdr(skb)->daddr, 0,
> > > > -						   IPPROTO_TCP, 0);
> > > > +			*l4_check = ~csum_tcpudp_magic(ip_hdr(skb)->saddr,
> > > > +						       ip_hdr(skb)->daddr, 0,
> > > > +						       l4_proto, 0);
> > > >  		} else {
> > > >  			ipv6_hdr(skb)->payload_len = 0;
> > > > -			tcp_hdr(skb)->check =
> > > > -				~csum_ipv6_magic(&ipv6_hdr(skb)->saddr,
> > > > -						 &ipv6_hdr(skb)->daddr, 0,
> > > > -						 IPPROTO_TCP, 0);
> > > > +			*l4_check = ~csum_ipv6_magic(&ipv6_hdr(skb)->saddr,
> > > > +						     &ipv6_hdr(skb)->daddr, 0,
> > > > +						     l4_proto, 0);
> > > >  		}
> > > 
> > > [Severity: Medium]
> > > What happens here for a UDP GSO skb whose skb->protocol is neither
> > > ETH_P_IP nor ETH_P_IPV6?
> > > 
> > > Earlier in __mana_start_xmit(), ipv4 and ipv6 are set from skb->protocol
> > > only:
> > > 
> > > 	if (skb->protocol == htons(ETH_P_IP))
> > > 		ipv4 = true;
> > > 	else if (skb->protocol == htons(ETH_P_IPV6))
> > > 		ipv6 = true;
> > > 
> > > NETIF_F_GSO_UDP_L4 also ends up in vlan_features, but
> > > NETIF_F_HW_VLAN_STAG_TX isn't advertised. For an 802.1ad VLAN on top of
> > > mana, the path looks like:
> > > 
> > >   __netif_skb_features()
> > >     keeps GSO_UDP_L4 via vlan_features
> > >     harmonize_features() sees ETH_P_IP via skb_network_protocol()
> > >   validate_xmit_vlan()
> > >     vlan_hw_offload_capable(features, ETH_P_8021AD) is false
> > >     __vlan_hwaccel_push_inside()
> > >       skb->protocol = ETH_P_8021AD
> > > 
> > > The unsegmented GSO skb then reaches mana. In-band 802.1Q tagged GSO skbs
> > > forwarded through a bridge take a similar path.
> > > 
> > > Both ipv4 and ipv6 are then false, so is_outer_ipv4 and is_outer_ipv6
> > > are 0. This else arm then runs on an IPv4/UDP header:
> > > 
> > > - payload_len = 0 overwrites the IPv4 ID field.
> > > - csum_ipv6_magic() reads saddr and daddr from network offsets 8..39.
> > >   mana_fix_skb_head() only guarantees gso_hs bytes, which here is
> > >   network + 20 + 8 = 28. Up to 12 bytes past the headers (tailroom or
> > >   skb_shared_info in the head) are folded into the UDP checksum seed.
> > > 
> > > TSO already had this misclassification, but its 40-byte IPv4+TCP header
> > > covered the read. Before this patch these UDP GSO skbs were segmented in
> > > software.
> > > 
> > > The non-GSO path handles this case: mana_checksum_info() returns 0 and
> > > the code falls back to skb_checksum_help().
> > > 
> > > Should the GSO path also fall back to software GSO when skb->protocol
> > > isn't IPv4 or IPv6, for example from ndo_features_check?
> > > 
> > 
> > Yup, TSO has the same problem, so this will go in the same
> > aforementioned fix.
> > 
> > > [ ... ]
> > > 
> > > > @@ -4000,6 +4007,7 @@ static int mana_probe_port(struct mana_context *ac, int port_idx,
> > > >  	ndev->hw_features = NETIF_F_SG | NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM;
> > > >  	ndev->hw_features |= NETIF_F_RXCSUM;
> > > >  	ndev->hw_features |= NETIF_F_TSO | NETIF_F_TSO6;
> > > > +	ndev->hw_features |= NETIF_F_GSO_UDP_L4;
> > > >  	ndev->hw_features |= NETIF_F_RXHASH;
> > > >  	ndev->features = ndev->hw_features | NETIF_F_HW_VLAN_CTAG_TX |
> > > >  			 NETIF_F_HW_VLAN_CTAG_RX;
> > > 
> > > [Severity: Medium]
> > > Should this be gated on the PF reporting USO support?
> > > 
> > > mana_gd_verify_vf_version() now sends
> > > GDMA_DRV_CAP_FLAG_1_UDP_SEGMENTATION_OFFLOAD to the PF in
> > > GDMA_DRV_CAP_FLAGS1. However, mana_probe_port() sets NETIF_F_GSO_UDP_L4
> > > for every port whatever the PF replies. No matching PF capability bit is
> > > defined, and gc->pf_cap_flags1 isn't checked.
> > > 
> > > Other optional data path features in this driver check the PF side. DIM
> > > does this:
> > > 
> > > 	if (gc->pf_cap_flags1 & GDMA_PF_CAP_FLAG_1_DYN_INTERRUPT_MODERATION) {
> > > 		cq_spec.req_cq_moderation = true;
> > > 
> > > CQE8 coalescing does this:
> > > 
> > > 	gc->cqe8_coalescing_sup = !!(resp.pf_cap_flags1 &
> > > 				     MANA_PF_FLAG_1_CQE_8_COALESCING_SUPPORTED);
> > > 
> > > HWC_TIMEOUT_RECONFIG is also only used when the PF echoes the driver bit
> > > back.
> > > 
> > > Take a host or PF that doesn't know bit 35, or doesn't enable UDP LSO for
> > > the vPort. The driver would still post SKB_GSO_UDP_L4 WQEs with
> > > comp_udp_csum = 1 and client_data_unit = gso_size. USO is on by default,
> > > so every UDP_SEGMENT sender would be affected.
> > > 
> > > Can older hosts handle these WQEs? If not, should NETIF_F_GSO_UDP_L4 only
> > > be advertised when the PF reports support?
> > > 
> > 
> > Yes, they can (so no gating is needed here).
> > 
> > Hamza
> > 
> > > -- 
> > > Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130231409.2567518-1-hamzamahfooz%40linux.microsoft.com
> 
> 
