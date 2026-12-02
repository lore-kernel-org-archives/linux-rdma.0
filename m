Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200506;
	b=XCivs5N1Fp4qe2OnMt2t/gAdWopX5u+iC9m0qbV7EsLpobv4H4DLnY/8LE1p79aqqV1s
	 QYHi6DY9VOJyE0yQYyCqMVoQGnN/0eUpimAPe9bIOWWnBpqwbeXeopB595iwcqr/zJHQn
	 5l/y0Ujym8GChekzD3a2L+OY/WTFt7L10XP1jDWLtgm+nlpOGDlHFwL9Knrp9da9YICCq
	 ES6ZKhb7TFKS9FXQmNPUKvXYcF22UF4YmVeAHAvm992e9buquEil8y5EsQksLvAoD5ETJ
	 ZslgWPxS7tfhTicddLpv2VMyFV9/x98TNxsZn7BCf/3Nxpz3oItvryQujZn3t8CXf2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200506;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=CICe6YaZaeeTb8QoUPnJhokNdd7SCPpH3lu3cMWfr2E=;
	b=NnRfy5eL4nAQaac71IOQPsAnouHA/+ZsbnMG2yrKWF2gL9wuh4tNbn/XK6XOv2DtH3q/
	 XB3ed0ASrGWPIz6nqEXPrP8uBQNZgnikr59oHT1qBQwHyQB3Vj2jKmwQJUM+9LJJmR5V5
	 bsFoMjWfQ7jD+/hvVN6DXm/7I/RjYU8UnfvUSOf8zZoiVYtfjIB7RT6DpHvHPz4YY6SUe
	 h3bFxMlRjiHO2jvUvqIht3LHEi07nTqFJPQ1GYUPE2zeT4wvj8jzbypouDUZ+UWXR4PiQ
	 UBooi7itupxIwA2OMOXDmSIVPkqWMBAsEIAvIMDrHvsJd67cIFrNcgPc1zUvIqm5O4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MG+i/ShT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81DC606A325;
	Wed,  2 Dec 2026 08:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MG+i/ShT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286CC1F00899;
	Wed,  2 Dec 2026 08:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200505;
	bh=CICe6YaZaeeTb8QoUPnJhokNdd7SCPpH3lu3cMWfr2E=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MG+i/ShTiCJNx7Y6bYnvBTrsuvtD98uUuF9NwJGn+K2XYW9gl/PBIu3ON2S69XFxn
	 Noa866y7ADUkOoLVMhBQnFnyDHRV/7/qsgLMjIuJRg8Zqm/ZP43dVnKW3Y+iFJUWJc
	 9hmkWKBbid0OJ7h8dZ/3luYB2W/UZdUTOIO3ASXfsabUFteeC5pu6UG7JeVMxMqQpf
	 vUajt931ipcOpP5NFHnSd414uaZyKC/OerPs1G6Zv986sIShA9lQh94b5ZIb2dySHd
	 kjJFy0Tc2w88gm9Taoo1rjIF5F1xhBYEp+4kUM9GuTWe9c3LvSZsLmLEKrk1/RCVvm
	 iOWWPj+8m9Hnw==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Edward Srouji <edwards@nvidia.com>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <20261130-mlx5-no-warn-page-size-v2-1-319b66de65af@nvidia.com>
References: <20261130-mlx5-no-warn-page-size-v2-1-319b66de65af@nvidia.com>
Subject: Re: [PATCH rdma-next v2] RDMA/mlx5: Don't WARN on a user iova that
 can't be mapped
Message-Id: <179620050254.572428.15567402120581054779.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:35:02 +0200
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


On Mon, 30 Nov 2026 14:24:13 +0200, Edward Srouji wrote:
> alloc_cacheable_mr() and can_use_umr_rereg_pas() warn when no page size
> fits the MR. The WARNs rely on ib_umem_find_best_pgsz() never returning
> 0 for drivers that support PAGE_SIZE, as its kdoc promises.
> 
> commit 09ea6837a043 ("RDMA/umem: Be careful about boundary
> conditions in ib_umem_find_best_pgsz()") broke that promise, the
> function now returns 0 when iova + length overflows. The iova is
> provided by the user on MR registration and rereg, so any user can
> trigger the WARN and panic a system running with panic_on_warn.
> 
> [...]

Applied, thanks!

[1/1] RDMA/mlx5: Don't WARN on a user iova that can't be mapped
      https://git.kernel.org/rdma/rdma/c/a7f7039d3346d9

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

