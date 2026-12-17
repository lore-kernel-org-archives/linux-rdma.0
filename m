Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503698;
	b=JRxpj31zRPQ/WUWhHj0kr5fMTFw6Rtucoic11lfzhvZWuBvUmIMEvWmGCx+Ki9T42ZvQ
	 U9bvy+cPm3O4vKNJpsxZYjYDigsEmP+MNxuYBWebE73ndbDeGQVWDmCS31LUP2ibWjgEo
	 r6Z9WhH0l/d5OJDWkTyDhJgzxQD0DAOLy8rcdcAYfIJFmo6K0qk2+WzxKbSUAr29OtnJV
	 V/ff8lBr7VGiWt75DjUjuJpaKfFtC3IbQsiXeCWfvR2z4EiVkcyn0KJ8DWhJZvTmruPB9
	 eymUqKfUITsuoT+mLmgvCuZVX6Y2Z+rE9liu1CqIjebU4RWl4cIOBN90CAmZtwhOBww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503698;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e0E8laTnY+z8WNDiHENv5nNwNL2rCnjzBp7cn6Q6f2Q=;
	b=EZbmkmmAEPgl+BdM/IxbbT2Je04pwFYTykMzFXPXi41e6lWZWyCKdI3/emegPGTrnQpS
	 lQBBBY4WhRcqsxD4H3pyvgqd5ukLunpO+wIKBySVzO4tWRbMRC+kQ4EETrXApECaPrtH2
	 TO/E7N7yEbvuCLkbqFsd5Dbebmmqnz8n49lqGdGuw/vTX2Jptk6CHliozOVKr/VMNxonQ
	 U5cU9BX2hFmc9GE2Gn7A8bhhPo68Y2ofzU4c337aVBtoIcREZ6gbxh1NuewwERciqTNg2
	 2T7R024zlOygODNev7Sh5uoG26nk9uPtWO05m2zVQWt3kt5aU3aRHBhe7HR9h+4uPag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS3bqiw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E91606A31D;
	Thu, 17 Dec 2026 10:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS3bqiw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4DB71F01564;
	Thu, 17 Dec 2026 10:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503697;
	bh=e0E8laTnY+z8WNDiHENv5nNwNL2rCnjzBp7cn6Q6f2Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IS3bqiw9How/sJB5Rc/bP4G4KFww7CqYlVjaAPdCcmecaCUFXPPCpWphYofWrQIik
	 HLk83iT+/m+sLC6mBpKk/iXvb7grU6GaDpshJZAE/ae40vsLCSpYw0pnKrzk336HC6
	 SP9k5sqL/EpTbyE7VO4XWRIIsdfAzxmuzH2p7NQK+xJj9hV1XHmjTPqNm789Vj4S9Z
	 t26VdzTxm5B/fdc6CaaIhQXjlrWE7IQ2Zk9MP5AF9v4UtkLKlxODBJ7l/6XF2sTNI3
	 fYSSQqLFTBFWFNfIUI2mEQ75CETJVnlbbD3YTcfJjUe3Y5kiDflck9LS/jbuZQsYUJ
	 5xua5W+PnmJ5g==
Date: Thu, 17 Dec 2026 12:34:51 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Yoav Cohen <yoav@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	jholzman@nvidia.com, omril@nvidia.com, ofer@nvidia.com,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/1] RDMA/cma: Don't write the CMA header for AF_IB
Message-ID: <20261217103451.GQ32164@unreal>
References: <20261213152239.13928-1-yoav@nvidia.com>
 <20261213152239.13928-2-yoav@nvidia.com>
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
In-Reply-To: <20261213152239.13928-2-yoav@nvidia.com>

On Sun, Dec 13, 2026 at 05:22:39PM +0200, Yoav Cohen wrote:
> For AF_IB the private data starts at offset 0 with no CMA header
> reserved, but cma_format_hdr() still stores CMA_VERSION in the first
> byte before checking the address family. The first byte of the user's
> private data is sent as 0.

Based on my understanding of the IBTA specification, the current code behaves
exactly as specified.

"""
CA11-7: The connection server shall treat CM REQ private data as
formatted as defined Table 672 IP Addressing CM REQ Message Private Data Format
"""

The private data format also requires the CMA version to be specified.

Thanks
