Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338826;
	b=nSIosA/j3nw+gUNnoftrNGG1VaweO3gEDBSUzPt2y0knWZdCNCJUWr1N5kWNzRH0mLi8
	 Ul9PKj7zCYPHJtERuDUEZb2xGSwijGjJUE+Wl4NcGTXLnIdRz0aBnacR26JFBt3URafIN
	 Edt+u7AJPJ6Ji5IfU0DxMbU+m+zizKVoaslcztnosPDHgaBU06IvYuCKf9rngiqKHceXn
	 jVT3sOcf8iGl3x0m29Xn2ODyuIRfv+uMO0s+3wSvocHNj2diZhxofgvak93+RjrNYM2HV
	 iP6GCdnrHEEYcFJpdtnay/v6UOVqwOOKTu3MRKg2x+zkqWwghSZ00HvWplSk7J+m/6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338826;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=6Gkl1QLhXkqA4l7Hib1qtfr8tGIz3AcOAOcNHuCjfzA=;
	b=XU7AYI/L6xCYlEKfUTeX1EFJmfjguoFW5/gWBljWGkKjBegqZ6ugupjakDJGje76R9Jx
	 GJG279PNU0q2igjbRyBeTzgCbg3bs/N25TEm+oviyJQtMzOZeyPT+poWTTy0YhuPddcvq
	 Lc7rB6PBHUCfs8Uy4+M/7EjGs78xeV+VxmtdHLMwIrprX7H9smm1xbgQWhZqciiBAlfZm
	 IVOlMENCGv8ypBbqg282c0jf6aCbxsh4Jl+jtp6mm2v5ht7oL6Ia0AINAqpk+5ZbDCO/6
	 ZEQtaDrpbdzPlymRQyolnK3B4m9wxpcFlNl+RYGx2NYJZUexL6QZ/XKwGOSP6eGo51Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJbcIIem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75787606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 12:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJbcIIem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47AB71F00936;
	Tue, 15 Dec 2026 12:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338826;
	bh=6Gkl1QLhXkqA4l7Hib1qtfr8tGIz3AcOAOcNHuCjfzA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cJbcIIemDT/2kSZe0H13yUlCsktLX0FXIriSimUfYwXLNXvFAHRpXpeeS73PloKIj
	 oUPE42QRwvi7r/fwedKewT+CRLHlRJUGjKAX1IHe/ZR+kdslX5+OJ/sGzvhMUPALzS
	 O9q/UoVGDbLET3J+da5A+smLahbmpE1I0auxajGTLrnqEPurJMICSqlpYleKAdnGbz
	 hRxaDnmSXRGKWVfk4efh4WqFQ7Cj/SHPrdR9xxhW0WCHMUJxqoIRtpo+r1NkH+nGAG
	 FbpJmyNmaqeEOCGmO5YVjubpu+uCu3aCE7bJFTbNwI8IhwCXVjZjNpi4hGHvT/Z5QL
	 e0bEp/S+lc37g==
From: Leon Romanovsky <leon@kernel.org>
To: sagi@grimberg.me, mgurtovoy@nvidia.com, jgg@ziepe.ca, 
 ogerlitz@voltaire.com, rolandd@cisco.com, Wanhui Fu <fuwh1120@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261204074620.1573327-1-fuwh1120@163.com>
References: <20261204074620.1573327-1-fuwh1120@163.com>
Subject: Re: [PATCH] RDMA/iser: Fix a resource leak in iser_send_data_out()
Message-Id: <179733882153.62912.17045637729825398862.b4-ty@b4>
Date: Tue, 15 Dec 2026 14:47:01 +0200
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


On Fri, 04 Dec 2026 15:46:20 +0800, Wanhui Fu wrote:
> iser_initialize_task_headers() maps tx descriptor address
> but leaves the mapping active if data range is invalid or
> post fails. Fix this by calling ib_dma_unmap_single() on
> error path.
> 
> Found by a self-developed static analysis tool and compile-
> test passed.
> 
> [...]

Applied, thanks!

[1/1] RDMA/iser: Fix a resource leak in iser_send_data_out()
      https://git.kernel.org/rdma/rdma/c/bf6a34242002da

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

