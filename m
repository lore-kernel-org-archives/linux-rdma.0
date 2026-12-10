Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867195;
	b=Gl2fQFJS8tsoB8WkNXnkFg5gVUP6K7MKLeBfNEeAGSTc22J7ye+7tjXnaXuBH7KCczxf
	 JToNzcgqvVWUCjKeyG91xEFHcSuKlcrFinMq2FC9S7UrgQUCEek70wkgUS7K4H3480x/y
	 ayp91Ic/C54emcagIDDxmApsZa0RYxx+8PCvPoGwMQn2CvP+/rpe9XUDXQgM/f4j1ADlV
	 2XpthNdLoO1S+OyvJcVs42x75DvCmsNnQtyQCxmnOMZSVp1m+ijFC10H6iP3HGAAlargM
	 Ltm+5m9n0gKUyB6ARMmYFJTPHuaBvz2uTlcwTbKGFxDr3v2tbMO6u5aCCaWfhS49xog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=xOLcOVODYf+8sWWkw64IrAyJzSWLSakuFV63QJpbDLo=;
	b=WypF0gwxaeXFrMXDN0fLZh5GnCR1Rm2jpvCHV0MwUlbagZzBUakxerMxxpq7SK8IaS8y
	 F1XwSZ906GwK1mjTt6VTpRFMRyCWDPoz1tzSpoWiz4PAWpiprZaxm5JznRyo5HhkF/wA2
	 OWwQLnX0c/XR9/oDY9VVmeAicCMErlzOoLKYpnpLLywtv+vQpuYOHoGmoeNTCZoNAmP9y
	 BFpLL5qOe5lc3eTNTRIz/pf+d16q/NtpPq54bIkG2OEAad/FPXbmMaIAkfAhWqgCPd8yO
	 0TORlZfUccP0LnZfRogE5Wd9sHJefa/S/hZuw+4/9se3i5d3YuDnPoRghOiIQPrjEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ga1jwSw9;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BEC606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 01:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ga1jwSw9
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dd972129so31973266d6.3
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 17:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867193; x=1797471993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOLcOVODYf+8sWWkw64IrAyJzSWLSakuFV63QJpbDLo=;
        b=ga1jwSw9zGvs42Jj/Mm+iMnLkiGJsE7noUBzCBCYlfO7clKiZaENYjsALUEROBrPcz
         bX28rGLtNJG9a3qA7yA28+858Mu9OWQDUiZWBTMmizTKFR4IWp0iF6M+Rq0EBm9H0dpe
         GPtU4cG3LALrHLKePgjR59WuqPtVu6dtD+sMaSf+TupSioKcKo4D4HDYLYu9BzdGcBQI
         PwjU02KGpR0dhM8Fb4nEBUNU3zolGd+b8l6YHZcDrOHrkEMKNiAZC+sEoKf+E4jZARNO
         11UBTz9dar21VODg6fGKiW1jXlZNpKDV+/gF8Nhhk8InizCe27TuYY05q1hQuudEWWdA
         TgPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867193; x=1797471993;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOLcOVODYf+8sWWkw64IrAyJzSWLSakuFV63QJpbDLo=;
        b=GjoNgDK9YHXMxz37qR8kOI3okpsITrAnpIyD9zv40aM8ozAWR/bXhAAR3acxx/8sn9
         w88AgQkLQh2L9hFGIf95fAKWeAC1uX6ZhF8/Ao0zk3OGwYneGPOsmKoDc0WXOdaspH4w
         HzVaHnlOo2KjVrr9XC7RE/2Qjkxiqeo3jL03LZh+YHZajpuf6kgOFvj4T92+zYU0WQN/
         jjJ0oNlIV+vST1CfYbC0SCMLjNXQ4Txyhx8y9D2LKHi2MXZwpK0BwspEzt41HC2YHaGB
         RO5oQ07klhBReWb9QnoAvRiQfGmgxF6Sg6Dv7la9DxQBdxe/4v9M6AmJZqFygn0f5ECh
         HUog==
X-Forwarded-Encrypted: i=1; AL+hErEOt/rPWP97QJq8M93TOII5fy1N51i55gVTTAKOwPrUfGaZgel7oKQplFKz5i3ArcJe/AnDE5JP8LiL@vger.kernel.org
X-Gm-Message-State: AB4q+uFje9dtA1cx7JOSz1Uq0o5NSJiK+l6Wvfu6NTIcKSuCGgo3jQ1m
	ERFlvXhXLzGNMpZrvkcyF/1+mQH97qE4rRbN+6qXTgSRJHySVImtjD55XboaU9GOQMgDtm6O78T
	sqk5YjPFMjA==
X-Received: from qvoa4.prod.google.com ([2002:a0c:e904:0:b0:923:cff2:9c1b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4a85:b0:921:a6be:8f56
 with SMTP id 6a1803df08f44-923c36e905dmr69897136d6.57.1796867193457; Wed, 09
 Dec 2026 17:46:33 -0800 (PST)
Date: Wed, 09 Dec 2026 20:46:32 -0500
In-Reply-To: <axLEffyjtC1WK3H3@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130231409.2567518-1-hamzamahfooz@linux.microsoft.com>
 <179633972649.3146.6197822221634880833@kernel.org> <axLEffyjtC1WK3H3@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Message-ID: <willemb.26f7b5c35a3c1@google.com>
Subject: Re: [PATCH net-next] net: mana: add UDP segmentation offload support
From: Willem de Bruijn <willemb@google.com>
To: Hamza Mahfooz <hamza@kernel.org>, netdev-bot+sashiko@kernel.org
Cc: hamzamahfooz@linux.microsoft.com, netdev@vger.kernel.org, 
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, weh@microsoft.com, 
	kotaranov@microsoft.com, willemb@google.com, horms@kernel.org, 
	linux-hyperv@vger.kernel.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hamza Mahfooz wrote:
> On Thu, Dec 03, 2026 at 11:15:26PM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > Thank you for your contribution! Sashiko AI review found 4 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 3 =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] USO is advertised to the stack without checking whether the =
PF
> >   supports it.
> > - [Medium] The GSO branch of __mana_start_xmit() decides IPv4 vs IPv6
> >   from skb->protocol alone (mana_en.c:438-441).
> > - [Medium] gso_size is not range-checked for USO skbs.
> > - [Low] UDP GSO skbs are now counted in the per-queue
> >   tso_packets/tso_bytes (or tso_inner_*) counters in __mana_start_xmit(=
)=E2=80=A6
> >=20
> > --
> >=20
> > I found four possible regressions in this patch: three questions about =
the transmit path and feature advertising, plus one naming note about the T=
SO statistics. They are inline below.
> >=20
> > net: mana: add UDP segmentation offload support
> >=20
> > This patch advertises NETIF_F_GSO_UDP_L4 on MANA ports. For SKB_GSO_UDP=
_L4
> > skbs, __mana_start_xmit() now sets comp_udp_csum and seeds the UDP
> > pseudo-header checksum instead of the TCP one. It also adds the
> > driver capability bit GDMA_DRV_CAP_FLAG_1_UDP_SEGMENTATION_OFFLOAD to
> > GDMA_DRV_CAP_FLAGS1, which is sent to the PF.
> >=20
> > > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/=
net/ethernet/microsoft/mana/mana_en.c
> > > index 95bf153c3e1a8..b8c21e26a2aeb 100644
> > > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > > @@ -441,6 +441,9 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *skb=
, struct net_device *ndev,
> > >  		ipv6 =3D true;
> > > =20
> > >  	if (skb_is_gso(skb)) {
> > > +		bool is_uso =3D skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4;
> > > +		u8 l4_proto =3D is_uso ? IPPROTO_UDP : IPPROTO_TCP;
> > > +		__sum16 *l4_check;
> > >  		int num_sge;
> > > =20
> > >  		gso_hs =3D mana_get_gso_hs(skb);
> >=20
> > [Severity: Low]
> > This isn't a bug, but UDP GSO skbs now go through the existing stats
> > block just below this in __mana_start_xmit():
> >=20
> > 	} else {
> > 		tx_stats->tso_packets++;
> > 		tx_stats->tso_bytes +=3D skb->len - gso_hs;
> > 	}
> >=20
> > These counters appear in ethtool -S as tx_N_tso_packets and
> > tx_N_tso_bytes (and the tso_inner_* variants). USO traffic is now count=
ed
> > under TSO-named counters and can't be told apart from TSO.
> >=20
> > mlx5 counts SKB_GSO_UDP_L4 under tso_packets too, so this is mostly a
> > naming question. Is this the intended accounting?
> >=20
>=20
> Yup, this is as intended.
>=20
> > > @@ -465,7 +468,13 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *sk=
b, struct net_device *ndev,
> > >  		pkg.tx_oob.s_oob.is_outer_ipv6 =3D ipv6;
> > > =20
> > >  		pkg.tx_oob.s_oob.comp_iphdr_csum =3D 1;
> > > -		pkg.tx_oob.s_oob.comp_tcp_csum =3D 1;
> > > +		if (is_uso) {
> > > +			pkg.tx_oob.s_oob.comp_udp_csum =3D 1;
> > > +			l4_check =3D &udp_hdr(skb)->check;
> > > +		} else {
> > > +			pkg.tx_oob.s_oob.comp_tcp_csum =3D 1;
> > > +			l4_check =3D &tcp_hdr(skb)->check;
> > > +		}
> > >  		pkg.tx_oob.s_oob.trans_off =3D skb_transport_offset(skb);
> > > =20
> > >  		pkg.wqe_req.client_data_unit =3D skb_shinfo(skb)->gso_size;
> >=20
> > [Severity: Medium]
> > Is gso_size range-checked anywhere for USO skbs before it goes into the
> > WQE?
> >=20
> > mana_gd_write_client_oob() copies client_data_unit into a 14-bit field:
> >=20
> > include/net/mana/gdma.h:struct gdma_wqe {
> > 	...
> > 			u32 client_data_unit	:14;
> > 	...
> > }
> >=20
> > A gso_size above 16383 is silently truncated, and 16384 is encoded as
> > an MSS of 0.
> >=20
> > Locally generated UDP GSO is limited by the path MTU in udp_send_skb().
> > Forwarded or redirected GSO skbs can carry a gso_size up to 65535. This
> > covers bridge, macvlan, tc redirect, and tap or AF_PACKET with
> > virtio_net_hdr. Before this patch those skbs were segmented in software=
,
> > which kept the datagram boundaries.
> >=20
>=20
> This is actually an existing issue, since TSO has the same problem.
> The hardware treats an MSS of 0 (or > 9k jumbo frame limit), as a
> malformed WQE and stops the SQ. So, I think this should be fixed in it's
> own patch directed at the net tree.

Please post and land the prerequisite net fix for skb->protocol and
gso_size first before merging USO into net-next, since enabling
NETIF_F_GSO_UDP_L4 ahead of it introduces new regressions for UDP GSO
traffic that currently works via software GSO=20

pw-bot: cr

> > At the low end, UDP_SEGMENT accepts any value up to USHRT_MAX. An
> > unprivileged user can call setsockopt(UDP_SEGMENT, 1) and send a few
> > bytes, which gives client_data_unit =3D 1. Until now an unprivileged us=
er
> > could reach the LSO engine only through TCP, where TCP_MIN_SND_MSS appl=
ies.
> >=20
> > mana_features_check() only looks at nr_frags. It is also only built whe=
n
> > MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES:
> >=20
> > 	if (skb_shinfo(skb)->nr_frags + 2 > MAX_TX_WQE_SGL_ENTRIES) {
> > 		...
> > 		features &=3D ~NETIF_F_GSO_MASK;
> > 	}
> >=20
> > The driver can't show what the hardware does with a truncated or very
> > small MSS. i40e, ice and idpf clear GSO in ndo_features_check for MSS
> > values their hardware can't handle.
> >=20
>=20
> The low end is fine actually. Since, MANA has no minimum MSS. I tested
> with gso_size set to 1 and 8 with 128 segments, over IPv4 and IPv6
> and on two hardware generations, and every datagram arrived with the
> right length and a valid checksum. UDP_MAX_SEGMENTS also limits a USO
> skb to 128 segments. TCP with a small MSS already puts far more
> segments than that into one WQE, and an unprivileged user can already
> send 128 small datagrams one at a time.
>=20
> > Should mana also fall back to software GSO when gso_size is outside the
> > range the hardware accepts?
> >=20
> > > @@ -473,16 +482,14 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *s=
kb, struct net_device *ndev,
> > >  		if (ipv4) {
> > >  			ip_hdr(skb)->tot_len =3D 0;
> > >  			ip_hdr(skb)->check =3D 0;
> > > -			tcp_hdr(skb)->check =3D
> > > -				~csum_tcpudp_magic(ip_hdr(skb)->saddr,
> > > -						   ip_hdr(skb)->daddr, 0,
> > > -						   IPPROTO_TCP, 0);
> > > +			*l4_check =3D ~csum_tcpudp_magic(ip_hdr(skb)->saddr,
> > > +						       ip_hdr(skb)->daddr, 0,
> > > +						       l4_proto, 0);
> > >  		} else {
> > >  			ipv6_hdr(skb)->payload_len =3D 0;
> > > -			tcp_hdr(skb)->check =3D
> > > -				~csum_ipv6_magic(&ipv6_hdr(skb)->saddr,
> > > -						 &ipv6_hdr(skb)->daddr, 0,
> > > -						 IPPROTO_TCP, 0);
> > > +			*l4_check =3D ~csum_ipv6_magic(&ipv6_hdr(skb)->saddr,
> > > +						     &ipv6_hdr(skb)->daddr, 0,
> > > +						     l4_proto, 0);
> > >  		}
> >=20
> > [Severity: Medium]
> > What happens here for a UDP GSO skb whose skb->protocol is neither
> > ETH_P_IP nor ETH_P_IPV6?
> >=20
> > Earlier in __mana_start_xmit(), ipv4 and ipv6 are set from skb->protoco=
l
> > only:
> >=20
> > 	if (skb->protocol =3D=3D htons(ETH_P_IP))
> > 		ipv4 =3D true;
> > 	else if (skb->protocol =3D=3D htons(ETH_P_IPV6))
> > 		ipv6 =3D true;
> >=20
> > NETIF_F_GSO_UDP_L4 also ends up in vlan_features, but
> > NETIF_F_HW_VLAN_STAG_TX isn't advertised. For an 802.1ad VLAN on top of
> > mana, the path looks like:
> >=20
> >   __netif_skb_features()
> >     keeps GSO_UDP_L4 via vlan_features
> >     harmonize_features() sees ETH_P_IP via skb_network_protocol()
> >   validate_xmit_vlan()
> >     vlan_hw_offload_capable(features, ETH_P_8021AD) is false
> >     __vlan_hwaccel_push_inside()
> >       skb->protocol =3D ETH_P_8021AD
> >=20
> > The unsegmented GSO skb then reaches mana. In-band 802.1Q tagged GSO sk=
bs
> > forwarded through a bridge take a similar path.
> >=20
> > Both ipv4 and ipv6 are then false, so is_outer_ipv4 and is_outer_ipv6
> > are 0. This else arm then runs on an IPv4/UDP header:
> >=20
> > - payload_len =3D 0 overwrites the IPv4 ID field.
> > - csum_ipv6_magic() reads saddr and daddr from network offsets 8..39.
> >   mana_fix_skb_head() only guarantees gso_hs bytes, which here is
> >   network + 20 + 8 =3D 28. Up to 12 bytes past the headers (tailroom or
> >   skb_shared_info in the head) are folded into the UDP checksum seed.
> >=20
> > TSO already had this misclassification, but its 40-byte IPv4+TCP header
> > covered the read. Before this patch these UDP GSO skbs were segmented i=
n
> > software.
> >=20
> > The non-GSO path handles this case: mana_checksum_info() returns 0 and
> > the code falls back to skb_checksum_help().
> >=20
> > Should the GSO path also fall back to software GSO when skb->protocol
> > isn't IPv4 or IPv6, for example from ndo_features_check?
> >=20
>=20
> Yup, TSO has the same problem, so this will go in the same
> aforementioned fix.
>=20
> > [ ... ]
> >=20
> > > @@ -4000,6 +4007,7 @@ static int mana_probe_port(struct mana_context =
*ac, int port_idx,
> > >  	ndev->hw_features =3D NETIF_F_SG | NETIF_F_IP_CSUM | NETIF_F_IPV6_C=
SUM;
> > >  	ndev->hw_features |=3D NETIF_F_RXCSUM;
> > >  	ndev->hw_features |=3D NETIF_F_TSO | NETIF_F_TSO6;
> > > +	ndev->hw_features |=3D NETIF_F_GSO_UDP_L4;
> > >  	ndev->hw_features |=3D NETIF_F_RXHASH;
> > >  	ndev->features =3D ndev->hw_features | NETIF_F_HW_VLAN_CTAG_TX |
> > >  			 NETIF_F_HW_VLAN_CTAG_RX;
> >=20
> > [Severity: Medium]
> > Should this be gated on the PF reporting USO support?
> >=20
> > mana_gd_verify_vf_version() now sends
> > GDMA_DRV_CAP_FLAG_1_UDP_SEGMENTATION_OFFLOAD to the PF in
> > GDMA_DRV_CAP_FLAGS1. However, mana_probe_port() sets NETIF_F_GSO_UDP_L4
> > for every port whatever the PF replies. No matching PF capability bit i=
s
> > defined, and gc->pf_cap_flags1 isn't checked.
> >=20
> > Other optional data path features in this driver check the PF side. DIM
> > does this:
> >=20
> > 	if (gc->pf_cap_flags1 & GDMA_PF_CAP_FLAG_1_DYN_INTERRUPT_MODERATION) {
> > 		cq_spec.req_cq_moderation =3D true;
> >=20
> > CQE8 coalescing does this:
> >=20
> > 	gc->cqe8_coalescing_sup =3D !!(resp.pf_cap_flags1 &
> > 				     MANA_PF_FLAG_1_CQE_8_COALESCING_SUPPORTED);
> >=20
> > HWC_TIMEOUT_RECONFIG is also only used when the PF echoes the driver bi=
t
> > back.
> >=20
> > Take a host or PF that doesn't know bit 35, or doesn't enable UDP LSO f=
or
> > the vPort. The driver would still post SKB_GSO_UDP_L4 WQEs with
> > comp_udp_csum =3D 1 and client_data_unit =3D gso_size. USO is on by def=
ault,
> > so every UDP_SEGMENT sender would be affected.
> >=20
> > Can older hosts handle these WQEs? If not, should NETIF_F_GSO_UDP_L4 on=
ly
> > be advertised when the PF reports support?
> >=20
>=20
> Yes, they can (so no gating is needed here).
>=20
> Hamza
>=20
> > --=20
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261130231409.2567518-1-hamzamahfooz%40linux.microsoft.com


