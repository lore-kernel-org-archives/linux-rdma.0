Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124263;
	b=m8oS2A73hz26n1Ie7RxfMfCwZililqZXTEt+jxSWac38qTM+fTG96F3dtBbwws+ZyHp8
	 rwdm0VqOu3DWLGQk2+Xtx5vfJYgG5UVMB6eBazBJnRPdTwcHlOW+jgMyw0uo2afXD4R/H
	 TCkemKdt6w8MZ1p7E35T4pYtVfiKNDN8ip037O97EK72yNU4eSJsvOQTie06yMLYY5a8h
	 qDL1VQKGWyjiih2eZLGmlrBovkEpAQfrRXPiWw4UmdJr62MCi/O+hjjkVwxAVp7k38w0Z
	 3+IbavwTNBlCZOFI8aOHa2qeO10bj7/cPmX1tiy6t7hKiftvc6PxmFnrcNOPTI2xE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124263;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Rf+cl96esiy+k27W3BaTCuU+5saUUDAjz/Y38+RCYZA=;
	b=M/+a8JQ5W4f4MQXcaGuIxAa3OVe/Xa3qUlfr6DiHK9DOrGaAOS38eD0yqhg7+RUuYHZZ
	 mtIeL7mVDRH5jAPURmVTQPvQ0ruD8G/RKulUDhpVAVYwwDdEah88FJWCyq7VSJbZcBzmV
	 ZqTfPsUPwVjw1as+GI2NL1Z4aVbzdpyutC6yAywbEqMIXBW+p5AlHRC7upKs+IEBguWI/
	 xzWa/SNd5LpkxTnEu31XyrHHjOKE0sgRCks6BVuLdbW+p5B56r2cfzcwtnIZ1aDaTHc0Z
	 oj0evvpPn8AJ/o4cgiNP3z/dXoZsZckYnIl9Ie7kZuWGgqlhQFVIC6TFn6V5vjk7gwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG8J3Q+L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA8660A2604;
	Sun, 13 Dec 2026 01:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG8J3Q+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5577D1F0156B;
	Sun, 13 Dec 2026 01:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124263;
	bh=Rf+cl96esiy+k27W3BaTCuU+5saUUDAjz/Y38+RCYZA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dG8J3Q+LC6MSs2zc+4ZxReyQdjy605klVCnJN42H8PSIy3nQPl5NHEXA95aNzjr9o
	 tg+/Ia0jj/1O/TS8KkwOzqTcoBWFtSNzhQkSICwaIsP4WuYE1NqLT0fu1b8+2ghiwQ
	 2X5y0Kh74hep3wF8WrAxdUkGpG+9DJpmBAgbvYZCn5NHMEVeuo8W+WskLHkE5soZ+f
	 vm2oLPifqQue89T0kDiEvq2l7u2CCUFo6NcLcvBY/VVMArWI627ROo0WTi0FIuv7Nb
	 J3zFsMhemEqWmXL6J5zCl5ixBbkjQ4pw3mqjVth7BaMS/33E9lEGI+IWtWYzvviQrT
	 EqK+H+VHUGfuA==
Subject: Re: [PATCH net v2] net: mana: use software GSO for skbs that the
 hardware can't segment
From: netdev-bot+sashiko@kernel.org
To: hamza@kernel.org
Cc: netdev@vger.kernel.org, haiyangz@microsoft.com, wei.liu@kernel.org,
 decui@microsoft.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, weh@microsoft.com,
 kotaranov@microsoft.com, willemb@google.com, horms@kernel.org,
 stephen@networkplumber.org, linux-hyperv@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org,
 netdev-bot+sashiko@kernel.org
Date: Sun, 13 Dec 2026 01:11:01 +0000
Message-ID: <179712426177.3136.15594188673367406776@kernel.org>
In-Reply-To: <20261212010807.1539551-1-hamza@kernel.org>
References: <20261212010807.1539551-1-hamza@kernel.org>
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

- [Medium] The new MSS guard in mana_features_check()
  (`skb_shinfo(skb)->gso_size > READ_ONCE(ndev->mtu)`) only stops the…

--

net: mana: use software GSO for skbs that the hardware can't segment

This patch clears the GSO features in mana_features_check() when an skb's
gso_size is above the MTU. For skbs that aren't IPv4/IPv6, or that carry a
VLAN tag the device can't insert, it clears both the GSO and checksum
offload features. It also builds mana_features_check() unconditionally and
advertises a new GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION capability to the
PF.

Closes: https://lore.kernel.org/r/179633972649.3146.6197822221634880833@kernel.org/

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> index 95bf153c3e1a8..4c61b89b258ad 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c

[ ... ]

> @@ -612,10 +612,29 @@ static netdev_features_t mana_features_check(struct sk_buff *skb,
>  		 */
>  		features &= ~NETIF_F_GSO_MASK;
>  	}
> -	return features;
> -}
>  #endif
>  
> +	/* The HW stops the SQ if the MSS is larger than its maximum payload
> +	 * size. The MTU never exceeds that.
> +	 */
> +	if (skb_is_gso(skb) &&
> +	    skb_shinfo(skb)->gso_size > READ_ONCE(ndev->mtu))
> +		features &= ~NETIF_F_GSO_MASK;

[Severity: Medium]
Does this check fully cover the 14-bit MSS truncation described in the
commit message?

The commit message says:

    The MSS field is also only 14 bits wide, so a gso_size of 16384 is
    sent as an MSS of 0.

and:

    The MTU never exceeds the hardware limit, so it works as the gso_size
    limit

The MTU ceiling, however, comes from a PF-reported value that is only
checked against a lower bound. mana_query_device_cfg() accepts any
resp.adapter_mtu that is at least ETH_MIN_MTU + ETH_HLEN:

drivers/net/ethernet/microsoft/mana/mana_en.c:mana_query_device_cfg() {
    ...
		} else if (resp.adapter_mtu < ETH_MIN_MTU + ETH_HLEN) {
			dev_err(dev, "Adapter MTU too small: %u\n",
				resp.adapter_mtu);
			return -EPROTO;
		} else {
			gc->adapter_mtu = resp.adapter_mtu;
		}
    ...
}

mana_probe_port() then sets the ceiling directly from that value, and so
does mana_bpf.c:

	ndev->max_mtu = gc->adapter_mtu - ETH_HLEN;

On the xmit side, __mana_start_xmit() passes gso_size through without a
mask:

	pkg.wqe_req.client_data_unit = skb_shinfo(skb)->gso_size;

mana_gd_post_work_request() then stores it in the 14-bit field of
struct gdma_wqe:

	header->client_data_unit = wqe_req->client_data_unit;

	u32 client_data_unit	:14;

Suppose the PF reports adapter_mtu >= 16398. The MTU can then be set to
16384 or more. A GSO skb with a gso_size of 16384, 32768 or 49152 would
pass this check and reach the hardware with an MSS of 0. Any other
gso_size of 16384 or more would wrap to a small, wrong MSS.

This needs the PF to report an L2 MTU above the 9K jumbo limit the commit
message mentions, so it may not be reachable with current firmware.

The comment on the new capability flag in include/net/mana/gdma.h also
tells the PF:

    Driver never posts an LSO WQE with an MSS of 0 or above the MTU

Could gso_size also be bounded by the field width, for example by checking
it against min(mtu, GENMASK(13, 0))? Clamping max_mtu at probe time would
also work. Either way, the guarantee would no longer depend on the adapter_mtu
value the firmware supplies.

> +
> +	/* __mana_start_xmit() can only offload checksums and segmentation
> +	 * for IPv4 and IPv6 skbs. That rules out an skb with a tag that the
> +	 * device can't insert, which validate_xmit_vlan() pushes into the
> +	 * packet after this.
> +	 */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212010807.1539551-1-hamza%40kernel.org
