Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517264;
	b=01vT9+VkXJvpmgD8U0ZTRz3Ox8pQGMT1qMXjAR+0P8/GDjE8jbFQ7yfqSE4ssdKCHHu6
	 qG4yK+nbxo8ojzCzmNv/Rh9h8snYYCSkOreXzhPgdEoFQSBsgtyA6PZK7v+IHrgSq4Lv/
	 GRFcwTkLBfznEYzjqHK5GbcqbQ7sS4eMwq8xwEdcfu3s8YN3v2iy4Jkke9PgbpJvbw62o
	 r7NK0Xzgr0eXw/o1pe3qnax6YDzeRQKRjMa5xdQdsQikkDlbLa4qExOMUp4jySC289WKz
	 Nd8Jf+vBpzFgr8VmZ3x87etTR6dWHaAN+g7vxqeQid0jBWfot9CarvQlfEe9xImHMHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517264;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jpIF0gtcZ35qk5wT8ClG7YYFmD+xI1kUktvdn17YBCY=;
	b=UqLnxyDibxUdHZ3XkOLJ4vjK1RKAmLsXPy8dN1mwAF03d93lG20ZPXKgZTmjdRMUlF6H
	 aFvfs4A4FXyrZvhWnTOCkxxl9P965MlSlohiyAFflmb0Vt2MMuW3zR5eUjhDTj7heWCL4
	 EOY/7r5u3Sgbn3BYW7rFI8ed98M8wyaX3hHE/JK84IGQDe4ZSUtOkD5GlSn2uaP50XFL3
	 JuDAldzLLHEHQM4Nu83ZWv3HUH+d3n+AomhZkw+5avDOpPkQ3oBNrlWOEkdWEG72GIIv1
	 PTqMCpSp0KLhX7mwIG8tVvG2L2zEdxoEpAv/aLdaRmrxtt/eGihze7HmbK4PLT2ySQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEwIv5CY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDAF606A31D;
	Thu, 17 Dec 2026 14:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEwIv5CY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3B811F01564;
	Thu, 17 Dec 2026 14:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517264;
	bh=jpIF0gtcZ35qk5wT8ClG7YYFmD+xI1kUktvdn17YBCY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QEwIv5CYdRDSO8gITBLPjMrHBLVCQ6wQIAyV0v5MHjnTxEXEjz9ukLNx/orxXZfh3
	 kCoRzxaTdlmJ/wdKskG//8xBx32cHYjUhR4szdU3tg99pW8CUW83rkBZjktPuJKTBl
	 01+HcWc6RLanRvnL/F7WiOQ4qMQJ3X8pqQSPnLgWu+HHig1nc4ffPj/iizlH+5mKrt
	 gU5pt/SdNk3k4R5eyJyAHSy0b4VK5qOmGu4iQNZoWNiAvSzagAlsTdY42W7Li+n7c2
	 i8XljECoSbX+UI0J8F+6cPGEmGj7ed/yvql+THSp/KgFyNvlo8vvKpfkHDMc+7x2Ao
	 pwvE5OPQBH2gA==
Date: Thu, 17 Dec 2026 16:21:00 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jacob Moroni <jmoroni@google.com>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca,
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com,
	jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com,
	brianvv@google.com
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
Message-ID: <20261217142100.GZ32164@unreal>
References: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214234204.3449583-1-jmoroni@google.com>

On Mon, Dec 14, 2026 at 11:42:01PM +0000, Jacob Moroni wrote:
> When irdma requests a function reset (for example, after a CQP
> timeout), idpf removes the RDMA aux devices before it triggers the
> HW reset. irdma rejects all CQP commands once a reset is pending,
> so the destroy calls made during device removal either fail, which
> leaks pinned pages, or free memory that the hardware may still be
> using.
> 
> Patch 1 changes idpf to trigger the reset and wait for it to
> complete before the core is deinitialized, and adds an AFTER_RESET
> event to notify irdma once the hardware has been reset. It also
> adds a WARN_REMOVE event that is sent during remove/shutdown so
> that irdma does not wait for an event that can never come.
> 
> Patches 2 and 3 use the events in irdma:
>  - Patch 2 waits for AFTER_RESET when a destroy command fails
>    because of a reset so that memory is only released after the
>    hardware has stopped.
>  - Patch 3 does the same when a dma-buf revoke fails.
> 
> Patches 2 and 3 depend on the events added in patch 1, so I think it
> makes sense for the whole series to go through iwl-net, but please
> let me know if another approach is preferred.
> 
> The wait only applies to idpf. ice and i40e do not send the events
> and are unchanged by this series. They will be addressed
> separately.
> 
> The series relies on "idpf: wait for the reset completed state in
> idpf_check_reset_complete()", which is in dev-queue. Without it,
> idpf_check_reset_complete() can return while the function still
> reads as active, and AFTER_RESET would be sent before the reset has
> taken effect.
> 
> These issues were hit in production when an unrelated device error
> caused a CQP timeout, which then caused irdma to request a reset,
> resulting in the IB device being deregistered while in use. This
> resulted in the IB core warnings being triggered. After digging
> into it (manually), the potential DMA-after-unpin scenario was
> proven with a focused test (all on GEN3 HW).
> 
> Tested on an idpf VF (GEN3 HW) with resets requested through a
> debug hook that simulates a CQP timeout, with the whole series
> applied. The details are in each patch.
> 
> Changes in v3:
>  - Call idpf_ptp_release() before triggering the reset so PTP MMIO
>    accesses and the PTP aux worker do not keep running across reset or
>    after a reset timeout (Sashiko).
>  - Document the device_lock() trade-off for a manual unbind of irdma
>    during a reset in the commit messages of patches 1 and 2, and the
>    dependency on "idpf: wait for the reset completed state in
>    idpf_check_reset_complete()" in patch 1.
>  - Rebased onto the current dev-queue.
> 
> Changes in v2:
>  - idpf sends WARN_REMOVE from idpf_remove() and idpf_shutdown(),
>    and irdma stops waiting when it arrives. This removes a 30 second
>    stall during idpf removal (Sashiko).
>  - ig3rdma_core_remove() only cancels the wait if idpf has not
>    started a reset. If irdma is unbound or unloaded during a reset,
>    the removal now waits for the timeout instead of releasing memory
>    while the hardware may still be running (Sashiko).
>  - Rebased onto the current dev-queue.
> 
> v2: https://lore.kernel.org/r/20261212022755.747945-1-jmoroni@google.com
> v1: https://lore.kernel.org/r/20261209030522.1257086-1-jmoroni@google.com
> 
> Jacob Moroni (3):
>   idpf: reset the device before removing the RDMA aux devices
>   RDMA/irdma: Wait for reset completion before releasing memory
>   RDMA/irdma: Wait for the reset when a dma-buf revoke fails

Please don't target RDMA patches or series at mailing lists outside the RDMA
lists. CC them or add them to the To line instead.

Thanks
