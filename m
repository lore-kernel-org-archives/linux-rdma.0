Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306709;
	b=HSasEEOrQedIIkxdQouuRyIZhvUyoQe3RRssA75nMrj8GRyduGMa9neIa/lM0+V6+O+2
	 /1oGHqCMuXeBMvodfQqVMPT8wIR4DKMOdNxZ8DesFImfeOGxWFiumtDDQirHSGY5rKFWY
	 aVSAXtIjTKvplZr0Isq+zCIm6W4b/YSwai+zJ0sfrmNCMk+ojVbQUkklgMwci0u1mCwhp
	 uUqHYx8+gRc4demsyo5TASERL/8Jo2HvUTLfmu8RFwOHXG1JjYydnJRGfVTS51R1QfZ00
	 Ai2BJ+5ntRrd4h4/qApmqWsaoVEbZKg3bqp3fMWvibjgji37YH7xDqknG7lC7bnLKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306709;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=L0S/zGEPg4uWOpeK1EV3sfHkoqWww+f8HWfZDnWmxVg=;
	b=AgSHsZaFCjDNoYoAAG/v/2m+K4UtdrLRUjkp7dxk6WIWsVatesA5seSqPTKD6pkzxuuP
	 1ruvVwo4SD4k1N9sGj6eXJKbA5biLECe2JFSEQcHUXx+x6c38Yg+atsYrE+Sv5Dpg4KGB
	 XaTKS20ZUiEHKBXM0RXtBxGsfnqw62O2VX9RYTwvnh/iRWYEghbxbdq64rLRYmQC3r/qB
	 9FpdT8edq/wvJn4NXSIcuvDSnniHd9WSJBvh9GItlY484Xun7Owyf//J7Y2RY1F/PDhHN
	 SQQ0btJnILlnL4wQo8CPEAQoc2nFFpYeLVjxhabTnT/LbaGTokbitrxwhY3Tkzr+qBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=PjO4mB3G;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E010606A31A;
	Sat, 26 Dec 2026 17:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E010606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=PjO4mB3G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798306706; bh=kCyJgVcJtwmE5EYHKP+4Cmtwshg5WmEqKVZUF0AqBMg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=PjO4mB3G29ysCySagMwSSfBO0783Jav8F5cOXJdc8u0LUHofGsjSfvSm9lqiehNaf
	 DMcJeL6s87M+LBztpMEX4JSRTbgCM9VWVeEzfNr8wJKgyxwwf+jND480MXlcah0H/z
	 PmmaW06p0W4D5p0rorwBK8xai/s+CQX2OkBKZLXADKeSdGGuloqtlGrKrTeeCFkrlP
	 sR00QSmv4rBaJCepLscOk5djkVUHDn7kbNvQZZuzcBD2tJ+NAuwg2BMb3SdSDRMFS4
	 1LC/LLHui0Kt0jw7v9olAAqtWsD2jwqO/Ihkt5iIV6ZJiNpkWGgJZ/veh5nHMDlsGb
	 Ez295sHdFMJ5w==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 4C0F444C0CD0;
	Sat, 26 Dec 2026 18:38:25 +0100 (CET)
Message-ID: <1a86ebd3-7078-48a1-abef-3704d5b976f7@corp.free.fr>
Date: Sat, 26 Dec 2026 18:38:24 +0100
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
Subject: Re: [PATCH net v2 1/2] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, cjubran@nvidia.com, willemb@google.com,
 jarod@redhat.com, jv@jvosburgh.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261223001236.2696968-2-acassen@corp.free.fr>
 <179815757175.179043.4840716732877203402@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179815757175.179043.4840716732877203402@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/25/26 01:12, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Is this check complete? The commit message says the IPsec TX handlers
> are skipped in the same way as validate_xmit_xfrm(), but that function
> returns the skb untouched for two cases:
> 
>      if (xo->flags & XFRM_GRO || x->xso.dir == XFRM_DEV_OFFLOAD_IN)
>          return skb;
> 
> mlx5e_ipsec_skb_is_offload() only covers the second one, so an skb with
> XFRM_GRO set and an SA whose xso.dir is not XFRM_DEV_OFFLOAD_IN is still
> treated as a TX crypto offload request.
> 
> It looks like such an skb can come out of esp6_gro_receive(). That
> function adds the SA to the secpath and sets XFRM_GRO, and then does
> "goto out" rather than "goto out_reset" when esp6_nexthdr_esp_offset()
> returns 0. This can happen for UDP-encapsulated ESP behind an IPv6
> extension header, since the header walk only looks for NEXTHDR_ESP. The
> secpath and XFRM_GRO then stay on the skb. If it is forwarded or
> redirected by TC to an mlx5e device, validate_xmit_xfrm() lets it
> through and there are two outcomes here:
> 
> - For a software RX SA (xso.dir == 0, no offload_handle),
>    mlx5e_ipsec_handle_tx_skb() drops the packet and bumps
>    ipsec_tx_drop_not_ip, instead of sending it without IPsec offload.
> 
> - For an SA created without XFRMA_SA_DIR and offloaded for output, the
>    lookup can match on input as well. mlx5e_ipsec_handle_tx_skb() then
>    trims a trailer based on unauthenticated data and writes an IV into
>    the packet, and mlx5e_ipsec_tx_build_eseg() requests IPsec offload in
>    the WQE. With this patch alone, it can also still reach the NULL
>    sa_entry->set_iv_op call if that SA uses packet offload.
> 
> The next patch in the series removes set_iv_op, but it leaves this
> helper as it is, so the drop and the packet corruption remain.
> 
> Should the helper at least test XFRM_GRO as validate_xmit_xfrm() does?


Yes. It is reproduced with netdevsim. esp6_gro_receive() keeps the 
secpath and XFRM_GRO on that exit. a TC ingress redirect passes the 
packet to xmit with them. v3 will also skip a packet with XFRM_GRO.


> Or would it be more robust to positively identify a TX crypto offload
> request, for example with XFRM_XMIT set in xo->flags, xso.dir ==
> XFRM_DEV_OFFLOAD_OUT and xso.type == XFRM_DEV_OFFLOAD_CRYPTO?


No. v1 tested XFRM_XMIT. A noqueue device passes a packet to the driver 
before esp_xmit() when the xfrm backlog is not empty (review of v1). The 
driver would send it without encryption.
