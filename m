Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885563;
	b=tloKS6Jqk6y+OpGIe+7KYmvooCM8kE2mYAJra+oDvRyebCcRsk/OyjB2uklusaLEWEv1
	 wGp1v5xykNxFThA+5cIFBaPFuQUtQfkBY6LuZ1zX9LVXcfOya84VAVEd6+RXgJDSo6vLb
	 hhQQIMgL95/tAXFFJwAXrfWiMpsonZHmDTX2Yz7SdbyXUXtjk4HEXhUXjKbunZitoT2z6
	 h7JpHnMGftJU9Qu+USwuUhsFlg2dCFUkpExxsEMCwk7G/3/ErZ2pP/xd2z4lQgsbVOp4z
	 pVE1Z2Rx0ZssE3axs04XsRE1vuhfzHWr0B+aoOwu5g6EvabP3cHbFOtscGe0/02ifXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885563;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xApdee38pM7gyeOIGGiIvFKU04kn7dnCEletHkE8UEs=;
	b=cl79Cn7UJLkTdH7K+IsZzfu/+oZ8aL6EthhCcn7IWsVRVbNQC7p57SAPYN1ERYnRiFcU
	 yG3wYX7PaTPn/t0xBiaeQgwE8FyAFtFnq0kXfcyX492bKt9pcU+oUXLDvf/EE5u4rIlmQ
	 KDAOqvcO95BpO9zLvHaTC1iKCpft9BjiED2+MyM3+O2BLR6K2LaZxeUnD8GLMT0BtcPPQ
	 alGnbrOz+FT2xH4pJWiIF0WQTnIOlCwK1mFabk9nqzzAaqEUig4tQBm6kRmVCyjsBgIyV
	 LfDNHK6WcES6QDJ6VrXDMWMshqZzj5gTldpW+p3qNIvmLGFIsJC8rEibYbYcH8fDlag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OWKBY6/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4230606A33A;
	Mon, 21 Dec 2026 20:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWKBY6/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7031F000D9;
	Mon, 21 Dec 2026 20:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885562;
	bh=xApdee38pM7gyeOIGGiIvFKU04kn7dnCEletHkE8UEs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OWKBY6/PIrAQbfsRXOqwz7SAZISkZvr0niDfWOz8J9C8dWovfT+e5AFiMy1M1CpCs
	 H61rCErV8Y63k4xmeTBPl4rFd65zllLqdWLQKNhfQ2T6iXF6HULNIeyivNbQfPSjHu
	 dMky9Z9lYQERJRyr4Wmgdpq3cSPiHEGT0dQ7ecrlfl79+X58QDMe6ZXIJ53VVUpk/B
	 MpsvpZ5XWwRFBMKtFpuorrbbBATau2DnWCgTtS/GH1ai25oHnhyHrjHAx7jTyhb69V
	 eAVV/wzT1DYpI/3Ef92QcIJ1O8GUfUSMvx5Y3kZa2kFZmm+dqhNI9KXU8KMZwoNC3i
	 Z7kQ7+CpDcDyg==
Subject: Re: [PATCH net-next v3 15/15] Documentation: xsk: Describe explicit
 chunk return
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, donald.hunter@gmail.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, corbet@lwn.net,
 saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, alexanderduyck@fb.com, daniel@iogearbox.net,
 razor@blackwall.org, hawk@kernel.org, ilias.apalodimas@linaro.org,
 ast@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stuclar@meta.com, ripatel@wii.dev, horms@kernel.org,
 sdf@fomichev.me, almasrymina@google.com, dtatulea@nvidia.com,
 skhan@linuxfoundation.org, rdunlap@infradead.org, kernel-team@meta.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mike.marciniszyn@gmail.com, dw@davidwei.uk, cuitao@kylinos.cn,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Mon, 21 Dec 2026 20:39:19 +0000
Message-ID: <179788555996.3133.8446959772471152157@kernel.org>
In-Reply-To: <20261218133846.1145413-16-bjorn@kernel.org>
References: <20261218133846.1145413-16-bjorn@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The intro of the new 'Explicit Chunk Return' section in
  Documentation/networking/af_xdp.rst (line 782-783) says: "The UMEM…
- [Low] The 'Receiving' subsection of the new 'Explicit Chunk Return'
  section (af_xdp.rst lines 855-857) says that XDP_PKT_CONTD chains the…

--

Documentation: xsk: Describe explicit chunk return

This adds an "Explicit Chunk Return" section to af_xdp.rst for the
XDP_UMEM_EXPLICIT_RETURN UMEM mode. It covers setup and its errors, the
XDP program rules, receive and chunk return, and need_wakeup. It also
covers the driver requirements and TX of received buffers.

> diff --git a/Documentation/networking/af_xdp.rst b/Documentation/networking/af_xdp.rst
> index 538e71adb7593..6434b9605ea4a 100644
> --- a/Documentation/networking/af_xdp.rst
> +++ b/Documentation/networking/af_xdp.rst

[ ... ]

> @@ -761,6 +763,195 @@ processing. Note that the Tx batch API guarantees that it will provide
>  a batch of Tx descriptors that ends with full packet at the end. This
>  to facilitate extending a zero-copy driver with multi-buffer support.
>  
> +Explicit Chunk Return
> +=====================
> +

[ ... ]

> +The UMEM backs the page pools of the bound queue through a memory
> +provider, so the driver needs no AF_XDP code. A driver supports the
> +mode if it runs native XDP with XDP_REDIRECT, takes its receive
> +buffers from a page pool that allows such providers, and can restart a
> +queue.

[Severity: Low]
Is "the driver needs no AF_XDP code" accurate?

The Drivers subsection later in this section says a driver opts in with
PP_FLAG_ALLOW_XSK_NETMEM. It also says the driver:

  - lets only one context at a time use the buffers of the queue
  - fills the rings outside the NAPI only under the instance lock
  - runs the NAPI once after the queue starts
  - sizes each page pool in the pages its rings may post

The Setting up subsection also says that, while the device is down, a
driver may refuse a larger RX ring or MTU with EBUSY.

The in-tree drivers also have code just for this provider. In fbnic,
fbnic_txrx.c sizes the page pool for xsk_mp queues:

    if (netif_rxq_has_xsk_mp(fbn->netdev, rxq_idx))
        pp_params.pool_size = fbnic_bdq_pages(fbn->hpq_size,
                                              fbn->ppq_size);

fbnic_ethtool.c returns -EBUSY when dev_has_xsk_mp() is true and the
BDQs would grow while the device is down.

In mlx5, en_main.c adds mlx5e_xsk_mp_busy() and mlx5e_xsk_mp_rq_grows().
It also skips the min-WQE wait for xsk_mp queues and disables
defer_close when dev_has_xsk_mp() is true. en_rx.c has its own
xsk_mp_key paths.

Would "the driver needs no separate AF_XDP zero-copy receive path" be
closer to what is meant here?

[ ... ]

> +Receiving
> +---------
> +
> +A FILL entry hands a whole chunk to the kernel, by its address. Each
> +buffer of a packet becomes one RX descriptor that points at the data,
> +anywhere in a chunk, and XDP_PKT_CONTD chains the buffers of a packet
> +as described in the multi-buffer section. The device leaves the

[Severity: Low]
This points to the multi-buffer section, but that section is not
qualified for this mode. Some of its general rules no longer hold here.

Its definitions say:

  * A descriptor in one of the AF_XDP rings always refers to a single
    frame. In the case the packet consists of a single frame, the
    descriptor refers to the whole packet.

Its RX description says:

  When a descriptor with XDP_PKT_CONTD == 0 is received, it
  means that this is the last buffer of the packet.

Its RX sample also derives end of packet the same way and then recycles
desc->addr into the FILL ring:

    bool eop = !(desc->options & XDP_PKT_CONTD);

In this mode, xsk_mp_return() in net/xdp/xsk_mp.c posts return-only
descriptors between packets:

    __xskq_prod_reserve_desc(xs->rx, (u64)net_iov_idx(niov) << PAGE_SHIFT,
                             0, XDP_RX_CHUNK_RETURNED);

Such a descriptor has length zero and no XDP_PKT_CONTD. It belongs to no
packet and refers to a chunk, not a frame. An RX loop written from the
multi-buffer section would take it for a complete zero-length packet.

Should the multi-buffer section note the XDP_UMEM_EXPLICIT_RETURN
exception? Or should this text point to it with a qualification that
the zero-length descriptors in the table below follow different rules?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218133846.1145413-1-bjorn%40kernel.org
