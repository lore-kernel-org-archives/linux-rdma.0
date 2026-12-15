Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326990;
	b=KkXlfrIQIA/0sBE4XQKq/SuNLrBsGBaTiCYnz4SnaoupZdDCudw2sM1SXJZh38s2bRGs
	 xYgAMdYN9TVm5ypVAqr7NhzUXDqf/faCJ5dQCBbxJNHDhf6+yfAJc37vgw+XXHKoOVRDm
	 VKB3QErtAligNDI2qrtpgKscsZ9Rxdg95wyXFbJeGlimmHLZxwBVCsidQewxd7ZrqZ2sD
	 m1i1p7TpBSAQWWW9+19MlXqL4+8xSKcpx2eSfixJkn7mJGl/U8ihTK3fiRNfa/xLEmfZB
	 6WOJAx4Ni16LiIXQsGQM91e3haMIBkcQife8pUiXpPQL0vscDevK1XDoaa7kVG8sZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326990;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=mMd2RZoIJOl07MhVOuXA7Ak9Aag3bVstyAx8eUI5EUs=;
	b=CwWDkxtkLxjcaiH+KOADcrOhFWIi9krFFtQw3NCyRmVV518y6DoqedMeF4ngOseNESG/
	 Pgb/C0NXlSDBDlys8tJlWjIg1z2EWrVe9hlyfQ2moootC1nwNOXiwscoruajl1NG6NhTX
	 0NZEwPd4KQ9wTCOryDxTSc0jOgT3Q88NAfdIC29Q2r0M6pJDHTHIsw5TSYskAbOTlKH5Z
	 JnZLous9T+p8ABKwQhAYXBcUTX5y9Dl0jNW7jV6/O7TGLC1qwQAu4otNMDw+E3pIlUb5x
	 +bUb/NilKbiHNfNfMED3MKL3HQ+4en5O5oIJl1rr3DSSZ7rvxxz1oX2LshrSNwANFHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLcdkHTo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25431606A326;
	Tue, 15 Dec 2026 09:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLcdkHTo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3F61F00936;
	Tue, 15 Dec 2026 09:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326989;
	bh=mMd2RZoIJOl07MhVOuXA7Ak9Aag3bVstyAx8eUI5EUs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eLcdkHToM0uXqRY1BkxuIRTKBkfg8nLjFMb0N5OQWz92cKSqF0ciWT5JlzAKP4Y2I
	 iEyjiTOb5nvJj/q/XzSyaugfiC8qcpklW+e16mb5QY462SbQcmX6xy9HFxQK9nq0nk
	 Kr4qweijR9j+XoVrfJibWj1bc1TSmBiA86aJiIiE7/DALHEUB9FYvQc1WaxR9Q/IxV
	 8mAtSeRMcn76i9T/755VmnHx2tB7x35nZinWhgHKbrHcHfpAq7nSOPC6H2X3ObDaeh
	 9lNE1R2TQvRCjkI1SC4ftzfTXQzn8lwxPQHPYbSoGYjRiT8POmT/SSxAEmILJ6kjqK
	 7QjZPw7ZbZ0VQ==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, 
 Andrew Stellman <bugs@stellman-greene.com>
Cc: Bernard Metzler <bernard.metzler@linux.dev>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202175345.70627-1-bugs@stellman-greene.com>
References: <20261202175345.70627-1-bugs@stellman-greene.com>
Subject: Re: [PATCH v4 rdma-rc] RDMA/iwcm: Handle CLOSE before passive
 establishment
Message-Id: <179732698525.37716.14543260100471882629.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:29:45 +0200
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


On Wed, 02 Dec 2026 12:53:45 -0500, Andrew Stellman wrote:
> An accepted siw MPA v2 connection enters RDMA mode before it receives
> the peer's RTR frame. If that frame is malformed, siw reports CLOSE
> while the passive IWCM ID is still in CONN_RECV, and cm_close_handler()
> hits the BUG() for unexpected states:
> 
> [    4.767386] ------------[ cut here ]------------
> [    4.767396] kernel BUG at drivers/infiniband/core/iwcm.c:966!
> [    4.767406] Internal error: Oops - BUG: 00000000f2000800 [#1]  SMP
> [    4.770343] Modules linked in:
> [    4.770836] CPU: 0 UID: 0 PID: 60 Comm: kworker/u32:1 Not tainted 7.4.0-rc4-gf93eb7cfc4bf #14 PREEMPT(full)
> [    4.771994] Hardware name: linux,dummy-virt (DT)
> [    4.773423] Workqueue: iw_cm_wq cm_work_handler
> [    4.774044] pstate: 814000c5 (Nzcv daIF +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
> [    4.774971] pc : cm_work_handler+0xf40/0x1098
> [    4.775547] lr : cm_work_handler+0x240/0x1098
> [    4.776080] sp : ffff800080ac79b0
> [    4.776589] x29: ffff800080ac7b60 x28: ffff0000e8473600 x27: ffff0000e6d87a98
> [    4.777487] x26: 0000000000000000 x25: ffff0000e8473948 x24: ffff0000e6d87800
> [    4.778315] x23: ffff0000e8473548 x22: ffff0000e83af000 x21: ffff0000e6d87a90
> [    4.779282] x20: 1ffff00010158f38 x19: ffff0000e6d87800 x18: ffff0000c8726f78
> [    4.780155] x17: ffffd479c0827da0 x16: ffffd479c2b66c44 x15: 0000000000000000
> [    4.784111] x14: 0000000000000000 x13: 0000000000000000 x12: ffff700010158f27
> [    4.784937] x11: 1ffff00010158f26 x10: ffff700010158f26 x9 : dfff800000000000
> [    4.785840] x8 : 0000000000000003 x7 : 0000000000000001 x6 : ffff700010158f26
> [    4.786664] x5 : ffff800080ac7930 x4 : 1fffe0001cdb0f48 x3 : 0000000000000003
> [    4.787577] x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000002
> [    4.788589] Call trace:
> [    4.789495]  cm_work_handler+0xf40/0x1098 (P)
> [    4.790774]  process_one_work+0x5f0/0xcb8
> [    4.791270]  worker_thread+0x3ac/0xaa0
> [    4.791781]  kthread+0x36c/0x420
> [    4.792361]  ret_from_fork+0x10/0x20
> [    4.792811] Code: 978e5ca5 17ffff33 978e5c73 17fffefa (d4210000)
> [    4.793544] ---[ end trace 0000000000000000 ]---
> 
> [...]

Applied, thanks!

[1/1] RDMA/iwcm: Handle CLOSE before passive establishment
      https://git.kernel.org/rdma/rdma/c/5c29a162aa5fee

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

