Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199373;
	b=U3/KvhfwwR3jeEYRDIUmTOlT4d69l3XYJLLxGsAB+Jm+34Xmp0UvWr4J5Uhwfl4zCB4S
	 tGoaLqrA0p87yBAMX/aqH8l/NQCZFZgBgAEvxX6QFFRgPuGjHl0ypTbFJhvbtiaFQlWVp
	 4FCZ5Ai8+E0vmTkzU82EbpH1OK5UsQsM4jHTGOryCvzfT6/fK+IzGBmkjLkGo2EVh2RWt
	 gHrrBwH02hm6q2WIBkRzZAFtuYECtKKiVkThPD6I+FEJMRJwDKvyAufMukf6xtmOdIiOR
	 wDh0VFiTFh9RSpPfml2aEEkeJrIzpE90G146nsVCEHVSF3HHH3O+tVvX9UKlUpzjcrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199373;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vcb6MbwEbLNc3MI2AQk515XykV0nZJ+0vaS+7qYIF2s=;
	b=5MCJoxs8bD83f6IRO9DSjJ4LqWgn/VV+bOe87T+i4d1sIyo7QDpfO/kgh8ol1TKcQGWo
	 z0vVN4GtN4nQKWMYUwEia5r1+ycQqd2RwLNSQrJYdqrjC35rToYksz9KZ5Ki0Ito4ndCC
	 Ze0duqyhRzqrcPZnA9uHzW8xbMaY9/wTrxRrabtpLOLc5t9mXcXNM6JbMHtlnusQdIEsc
	 S9B3yo4x79gbJgpoMCQpRHBgBnORQGOwRc3mdCX56iQqN+pTk0YRfCsRBFv3gI81J124C
	 yJYOFBGSr4ZWh2wVccjF+70JQfJq+4tG03EKietOeAqBDgaTPtI1Ab9kl2McpsxWK/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ce7LtZOz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C489C606A31A;
	Wed,  2 Dec 2026 08:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ce7LtZOz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3201F000C1;
	Wed,  2 Dec 2026 08:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199373;
	bh=Vcb6MbwEbLNc3MI2AQk515XykV0nZJ+0vaS+7qYIF2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ce7LtZOzjcMMma2UKTxdJuK564XpthQe+NXAEO3HGrwYxaiEgtusd6wbvT4dcgb9g
	 ERkdyZ004+4bp48Xy7SvNy0Ilr+yjFfbFFn509jeHO0ouUZjHILhbd6qk9Brs6BHO7
	 iIBTnbAEc+Yvf6iX71p+z0WXAsc6fJE3eU3bDnWf7msedlYEG6/i1y9qe9FR8apGD/
	 gRs7SAitCvSk7SAL/cNTIjZXfO0NlsIWrLku7zxUtGCCv85FqfEdb+Gz1Eb7xMuK8n
	 m4o0OdMAxubk954clAn4HIOa8dceHRRn8e2YWNIA9CVSSsDATGnJudY2tsf06O4HVV
	 /PzBTM0tn46CQ==
Date: Wed, 2 Dec 2026 10:16:09 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jiwoong Wi <dwdnlzj@gmail.com>
Cc: Bernard Metzler <bernard.metzler@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	bobtobabz@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH] RDMA/siw: avoid exposing kernel addresses in Read
 requests
Message-ID: <20261202081609.GJ31440@unreal>
References: <20261130061347.50309-1-dwdnlzj@gmail.com>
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
In-Reply-To: <20261130061347.50309-1-dwdnlzj@gmail.com>

On Mon, Nov 30, 2026 at 03:13:47PM +0900, Jiwoong Wi wrote:
> siw_qp_prepare_tx() copies the local sink SGE address into the Tagged
> Offset of an outgoing RDMA Read Request. For kernel consumers using
> virtual DMA, this is a kernel virtual address. An unauthenticated peer
> can trigger this disclosure through an RPC-over-RDMA Read chunk before
> the server processes the RPC credentials.

SIW is used for testing, there is no such "unauthenticated peer" there.

Thanks
