Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307415;
	b=Akpz9rmBgZ9BfNp8DWttXVjaMf9h3QRZCtPDtGWB1nMbJP/hYgUpjrLxNLiCt6CUMfkU
	 tBVmWW2lj9Pycaj1lorMnnyLPZtfWaTd+4FYh2r0muDfu2sXbqL4Dr4hpU1JHkQCQpXp/
	 Zrjif/8vVNa8PdUHTTOOClhW2dKW3zanxvAs5SjVF1UHRQGTM1bqDtDRqwuAQroOly3pf
	 ehum1d3rhafVVdFpIg372kUVbWZEnBjl6rHLSeWxSOG9xF0krvtTrVwI5dq7m3EemyUZA
	 lsxGiEqzdilo9+YM4G+oOjHesBp1gzyDoA6EobrPcnW6hIp4x209UIvhKKaYer8WAcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307415;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Pv72PDp3RnQhIjBwoNUhQu9Hy/FXeUXGZrFkNxeI7xA=;
	b=14pICgFsVX73FpJ0vXNYAetbXtMpBfenTPdVv3bk8yK5BdLa39aP+Cgj7cCTbcGrcsgg
	 Gu4A/Uz4mi9+R1/jDTCGtYjUn+BD8PZXsSX//cA4SXT76ql2np7kSUguSbRVTotiJJoQw
	 85h0M3/SruFtzaEsAQUrU9OLzt6gYtdlOCe05HUeLqALzMkkSYRl8J8r43Eujhe55Y1Kr
	 vpRT5EZTDTjaFZ4Xv4fG0DDRpTVgpXYZBe7T1Niy0ODInIRb76iDZWc/ZEuqnv3F92ufD
	 P9c3mdAX/NY3XUViAHuJVulGbh6Hwf2d6fYnSWAouIqg8XuyehN1KiuoJOtaAoqvzGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=WtWxGPcs;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBB3606A31A;
	Sat, 26 Dec 2026 17:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=WtWxGPcs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798307412; bh=CvltzSaSBL7N+hA/WORVqXDGPwgbEd3lE8gCfhi7aGk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WtWxGPcsCjmUhE08DvsHYIX0mNSwoPgra+jgIRJjZghb5JEpyDjl8bdKqgupPUxO1
	 3U2oh9G7ppfPwan+eEc/AdqLEjQVsneYr4DJHfLbNWQ9+IjVmF4EwFse+5epM29dsS
	 zKgD1hBFQ4wkQE9ZfCUDChpPrTNvRQ4l9okjYMzOsTcPOgF74WLmZt+6YADXKRNGm9
	 fISV/2rZOFeBv8w1yW1O6QPdZ37nPnSnGQUTrRzL/7ryxHk0jxMkULiwlEjzbqkXAf
	 QZRRpCgwITqHzOawFTSsorGIWYSiV/zHHb+rN+0bFeWCwqAgw4qhjORnH72QzH3lQO
	 4T3rJQjw07qyw==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 6751844C025D;
	Sat, 26 Dec 2026 18:50:11 +0100 (CET)
Message-ID: <0f00aa71-160d-4114-811b-3d66e55c2675@corp.free.fr>
Date: Sat, 26 Dec 2026 18:50:10 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/2] net/mlx5e: IPsec, fix oops on xmit with the SA
 of another device
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, cjubran@nvidia.com, willemb@google.com,
 jarod@redhat.com, jv@jvosburgh.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261223001236.2696968-3-acassen@corp.free.fr>
 <179815757349.179043.17282079642572043257@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179815757349.179043.17282079642572043257@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/25/26 01:12, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> This isn't a bug introduced by this patch, but the root cause described
> here is in validate_xmit_xfrm(). Can the same reproducer still oops on
> other drivers?
> 
> net/xfrm/xfrm_device.c:validate_xmit_xfrm() {
>      ...
> 	if (!xo || (xo->flags & XFRM_XMIT))
> 		return skb;
>      ...
> }
> 
> Take a mirred redirect to a cxgb4 netdev. cxgb4_eth_xmit() passes any
> xfrm_offload() skb without gso_size to ch_ipsec_xmit() in
> drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c:
> 
> ch_ipsec_xmit() {
>      ...
> 	if (!x->xso.offload_handle)
> 		return NETDEV_TX_BUSY;
> 
> 	sa_entry = (struct ipsec_sa_entry *)x->xso.offload_handle;
>      ...
> 	flits = calc_tx_sec_flits(skb, sa_entry, &immediate);
>      ...
> }
> 
> The octeontx2 cn10k path looks similar. otx2_sq_append_skb() calls
> cn10k_ipsec_transmit() in
> drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c:
> 
> cn10k_ipsec_transmit() {
>      ...
> 	sa_info = (struct qmem *)x->xso.offload_handle;
> 	if (!sa_info)
> 		goto drop;
>      ...
> 	inst.cptr = sa_info->iova;
>      ...
> }
> 
> In both drivers, a netdevsim handle such as 0x80000000|idx would be
> dereferenced as a kernel pointer.
> 
> The failover case looks affected too. bond_ipsec_del_sa_all() calls
> xdo_dev_state_free() before the new slave installs a new handle, and
> chcr kfree()s its sa_entry there. Packets still queued on the old slave
> could then read freed memory.
> 
> Would dropping XFRM_XMIT skbs whose x->xso.real_dev != dev in
> validate_xmit_xfrm() fix this for all drivers?


It is the place for it, it already drops a packet offload packet on the 
wrong device. I run a patch there that drops a packet with XFRM_XMIT 
unless the device is xso.dev or one of its slaves. The reproducer of 
patch 2 then no longer reaches the stock mlx5 driver.


> If the fix stays
> mlx5-only, could the commit message say that other drivers are still
> affected, so backporters know?


Yes by the code... ch_ipsec and octeontx2-pf cast the handle the same 
way. I didnt run them and I prefer not to name them in an mlx5 fix. The 
test in validate_xmit_xfrm() would cover this case for them.


> Can this repeat AES-GCM nonces under the mlx5
> SA's key?


It needs two TX SA with the same addresses & SPI in one netns. It does 
not depend on this patch. With the SA of another mlx5 port the stock 
driver writes the same IV.


> Would it work to drop the skb here on a mismatch, by checking
> x->xso.real_dev == netdev or by looking up the handle in
> priv->ipsec->sadb?


Not in the driver. Only bonding writes xso.real_dev. It is NULL for an 
SA added on the mlx5 netdev. include/net/xfrm.h asks drivers not to use 
it nor xso.dev. sadb is indexed by the IPsec object id which is stored 
in the entry that the handle points to.

pw-bot: cr



