Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793965;
	b=BlMwlx6Od/oElzSkVsR1TeYHF8EdX73cwD4MbdQmUFoT4EEa/m/kb1IzYJIhK3B/vdu7
	 rYc9GlgD7+9jVZhhWrnCmr5Qtj8ZdFIPZJ34wGtDpPbQRZk0t+bGPaYXBnBFYSx8ubqRf
	 vGv4EAdGiVU24moGDCy+YFPhMUiVdK3q/g4XtwsPMNcWaUSrBLOZElRGpIMJqHuutXKa3
	 v9W7FQUNgnSQdgKTKNhoot78A6iZMQ6jMi+4oQ5rIreKgxYDP0dwcjJnImPooI0/ia7DI
	 DzVgxY4HLE4bwkxOElDASlNh4ybRahkwTrcvRB3/k9MP33Y+fLqr6OdDCL6XNQW2Gzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793965;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=8I8w4Dj1r2M5WdeOy9N9N2i4QwywWiq2A41EgHf2w2U=;
	b=UTt/irwQ+VHt3Rm0nESempreBGK8mSg1nMzc4mdOyQhZ1RESdQKptP8MiinTi0iDz9nC
	 2xze8uawXiVZTAgjYbz3AtSTfCOpt2RRu7f6jtgJD+wUt89sh5s0qc9b1EFMf1Z0Iiejl
	 gAP4dnF3C8UWXv+rGN3NBMp9EdjIjZQcuZIpZ+C1pFQJA1JJFpk4iAJ+bFeppYjzZnQ+c
	 WDjd8XasKxo++x1jGzeHh+HjDAvwjmWOLO5bUy5AtPIOX6dwZlsPvqDJdc2OauDP/8X55
	 L+Utp20VHcrcdE37BMkU+BDrRQoqJ241F0lwhQErkZNzYguWHJYJk3JBpFvPevjdGLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgpSaXPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A548C606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 19:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgpSaXPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8264A1F000D9;
	Sun, 20 Dec 2026 19:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793965;
	bh=8I8w4Dj1r2M5WdeOy9N9N2i4QwywWiq2A41EgHf2w2U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QgpSaXPCXFj4nltEpajGPxYrldmKK4FfWEmnDxr1g1W0vQIk0Ha636Yh+JSCWg8aT
	 kITaoOCrrGBG2FBWP0yY3bvIexLCqGbQnfHdVU5JbbhfPtrBvPFnq1556gZpS6j2KE
	 4v4mweg0Ft4e58vvxMhlUtycPl9Y8uovGpkqH2Bf39OakeZwOLW1qR53XPDftK38cT
	 XD/xh9TlQoyiVe4A+yWDhAGk7RwzoCzPYeKlaYgI9Yn4c0PBULHqrqR4FD/rpRRGmb
	 V9rm737q+9vgYWyPFMRhmfX46emu0nzJkuUnsmeSk5Cv16PleW6k/Ge5UQQWfFl4Io
	 mEIQp1o5nCkAw==
From: Leon Romanovsky <leon@kernel.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Abhijit Gangurde <abhijit.gangurde@amd.com>, 
 Allen Hubbe <allen.hubbe@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andrew Boyer <andrew.boyer@amd.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261216103529.208499-2-fourier.thomas@gmail.com>
References: <20261216103529.208499-2-fourier.thomas@gmail.com>
Subject: Re: [PATCH net,v3] RDMA/ionic: sync the page table for the device
 after filling it
Message-Id: <179779396000.119901.13613331285035277593.b4-ty@b4>
Date: Sun, 20 Dec 2026 21:12:40 +0200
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


On Wed, 16 Dec 2026 11:35:27 +0100, Thomas Fourier wrote:
> ionic_tbl_buf_alloc() maps the page table buffer with dma_map_single()
> before it is filled, and ionic_pgtbl_init() then writes the page
> addresses into it with the CPU (ionic_pgtbl_umem()/ionic_pgtbl_page())
> without syncing it for the device. The device may read the
> uninitialized kmalloc() memory.
> 
> Split the buf->tbl_buf allocation and DMA mapping to fill buf->tbl_buf
> before DMA-mapping it. Change the err_unbuf error path as it does not
> need to unmap buf->tbl_buf.
> 
> [...]

Applied, thanks!

[1/1] RDMA/ionic: sync the page table for the device after filling it
      https://git.kernel.org/rdma/rdma/c/c35caaedc45786

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

