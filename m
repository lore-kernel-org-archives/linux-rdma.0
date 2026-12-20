Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759825;
	b=p7omJ19DQ5DEJelzxrObdiPaqgK3uV1cI0MWFeOx3qUQipTkuVCRpyVG4nAGgZKxfDwG
	 cUnqMm7vjvpBXP4PfVRvkswCNAYr1j7/libvnnUs5zZRBHon40xxK7xtDr/+6cvfn27dK
	 wT/OwU9QldHktzzOtprP+siUiuJ4y7H97nJ1xTBb1SSq+G6+AJPpFi11Rl73WzPN2IiSO
	 qWFdXm+cB8iXTjqE2rxpFu/kyW0JGCXFfcHAAtweigXniLtBa4IZZQmQRwrEK/hlo9IU9
	 vcH3P9y1TVtVFpvs/IAd8vmx9LmXx/FucV1JX1rufJkp2JRwkYWWJN87JtiGPwBKoeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759825;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=o6KVUOSBdOpRw4brSlQn/VE4euxNU25bWQ+KoTdU8A4=;
	b=UPve/hr2qZ2e43q739LbFldyYDg1O1OcfgbsG8KiEjfcVwvbpCRDnsdPuwxK0kV3UTtB
	 07GoBymS1JHGDoEmXE1pMA7IKnHDd5N7IVHBGxAOTw2PPb4lCvGFbj6EZGdtD0WDtFsiP
	 rarC0CEFosWIGi+uVTLrFuxy9W1YrzNvcms/P//DxhVp5YNOvt+KdaG7JEh6JGKr83Cen
	 JOgcty3x8WdBB9TEiPYhDeZ54TdSs81lTDO04ub6VFd17fk74C4+LC1sHkCtIO3ZHn8YZ
	 bqg9xFzguVluFUT0gf3N2AwlgIKTi0xBIz/9zgVSn1WIX8ZKwE6IunSLJgPpp79+5ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yu8qd1Wa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DC9606A31A;
	Sun, 20 Dec 2026 09:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yu8qd1Wa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677321F000D9;
	Sun, 20 Dec 2026 09:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797759825;
	bh=o6KVUOSBdOpRw4brSlQn/VE4euxNU25bWQ+KoTdU8A4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Yu8qd1WaDxnVmBKPLd7/bUDTT+DhAg5y2H5r5NzJRAXnxI8KSxoxcq1DaVwMmN+Gy
	 Bmfx02Sl+fyiEQmvRZsi9ynlLjWkxgFJ0mxERd22BLBMc0vIa7OExEKaz0oMUx3KIo
	 MRmxlM4CYMPvvfNHaMm2Iwpp7adUh0TTQPzeua7qni32YWQ1iNG1nzZIi0m9FyK7/d
	 mTL9VzTzECec24A9Q5Adu4hm7D5beVIVlmUQ548q8JZF86J+KtAzZj6jorbLFaxfQp
	 8Ny6sfhpLDuQ0gwEZlriMqIxfdFG9A3OGHR+ddPaURR1ACCLZhOI+qUuKtqu/Dfods
	 o5+kDkjZhjfUA==
From: Leon Romanovsky <leon@kernel.org>
To: selvin.xavier@broadcom.com, jgg@ziepe.ca, 
 Serhat Kumral <serhatkumral1@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216103253.13501-1-serhatkumral1@gmail.com>
References: <20261216103253.13501-1-serhatkumral1@gmail.com>
Subject: Re: [PATCH rdma-next v2] RDMA/ocrdma: Destroy the EQ when
 request_irq() fails
Message-Id: <179775982052.32412.11501871452914534272.b4-ty@b4>
Date: Sun, 20 Dec 2026 11:43:40 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Wed, 16 Dec 2026 13:32:53 +0300, Serhat Kumral wrote:
> In ocrdma_create_eqs(), if request_irq() fails for the i-th EQ, the
> function jumps to done without incrementing dev->eq_cnt. Because
> ocrdma_destroy_eqs() only cleans up EQs in the range 0 .. dev->eq_cnt - 1
> before freeing dev->eq_tbl, the i-th EQ's DMA memory and hardware EQ
> can be leaked.
> 
> Call _ocrdma_destroy_eq() for the i-th EQ on the request_irq() error
> path before jumping to done. Use it instead of ocrdma_destroy_eq() to
> avoid free_irq() on an IRQ that was never requested.
> 
> [...]

Applied, thanks!

[1/1] RDMA/ocrdma: Destroy the EQ when request_irq() fails
      https://git.kernel.org/rdma/rdma/c/b4a848d6818c00

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

